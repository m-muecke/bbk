#' Fetch Bank of Canada (BoC) data
#'
#' Retrieve time series data from the Bank of Canada Valet API.
#'
#' @param group_name (`character(1)` | `NULL`)\cr
#'   Name of the group. Only one of `group_name` or `series_name` can be used.
#' @param series_name (`character()` | `NULL`)\cr
#'   Name of the series.
#' @param start_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   Start date of the data. Default `NULL`.
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the data. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://www.bankofcanada.ca/valet/docs>
#' @family data
#' @export
#' @examples
#' \dontrun{
#' # fetch all data for a single group
#' dt = boc_data(group_name = "FX_RATES_DAILY")
#' head(dt)
#'
#' # or for multiple series ids
#' dt = boc_data(
#'   series_name = c("FXUSDCAD", "FXEURCAD"),
#'   start_date = "2023-01-23",
#'   end_date = "2023-07-19"
#' )
#' head(dt)
#' }
boc_data = function(group_name = NULL, series_name = NULL, start_date = NULL, end_date = NULL) {
  assert_string(group_name, min.chars = 1L, null.ok = TRUE)
  assert_character(series_name, min.chars = 1L, min.len = 1L, any.missing = FALSE, null.ok = TRUE)
  assert_one_of(group_name, series_name)
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)
  if (is.null(group_name)) {
    boc_series_obs(series_name, start_date, end_date)
  } else {
    boc_group_obs(group_name, start_date, end_date)
  }
}

#' Fetch Bank of Canada foreign exchange rates
#'
#' Fetch the latest or historical foreign exchange reference rates from the Bank of Canada (BoC).
#'
#' @details
#' The recorded rates indicate the number of Canadian dollars required to buy a single unit of the
#' foreign currency. New rates are released by the Bank of Canada (BoC) daily at 4:30 pm. The Canada
#' Border Services (CBSA) retrieves these updates between 4:30 pm and 5 pm ET.
#'
#' BoC provides 23 foreign exchange rates. All other rates are maintained by the CBSA.
#'
#' Exchange rates from the BoC are updated daily in the system while other exchange rates are
#' updated by the CBSA at set intervals. The updated rates are available for retrieval between 7 pm
#' and 11:59 pm ET.
#'
#' As BoC publishes exchange rates every business day, it is recommended that exchange rate data be
#' retrieved on a daily basis. This retrieval should occur after 7 pm ET to ensure retrieval of the
#' latest updates.
#'
#' @param start_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   Start date of the data. Default `NULL`.
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the data. Default `NULL`.
#' @param limit (`integer(1)` | `NULL`)\cr
#'   Maximum number of records to return. Default `NULL` (all records).
#' @param skip (`integer(1)` | `NULL`)\cr
#'   Number of records to skip. Default `NULL` (do not skip any records).
#' @returns A [data.table::data.table()] with the exchange rates.
#' @source <https://www.cbsa-asfc.gc.ca/eservices/api/er-tc-api-eng.html>
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # fetch latest exchange rates
#' boc_fx_rates()
#'
#' # fetch historical exchange rates
#' boc_fx_rates(start_date = "2021-10-22", end_date = "2021-10-23", limit = 10, skip = 2)
#' }
boc_fx_rates = function(start_date = NULL, end_date = NULL, limit = NULL, skip = NULL) {
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)
  limit = assert_count(limit, positive = TRUE, null.ok = TRUE, coerce = TRUE)
  skip = assert_count(skip, null.ok = TRUE, coerce = TRUE)

  url = "https://bcd-api-dca-ipa.cbsa-asfc.cloud-nuage.canada.ca/exchange-rate-lambda/exchange-rates" # nolint
  json = base_request(url) |>
    req_url_query(startDate = start_date, endDate = end_date, limit = limit, skip = skip) |>
    req_perform() |>
    resp_body_json()
  parse_boc_fx_rates(json)
}

parse_boc_fx_rates = function(json) {
  if (length(json$ForeignExchangeRates) == 0L) {
    return(data.table(
      exchange_rate_id = integer(),
      rate = numeric(),
      exchange_rate_effective_timestamp = parse_timestamp(character()),
      exchange_rate_expiry_timestamp = parse_timestamp(character()),
      exchange_rate_source = character(),
      from_currency = character(),
      from_currency_csn = integer(),
      to_currency = character(),
      to_currency_csn = integer()
    ))
  }

  dt = setnames(rbindlist(json$ForeignExchangeRates), to_snake_case)
  dt[, names(.SD) := map(.SD, \(x) unlist(x, use.names = FALSE)), .SDcols = is.list]
  rate = NULL
  dt[, let(rate = as.numeric(rate))]
  dt[, names(.SD) := map(.SD, parse_timestamp), .SDcols = patterns("_timestamp$")]
  dt[]
}

#' Fetch Bank of Canada (BoC) metadata (details)
#'
#' @inheritParams boc_data
#' @param series_name (`character(1)` | `NULL`)\cr
#'   Name of the series. Only one of `group_name` or `series_name` can be used.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://www.bankofcanada.ca/valet/docs>
#' @export
#' @examples
#' \dontrun{
#' boc_metadata(group_name = "FX_RATES_DAILY")
#' boc_metadata(series_name = "FXUSDCAD")
#' }
boc_metadata = function(group_name = NULL, series_name = NULL) {
  assert_string(group_name, min.chars = 1L, null.ok = TRUE)
  assert_string(series_name, min.chars = 1L, null.ok = TRUE)
  assert_one_of(group_name, series_name)
  if (is.null(group_name)) boc_details_series(series_name) else boc_details_group(group_name)
}

#' Fetch Bank of Canada (BoC) available series or group
#'
#' Access all available series or groups from the Bank of Canada Valet API.
#'
#' @param type (`character(1)`)\cr
#'   Set of data to return. One of `"groups"` or `"series"`. Default `"groups"`.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://www.bankofcanada.ca/valet/docs>
#' @export
#' @examples
#' \dontrun{
#' catalog = boc_catalog()
#' head(catalog)
#'
#' # filter for effective exchange rate series
#' dt = catalog[grepl("CEER", label)]
#' head(dt)
#' }
boc_catalog = function(type = "groups") {
  assert_choice(type, c("groups", "series"))
  json = boc("lists", type)
  lst = json[[type]]
  dt = rbindlist(lst)
  dt[, let(name = names(lst))]
  dt[]
}

boc_details_series = function(name) {
  json = boc("series", name)
  setDT(keep_scalars(json$seriesDetails))
}

boc_details_group = function(name) {
  json = boc("groups", name)
  grp = json$groupDetail
  meta = setDT(keep_scalars(grp))
  setnames(meta, \(x) paste0("group_", x))
  series = rbindlist(grp$groupSeries)
  series[, let(name = names(grp$groupSeries))]
  setnames(series, \(x) paste0("series_", x))
  series[, names(meta) := meta]
  setcolorder(series, names(meta))
  series[]
}

boc_obs = function(observations) {
  if (length(observations) == 0L) {
    return(data.table(date = character(), name = character(), value = character()))
  }
  observations |>
    map_dtr(
      function(x) {
        nms = names(x)
        x |>
          unlist(recursive = FALSE, use.names = FALSE) |>
          setDT() |>
          setnames(nms)
      },
      .fill = TRUE
    ) |>
    setnames("d", "date") |>
    melt(id.vars = "date", variable.name = "name", value.name = "value", na.rm = TRUE, variable.factor = FALSE)
}

boc_series_obs = function(name, start_date, end_date) {
  name = paste(name, collapse = ",")
  json = boc("observations", name, start_date = start_date, end_date = end_date)

  meta = map_dtr(json$seriesDetail, keep_scalars)
  meta[, let(name = names(json$seriesDetail))]

  obs = boc_obs(json$observations)
  obs = meta[obs, on = "name"]
  value = NULL
  obs[, let(date = as.Date(date), value = as.numeric(value))]
  obs[]
}

boc_group_obs = function(name = "FX_RATES_DAILY", start_date = NULL, end_date = NULL) {
  json = boc("observations/group", name, start_date = start_date, end_date = end_date)
  grp = setDT(keep_scalars(map(json$groupDetail, \(x) x %||% NA_character_)))
  setnames(grp, \(x) paste0("group_", x))
  meta = map_dtr(json$seriesDetail, keep_scalars)
  meta[, let(name = names(json$seriesDetail))]
  setnames(meta, \(x) paste0("series_", x))

  obs = boc_obs(json$observations)
  value = NULL
  obs[, let(date = as.Date(date), value = as.numeric(value))]
  setnames(obs, "name", "series_name")

  obs = meta[obs, on = "series_name"]
  obs[, names(grp) := grp]
  obs[]
}

boc = function(resource, name, ...) {
  base_request("https://www.bankofcanada.ca/valet") |>
    req_url_path_append(resource, name, "json") |>
    req_url_query(...) |>
    req_error(body = boc_error_body) |>
    req_perform() |>
    resp_body_json()
}

boc_error_body = function(resp) {
  if (resp_is_json(resp)) {
    json = resp_body_json(resp)
    msg = json$message
    docs = sprintf("See docs at <%s>", json$docs)
    c(msg, docs)
  }
}
