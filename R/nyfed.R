#' Fetch Federal Reserve Bank of New York (NY Fed) reference rates
#'
#' Retrieve the reference rates that the Federal Reserve Bank of New York administers from its
#' Markets Data API: the Secured Overnight Financing Rate (SOFR), the Effective Federal Funds Rate
#' (EFFR), the Overnight Bank Funding Rate (OBFR), the Tri-Party General Collateral Rate (TGCR), the
#' Broad General Collateral Rate (BGCR), and the SOFR averages and index (SOFRAI).
#'
#' @param rate (`character(1)` | `NULL`)\cr
#'   The rate to query. One of `"SOFR"`, `"EFFR"`, `"OBFR"`, `"TGCR"`, `"BGCR"`, or `"SOFRAI"`. If
#'   `NULL`, all rates are returned. Default `NULL`.
#' @param start_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   Start date of the data (e.g., `"2024-01-01"`). If `NULL`, all available data is returned.
#'   Default `NULL`.
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the data, in the same format as `start_date`. If `NULL`, data up to the latest
#'   available date is returned. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested rates. The `value` column holds the rate
#'   in percent and `volume` the transaction volume in billions of US dollars. The other columns
#'   depend on the rate, such as the percentiles of the rate distribution or the federal funds
#'   target range. `"SOFRAI"` has no `value` and instead returns the compounded SOFR averages and
#'   the SOFR index.
#' @source <https://markets.newyorkfed.org/static/docs/markets-api.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # fetch all reference rates
#' nyfed_rates(start_date = "2024-01-01", end_date = "2024-01-31")
#'
#' # fetch the SOFR
#' nyfed_rates("SOFR", start_date = "2024-01-01", end_date = "2024-01-31")
#' }
nyfed_rates = function(rate = NULL, start_date = NULL, end_date = NULL) {
  assert_choice(rate, c("SOFR", "EFFR", "OBFR", "TGCR", "BGCR", "SOFRAI"), null.ok = TRUE)
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  path = if (is.null(rate)) {
    "all"
  } else {
    c(if (rate %in% c("EFFR", "OBFR")) "unsecured" else "secured", tolower(rate))
  }
  json = nyfed(
    c("rates", path, "search.json"),
    startDate = format(start_date %||% as.Date("1900-01-01")),
    endDate = end_date %&&% format(end_date)
  )
  parse_nyfed_rates(json, rate)
}

parse_nyfed_rates = function(json, rate = NULL) {
  empty = nyfed_rates_empty(rate)
  if (length(json$refRates) == 0L) {
    return(empty)
  }
  date = NULL
  dt = json$refRates |>
    rbindlist(fill = TRUE) |>
    setnames(nyfed_names) |>
    setnames(
      c("effective_date", "type", "rate", "volume_in_billions"),
      c("date", "key", "value", "volume"),
      skip_absent = TRUE
    )
  dt[, let(date = as.Date(date, "%Y-%m-%d"))]
  cols = setdiff(names(dt), c("date", "key", "revision_indicator", "footnote_id"))
  dt[, (cols) := map(.SD, nyfed_as_numeric), .SDcols = cols]
  dt = fill_schema(dt, empty)
  setorderv(dt, c("date", "key"))
  dt[]
}

nyfed_rates_empty = function(rate = NULL) {
  dt = as.data.table(list(
    date = as.Date(character()),
    key = character(),
    value = numeric(),
    percentile1 = numeric(),
    percentile25 = numeric(),
    percentile75 = numeric(),
    percentile99 = numeric(),
    volume = numeric(),
    average30day = numeric(),
    average90day = numeric(),
    average180day = numeric(),
    index = numeric(),
    target_rate_from = numeric(),
    target_rate_to = numeric(),
    intra_day_low = numeric(),
    intra_day_high = numeric(),
    std_deviation = numeric(),
    revision_indicator = character(),
    footnote_id = integer()
  ))
  averages = c("average30day", "average90day", "average180day", "index")
  effr = c("target_rate_from", "target_rate_to", "intra_day_low", "intra_day_high", "std_deviation")
  cols = switch(
    rate %||% "all",
    all = names(dt),
    SOFRAI = c("date", "key", averages, "revision_indicator"),
    EFFR = setdiff(names(dt), averages),
    setdiff(names(dt), c(averages, effr))
  )
  dt[, cols, with = FALSE]
}

#' Fetch Federal Reserve Bank of New York (NY Fed) repo operations
#'
#' Retrieve the results of the repo and reverse repo operations that the Federal Reserve Bank of
#' New York conducts from its Markets Data API.
#'
#' @inheritParams nyfed_rates
#' @returns A [data.table::data.table()] with one row per operation and security type. The `date`
#'   column holds the operation date and `operation_type` distinguishes repo from reverse repo
#'   operations. Amounts are in US dollars and rates in percent. The `total_amt_submitted` and
#'   `total_amt_accepted` columns hold the totals of the operation across its security types.
#' @source <https://markets.newyorkfed.org/static/docs/markets-api.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' nyfed_repo(start_date = "2024-01-01", end_date = "2024-01-31")
#' }
nyfed_repo = function(start_date = NULL, end_date = NULL) {
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  json = nyfed(
    "rp/results/search.json",
    startDate = format(start_date %||% as.Date("1900-01-01")),
    endDate = end_date %&&% format(end_date)
  )
  parse_nyfed_repo(json)
}

parse_nyfed_repo = function(json) {
  ops = json$repo$operations
  details = map(ops, "details")
  n = lengths(details)
  empty = nyfed_repo_empty()
  if (sum(n) == 0L) {
    return(empty)
  }
  last_updated = NULL
  ops = ops |>
    map(\(x) x[lengths(x) == 1L & !map_lgl(x, is.list)]) |>
    rbindlist(fill = TRUE)
  details = rbindlist(unlist(details, recursive = FALSE), fill = TRUE)
  dt = cbind(ops[rep(seq_len(nrow(ops)), n)], details) |>
    setnames(nyfed_names) |>
    setnames(c("operation_date", "term_calender_days"), c("date", "term_days"))
  dt[, names(.SD) := map(.SD, as.Date, "%Y-%m-%d"), .SDcols = patterns("date$")]
  dt[, names(.SD) := map(.SD, as.numeric), .SDcols = patterns("amt|rate$|limit$")]
  dt[, let(
    last_updated = as.POSIXct(last_updated, tz = "America/New_York", format = "%Y-%m-%d %H:%M:%S")
  )]
  dt = fill_schema(dt, empty)
  setorderv(dt, c("date", "operation_id"))
  dt[]
}

nyfed_repo_empty = function() {
  data.table(
    date = as.Date(character()),
    operation_id = character(),
    operation_type = character(),
    auction_status = character(),
    settlement_date = as.Date(character()),
    maturity_date = as.Date(character()),
    operation_method = character(),
    settlement_type = character(),
    term_days = integer(),
    term = character(),
    release_time = character(),
    close_time = character(),
    note = character(),
    last_updated = as.POSIXct(character(), tz = "America/New_York"),
    participating_cpty = integer(),
    accepted_cpty = integer(),
    total_amt_submitted = numeric(),
    total_amt_accepted = numeric(),
    operation_limit = numeric(),
    security_type = character(),
    amt_submitted = numeric(),
    amt_accepted = numeric(),
    offering_rate = numeric(),
    award_rate = numeric(),
    minimum_bid_rate = numeric(),
    maximum_bid_rate = numeric(),
    high_rate = numeric(),
    low_rate = numeric(),
    stop_out_rate = numeric(),
    weighted_average_rate = numeric(),
    percent_amt_at_stop_out = numeric()
  )
}

#' Fetch Federal Reserve Bank of New York (NY Fed) SOMA holdings
#'
#' Retrieve the securities that the Federal Reserve holds in its System Open Market Account (SOMA)
#' from the Markets Data API of the Federal Reserve Bank of New York. The holdings are published
#' weekly as of each Wednesday.
#'
#' @param type (`character(1)`)\cr
#'   The holdings to query. One of:
#'   * `"summary"`: the total holdings by security type on every weekly date.
#'   * `"treasury"`: the individual Treasury securities held on `date`.
#'   * `"agency"`: the individual agency debt and agency mortgage-backed securities held on `date`.
#'
#'   Default `"summary"`.
#' @param date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   The weekly date of the holdings for `"treasury"` and `"agency"`. A date without a release
#'   returns no rows. If `NULL`, the latest release is returned. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested holdings in US dollars.
#' @source <https://markets.newyorkfed.org/static/docs/markets-api.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # weekly totals by security type
#' nyfed_soma()
#'
#' # Treasury securities held in the latest release
#' nyfed_soma("treasury")
#' }
nyfed_soma = function(type = "summary", date = NULL) {
  assert_choice(type, c("summary", "treasury", "agency"))
  date = assert_dateish(date, null.ok = TRUE)

  if (type == "summary") {
    if (!is.null(date)) {
      stop("`date` is only supported for `type` \"treasury\" and \"agency\".", call. = FALSE)
    }
    return(parse_nyfed_soma(nyfed("soma/summary.json")$soma$summary, type))
  }
  date = date %||% as.Date(nyfed("soma/asofdates/latest.json")$soma$asOfDates[[1L]])
  resource = if (type == "treasury") "tsy" else "agency"
  json = nyfed(c("soma", resource, "get/asof", sprintf("%s.json", format(date))))
  parse_nyfed_soma(json$soma$holdings, type)
}

parse_nyfed_soma = function(json, type) {
  empty = nyfed_soma_empty(type)
  if (length(json) == 0L) {
    return(empty)
  }
  dt = json |>
    rbindlist(fill = TRUE) |>
    setnames(nyfed_names) |>
    setnames("as_of_date", "date")
  dt[, names(.SD) := map(.SD, as.Date, "%Y-%m-%d"), .SDcols = patterns("date$")]
  chr = c("cusip", "issuer", "security_type", "security_description", "term", "is_aggregated")
  cols = setdiff(names(dt), c("date", "maturity_date", chr))
  dt[, (cols) := map(.SD, nyfed_as_numeric), .SDcols = cols]
  if ("is_aggregated" %in% names(dt)) {
    is_aggregated = NULL
    dt[, let(is_aggregated = is_aggregated %in% "Y")]
  }
  dt = fill_schema(dt, empty)
  setorderv(dt, "date")
  dt[]
}

nyfed_soma_empty = function(type) {
  if (type == "summary") {
    return(data.table(
      date = as.Date(character()),
      mbs = numeric(),
      cmbs = numeric(),
      tips = numeric(),
      frn = numeric(),
      tips_inflation_compensation = numeric(),
      notesbonds = numeric(),
      bills = numeric(),
      agencies = numeric(),
      total = numeric()
    ))
  }
  dt = data.table(
    date = as.Date(character()),
    cusip = character(),
    maturity_date = as.Date(character()),
    issuer = character(),
    spread = numeric(),
    coupon = numeric(),
    par_value = numeric(),
    inflation_compensation = numeric(),
    percent_outstanding = numeric(),
    change_from_prior_week = numeric(),
    change_from_prior_year = numeric(),
    security_type = character()
  )
  if (type == "agency") {
    dt[, let(
      security_description = character(),
      term = character(),
      current_face_value = numeric(),
      is_aggregated = logical()
    )]
  }
  dt[]
}

# the API marks missing numbers with "" or "NA"
nyfed_as_numeric = function(x) {
  if (is.character(x)) {
    x[x %in% c("", "NA")] = NA_character_
  }
  as.numeric(x)
}

nyfed_names = function(x) {
  sub("^percent_(?=.*(rate|percentile))", "", convert_camel_case(x), perl = TRUE)
}

nyfed = function(path, ...) {
  base_request("https://markets.newyorkfed.org/api") |>
    req_url_path_append(path) |>
    req_url_query(...) |>
    req_perform() |>
    resp_body_json()
}
