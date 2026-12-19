#' Fetch Czech National Bank (CNB) exchange rates
#'
#' Retrieve the central bank exchange rate fixing (Czech koruna against foreign currencies) from the
#' CNB API.
#'
#' @param date (`character(1)` | `Date(1)` | `NULL`)\cr
#'   The date to query, returning rates for all currencies on that day. If `NULL`, the latest
#'   available fixing is returned. Mutually exclusive with `year`. Default `NULL`.
#' @param year (`integer(1)` | `NULL`)\cr
#'   A calendar year, returning rates for all currencies on every working day of that year. Mutually
#'   exclusive with `date`. Default `NULL`.
#' @param lang (`character(1)`)\cr
#'   Language for the country and currency names, either `"EN"` or `"CZ"`. With `year`, the names
#'   are taken from the first and last fixings of that year. Default `"EN"`.
#' @returns A [data.table::data.table()] with the requested exchange rates. The `rate` is the amount
#'   of Czech koruna per `amount` units of the foreign currency.
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # latest fixing for all currencies
#' cnb_fx_rates()
#'
#' # all fixings for a given year
#' cnb_fx_rates(year = 2024L)
#' }
cnb_fx_rates = function(date = NULL, year = NULL, lang = "EN") {
  date = assert_dateish(date, null.ok = TRUE)
  year = assert_count(year, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  assert_choice(lang, c("EN", "CZ"))
  assert_exclusive(date, year)

  if (is.null(year)) {
    json = cnb("exrates/daily", date = date, lang = lang)
    return(parse_cnb_fx_rates(json))
  }
  dt = parse_cnb_fx_rates(cnb("exrates/daily-year", year = year))
  cnb_fx_add_names(dt, lang)
}

#' Fetch Czech National Bank (CNB) PRIBOR rates
#'
#' Retrieve the Prague Interbank Offered Rate (PRIBOR) reference rates for all maturities from the
#' CNB API.
#'
#' @param date (`character(1)` | `Date(1)` | `NULL`)\cr
#'   The date to query. If `NULL`, the latest available rates are returned. Mutually exclusive with
#'   `year`. Default `NULL`.
#' @param year (`integer(1)` | `NULL`)\cr
#'   A calendar year, returning rates for every working day of that year. Mutually exclusive with
#'   `date`. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested rates. The `period` column holds the
#'   maturity (e.g. `"ONE_DAY"`, `"THREE_MONTH"`) and `pribor` the rate in percent.
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # latest rates for all maturities
#' cnb_pribor()
#'
#' # all rates for a given year
#' cnb_pribor(year = 2024L)
#' }
cnb_pribor = function(date = NULL, year = NULL) {
  date = assert_dateish(date, null.ok = TRUE)
  year = assert_count(year, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  assert_exclusive(date, year)

  json = if (is.null(year)) {
    cnb("pribor/daily", date = date)
  } else {
    cnb("pribor/daily-year", year = year)
  }
  parse_cnb_pribor(json)
}

#' Fetch Czech National Bank (CNB) CZEONIA rates
#'
#' Retrieve the Czech Overnight Index Average (CZEONIA) reference rate from the CNB API.
#'
#' @inheritParams cnb_pribor
#' @returns A [data.table::data.table()] with the requested rates. The `czeonia` column holds the
#'   rate in percent and `volume` the trading volume in millions of Czech koruna.
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # latest rate
#' cnb_czeonia()
#'
#' # all rates for a given year
#' cnb_czeonia(year = 2024L)
#' }
cnb_czeonia = function(date = NULL, year = NULL) {
  date = assert_dateish(date, null.ok = TRUE)
  year = assert_count(year, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  assert_exclusive(date, year)

  json = if (is.null(year)) {
    cnb("czeonia/daily", date = date)
  } else {
    cnb("czeonia/daily-year", year = year)
  }
  parse_cnb_czeonia(json)
}

#' Fetch Czech National Bank (CNB) exchange rates of other currencies
#'
#' Retrieve the monthly exchange rate fixing for less commonly traded ("other") currencies from the
#' CNB API. These currencies are not part of the daily fixing returned by [cnb_fx_rates()].
#'
#' @param year_month (`character(1)` | `NULL`)\cr
#'   The month to query in `"YYYY-MM"` format, returning rates for all currencies in that month. The
#'   fixing for a month is published at its end. Mutually exclusive with `year`. Default `NULL`.
#' @param year (`integer(1)` | `NULL`)\cr
#'   A calendar year, returning rates for all currencies in every month of that year. Mutually
#'   exclusive with `year_month`. Default `NULL`.
#' @param lang (`character(1)`)\cr
#'   Language for the country and currency names, either `"EN"` or `"CZ"`. Default `"EN"`.
#' @inherit cnb_fx_rates return
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # a specific month
#' cnb_fx_other_rates(year_month = "2024-01")
#'
#' # all months of a given year
#' cnb_fx_other_rates(year = 2024L)
#' }
cnb_fx_other_rates = function(year_month = NULL, year = NULL, lang = "EN") {
  assert_string(year_month, pattern = "^\\d{4}-(0[1-9]|1[0-2])$", null.ok = TRUE)
  year = assert_count(year, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  assert_choice(lang, c("EN", "CZ"))
  assert_one_of(year_month, year)

  json = if (is.null(year)) {
    cnb("fxrates/daily-month", yearMonth = year_month, lang = lang)
  } else {
    cnb("fxrates/daily-year", year = year, lang = lang)
  }
  parse_cnb_fx_rates(json)
}

#' Fetch Czech National Bank (CNB) average exchange rates
#'
#' Retrieve the monthly, cumulative, or quarterly averages of the central bank exchange rate fixing
#' from the CNB API.
#'
#' @param type (`character(1)`)\cr
#'   The averages to query. One of `"monthly"`, `"cumulative"` for the averages from January up to
#'   each month of the year, or `"quarterly"`. Default `"monthly"`.
#' @param currency (`character(1)` | `NULL`)\cr
#'   ISO 4217 currency code (e.g. `"EUR"`), returning the averages of that currency for all years.
#'   Mutually exclusive with `year`. Default `NULL`.
#' @param year (`integer(1)` | `NULL`)\cr
#'   A calendar year, returning the averages of all currencies in that year. Mutually exclusive
#'   with `currency`. If both are `NULL`, the current year is returned. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested averages. The `rate` is the average
#'   amount of Czech koruna per `amount` units of the foreign currency over the `period`. The `date`
#'   is the first day of the month or quarter, or of the last month of a cumulative period.
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # monthly averages of all currencies in a given year
#' cnb_fx_averages(year = 2024L)
#'
#' # quarterly averages of the euro
#' cnb_fx_averages("quarterly", currency = "EUR")
#' }
cnb_fx_averages = function(type = "monthly", currency = NULL, year = NULL) {
  assert_choice(type, c("monthly", "cumulative", "quarterly"))
  assert_string(currency, n.chars = 3L, null.ok = TRUE)
  year = assert_count(year, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  assert_exclusive(currency, year)

  resource = sprintf(
    "exrates/%s-averages-%s",
    switch(type, monthly = "monthly", cumulative = "monthly-cumulative", quarterly = "quarterly"),
    if (is.null(currency)) "year" else "currency"
  )
  json = cnb(resource, currency = currency %&&% toupper(currency), year = year)
  parse_cnb_fx_averages(json, type)
}

#' Fetch Czech National Bank (CNB) forward exchange rates
#'
#' Retrieve the forward points of the Czech koruna against the euro and the US dollar from the CNB
#' API.
#'
#' @inheritParams cnb_pribor
#' @returns A [data.table::data.table()] with the requested forward points. The `currency_pair`
#'   column holds the pair (e.g. `"EUR_TO_CZK"`) and `maturity` the maturity of the forward (e.g.
#'   `"THREE_MONTH"`).
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # latest forward points
#' cnb_fx_forwards()
#'
#' # all forward points for a given year
#' cnb_fx_forwards(year = 2024L)
#' }
cnb_fx_forwards = function(date = NULL, year = NULL) {
  date = assert_dateish(date, null.ok = TRUE)
  year = assert_count(year, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  assert_exclusive(date, year)

  if (is.null(year)) {
    return(parse_cnb_fx_forwards(cnb("forward/daily", date = date)))
  }
  start = as.Date(sprintf("%d-01-01", year))
  json = cnb(
    "forward/daily-range-currency-pair-maturity",
    currencyPair = "ALL",
    maturity = "ALL",
    dateFrom = start,
    dateTo = sprintf("%d-12-31", year)
  )
  # the range starts with the last fixing before `dateFrom` when that day has none
  dt = parse_cnb_fx_forwards(json)
  dt[date >= start]
}

#' Fetch Czech National Bank (CNB) open market operations
#'
#' Retrieve the results of the open market operations of the Czech National Bank, such as its repo
#' tenders and deposit facility, from the CNB API.
#'
#' @inheritParams cnb_pribor
#' @returns A [data.table::data.table()] with one row per operation. The `date` column holds the
#'   trade date, rates are in percent, and volumes in billions of Czech koruna. The
#'   `operation_type` and `liquidity_impact` are in Czech.
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # latest operations
#' cnb_omo()
#'
#' # all operations for a given year
#' cnb_omo(year = 2024L)
#' }
cnb_omo = function(date = NULL, year = NULL) {
  date = assert_dateish(date, null.ok = TRUE)
  year = assert_count(year, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  assert_exclusive(date, year)

  json = if (is.null(year)) {
    cnb("omo/daily", date = date)
  } else {
    cnb("omo/daily-year", year = year)
  }
  parse_cnb_omo(json)
}

#' Fetch Czech National Bank (CNB) short-term bond prices
#'
#' Retrieve the average prices of the securities registered in the Short-Term Bond System (SKD),
#' such as Treasury bills, from the CNB API.
#'
#' @param date (`character(1)` | `Date(1)` | `NULL`)\cr
#'   The date to query. If `NULL`, the latest available prices are returned. Default `NULL`.
#' @returns A [data.table::data.table()] with one row per security. The `date` column holds the
#'   settlement date, `average_price_to_value` the average price in percent of the nominal value,
#'   and the nominal values are in Czech koruna.
#' @source <https://api.cnb.cz/cnbapi/swagger-ui.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' cnb_skd()
#' }
cnb_skd = function(date = NULL) {
  date = assert_dateish(date, null.ok = TRUE)

  json = cnb("skd/daily", date = date)
  parse_cnb_skd(json)
}

parse_cnb_fx_rates = function(json) {
  if (length(json$rates) == 0L) {
    return(data.table(
      date = as.Date(character()),
      currency_code = character(),
      currency = character(),
      country = character(),
      amount = integer(),
      rate = numeric()
    ))
  }

  dt = json$rates |>
    rbindlist(fill = TRUE) |>
    setnames(to_snake_case) |>
    setnames("valid_for", "date")
  dt[, let(date = as.Date(date))]
  cols = c("date", "currency_code", "currency", "country", "amount", "rate")
  dt[, intersect(cols, names(dt)), with = FALSE]
}

cnb_fx_add_names = function(dt, lang) {
  if (nrow(dt) == 0L) {
    return(dt)
  }
  dates = rev(unique(range(dt$date)))
  lookup = dates |>
    map_dtr(\(x) parse_cnb_fx_rates(cnb("exrates/daily", date = x, lang = lang)))
  lookup = unique(lookup[, c("currency_code", "currency", "country")], by = "currency_code")
  dt = lookup[dt, on = "currency_code"]
  setcolorder(dt, c("date", "currency_code", "currency", "country", "amount", "rate"))
  dt[]
}

parse_cnb_pribor = function(json) {
  if (length(json$pribs) == 0L) {
    return(data.table(date = as.Date(character()), period = character(), pribor = numeric()))
  }

  dt = json$pribs |>
    map_dtr(keep_scalars, .fill = TRUE) |>
    setnames(to_snake_case) |>
    setnames("valid_for", "date")
  dt[, let(date = as.Date(date))]
  dt[, c("date", "period", "pribor")]
}

parse_cnb_czeonia = function(json) {
  recs = json$rates %||% json$czeoniaDaily
  if (!is.null(recs$rate)) {
    recs = list(recs)
  }
  if (length(recs) == 0L) {
    return(data.table(date = as.Date(character()), czeonia = numeric(), volume = integer()))
  }

  dt = recs |>
    map_dtr(keep_scalars, .fill = TRUE) |>
    setnames(c("validFor", "rate", "volumeInCZKmio"), c("date", "czeonia", "volume"), skip_absent = TRUE)
  dt[, let(date = as.Date(date))]
  dt[, intersect(c("date", "czeonia", "volume"), names(dt)), with = FALSE]
}

parse_cnb_fx_averages = function(json, type) {
  recs = json$averages
  period = pluck_chr(recs, "month")
  # periods are labelled like "JAN" or "JAN_TO_MAR"
  pattern = if (type == "cumulative") "^.*_" else "_.*$"
  month = match(sub(pattern, "", period), toupper(month.abb))
  year = pluck_int(recs, "year")
  dt = data.table(
    date = as.Date(sprintf("%d-%02d-01", year, month), "%Y-%m-%d"),
    period = period,
    currency_code = pluck_chr(recs, "currencyCode"),
    amount = pluck_int(recs, "amount"),
    rate = pluck_dbl(recs, "average")
  )
  setorderv(dt, c("currency_code", "date"))
  dt[]
}

parse_cnb_fx_forwards = function(json) {
  recs = json$forwardPoints
  data.table(
    date = as.Date(map_chr(recs, "validFor"), "%Y-%m-%d"),
    currency_pair = pluck_chr(recs, "ccyPair"),
    maturity = pluck_chr(recs, "maturity"),
    forward_points = pluck_dbl(recs, "forwardPoints")
  )
}

parse_cnb_omo = function(json) {
  empty = data.table(
    date = as.Date(character()),
    operation_type = character(),
    liquidity_impact = character(),
    settlement_date = as.Date(character()),
    maturity_date = as.Date(character()),
    marginal_rate = numeric(),
    total_bid_volume = numeric(),
    total_number_of_bids = integer(),
    minimum_bid_rate = numeric(),
    average_bid_rate = numeric(),
    maximum_bid_rate = numeric(),
    total_alloted_volume = numeric(),
    total_number_of_alloted_bids = integer(),
    minimum_alloted_rate = numeric(),
    average_alloted_rate = numeric(),
    maximum_alloted_rate = numeric(),
    allotment_percentage = numeric()
  )
  if (length(json$operations) == 0L) {
    return(empty)
  }
  dt = json$operations |>
    map_dtr(keep_scalars, .fill = TRUE) |>
    setnames(\(x) sub("_in_(percent|cz_kbln)$", "", to_snake_case(x))) |>
    setnames("trade_date", "date")
  dt[, names(.SD) := map(.SD, as.Date, "%Y-%m-%d"), .SDcols = patterns("date$")]
  fill_schema(dt, empty)
}

parse_cnb_skd = function(json) {
  recs = json$skds
  num = \(field) as.numeric(map_chr(recs, \(x) as.character(x[[field]] %||% NA)))
  data.table(
    date = as.Date(map_chr(recs, "settlementDate"), "%Y-%m-%d"),
    isin = pluck_chr(recs, "isin"),
    issue_code = pluck_chr(recs, "issueCode"),
    issue_name = pluck_chr(recs, "issueName"),
    nominal_value = num("nominalValueCZK"),
    average_price_to_value = num("averagePriceToValue"),
    nominal_value_of_settlement = num("nominalValueOfSettlementCZK")
  )
}

cnb = function(resource, ...) {
  base_request("https://api.cnb.cz/cnbapi") |>
    req_url_path_append(resource) |>
    req_url_query(...) |>
    req_error(body = cnb_error_body) |>
    req_perform() |>
    resp_body_json()
}

cnb_error_body = function(resp) {
  if (resp_is_json(resp)) {
    resp_body_json(resp)$description
  }
}
