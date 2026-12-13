#' Fetch South African Reserve Bank (SARB) data
#'
#' Retrieve time series data from the South African Reserve Bank web API.
#'
#' @param key (`character()`)\cr
#'   The series keys to query. See [sarb_rates()] and [sarb_indicators()] for available keys.
#' @param start_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   Start date of the data (e.g., `"2024-01-01"`). If `NULL`, all available data is returned.
#'   Default `NULL`.
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the data, in the same format as `start_date`. If `NULL`, data up to the latest
#'   available date is returned. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested data. Observations below daily
#'   frequency are dated at the end of their period. A `key` that the SARB doesn't know returns no
#'   rows, because the API doesn't report it as an error.
#' @source <https://custom.resbank.co.za/SarbWebApi/swagger/index.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # fetch the SARB policy rate
#' sarb_data("MMRD002A", start_date = "2024-01-01")
#'
#' # fetch the rand per US dollar and per euro exchange rates
#' sarb_data(c("EXCX135D", "EXCZ002D"), start_date = "2024-01-01", end_date = "2024-01-31")
#' }
sarb_data = function(key, start_date = NULL, end_date = NULL) {
  assert_character(key, min.chars = 1L, min.len = 1L, any.missing = FALSE)
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  start_date = start_date %||% as.Date("1900-01-01")
  end_date = end_date %||% Sys.Date()
  rbindlist(map(toupper(key), function(x) {
    json = sarb("Shared/GetTimeseriesObservations", x, format(start_date), format(end_date))
    parse_sarb_data(json, x)
  }))
}

parse_sarb_data = function(json, key) {
  dt = as.data.table(list(
    date = as.Date(map_chr(json, "Period")),
    key = key,
    value = map_dbl(json, \(x) x$Value %||% NA_real_),
    title = trimws(map_chr(json, \(x) x$Timeseries %||% NA_character_)),
    description = trimws(map_chr(json, \(x) x$Description %||% NA_character_))
  ))
  setorderv(dt, "date")
  dt[]
}

#' Fetch South African Reserve Bank (SARB) rates
#'
#' Retrieve the latest value of selected interest rates, exchange rates, and price indices from
#' the South African Reserve Bank web API.
#'
#' @param type (`character(1)`)\cr
#'   The set of rates to query. One of:
#'   * `"home"`: the key rates shown on the SARB home page, such as inflation, the policy rate,
#'     and the main exchange rates.
#'   * `"market"`: current money market rates, capital market rates, exchange rates, and the gold
#'     price.
#'   * `"cpd"`: the interest rates of the Corporation for Public Deposits.
#'   * `"fx_daily"`: daily exchange rates of the rand and other daily interest rates.
#'   * `"fx_monthly"`: monthly effective exchange rates of the rand and other monthly interest
#'     rates.
#'
#'   Default `"home"`.
#' @returns A [data.table::data.table()] with the latest value of each rate. The `key` column
#'   holds the series key that [sarb_data()] accepts.
#' @source <https://custom.resbank.co.za/SarbWebApi/swagger/index.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' sarb_rates()
#'
#' sarb_rates("fx_daily")
#' }
sarb_rates = function(type = "home") {
  assert_choice(type, c("home", "market", "cpd", "fx_daily", "fx_monthly"))
  resource = switch(
    type,
    home = "HomePageRates",
    market = "CurrentMarketRates",
    cpd = "CPDRates",
    fx_daily = "HistoricalExchangeRatesDaily",
    fx_monthly = "HistoricalExchangeRatesMonthly"
  )
  parse_sarb_rates(sarb(resource))
}

parse_sarb_rates = function(json) {
  as.data.table(list(
    date = parse_sarb_date(map_chr(json, "Date")),
    key = map_chr(json, "TimeseriesCode"),
    value = map_dbl(json, \(x) x$Value %||% NA_real_),
    title = trimws(map_chr(json, "Name")),
    section = trimws(map_chr(json, "SectionName"))
  ))
}

# monthly rates are labelled like "Nov, 2026" and dated at the end of the month elsewhere
parse_sarb_date = function(x) {
  monthly = grepl("^[A-Za-z]{3}, \\d{4}$", x)
  month = match(substr(x[monthly], 1L, 3L), month.abb)
  first = as.Date(sprintf("%s-%02d-01", substring(x[monthly], 6L), month), format = "%Y-%m-%d")
  x[monthly] = format(as.Date(format(first + 31L, "%Y-%m-01")) - 1L)
  as.Date(x, format = "%Y-%m-%d")
}

#' Fetch South African Reserve Bank (SARB) economic indicators
#'
#' Retrieve the latest values of the economic and financial indicators for South Africa from the
#' South African Reserve Bank web API. Most are published under the Special Data Dissemination
#' Standard (SDDS) of the International Monetary Fund.
#'
#' @param type (`character(1)`)\cr
#'   The set of indicators to query. One of `"real"` for the real sector, `"fiscal"`,
#'   `"financial"`, `"external"`, `"population"`, `"business_cycles"`, or `"other"` for
#'   indicators outside the SDDS. Default `"real"`.
#' @returns A [data.table::data.table()] with the latest values of each indicator, usually the
#'   two most recent periods. The `key` column holds the series key that [sarb_data()] accepts.
#' @source <https://custom.resbank.co.za/SarbWebApi/swagger/index.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' sarb_indicators()
#'
#' sarb_indicators("external")
#' }
sarb_indicators = function(type = "real") {
  assert_choice(
    type,
    c("real", "fiscal", "financial", "external", "population", "business_cycles", "other")
  )
  resource = switch(
    type,
    real = "EconFinDataForSA/GetRealSectorData",
    fiscal = "EconFinDataForSA/GetFiscalSectorData",
    financial = "EconFinDataForSA/GetFinancialSectorData",
    external = "EconFinDataForSA/GetExternalSectorData",
    population = "EconFinDataForSA/GetPopulationData",
    business_cycles = "EconFinDataForSA/GetBusinessCyclesData",
    other = "OtherIndicators"
  )
  parse_sarb_indicators(sarb(resource))
}

parse_sarb_indicators = function(json) {
  as.data.table(list(
    date = as.Date(map_chr(json, "ValueDate")),
    key = map_chr(json, "TsCode"),
    value = map_dbl(json, \(x) x$TheValue %||% NA_real_),
    title = trimws(map_chr(json, "MeasureName")),
    section = trimws(map_chr(json, "SectionName")),
    unit = trimws(map_chr(json, \(x) x$UnitOfMeasure %||% NA_character_)),
    source = trimws(map_chr(json, \(x) x$PublishingAgency %||% NA_character_))
  ))
}

sarb = function(...) {
  base_request("https://custom.resbank.co.za/SarbWebApi/WebIndicators") |>
    req_url_path_append(...) |>
    req_perform() |>
    resp_body_json()
}
