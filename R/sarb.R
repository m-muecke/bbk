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
  map_dtr(toupper(key), function(x) {
    json = sarb("Shared/GetTimeseriesObservations", x, format(start_date), format(end_date))
    parse_sarb_data(json, x)
  })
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
  old = Sys.getlocale("LC_TIME")
  on.exit(Sys.setlocale("LC_TIME", old), add = TRUE)
  Sys.setlocale("LC_TIME", "C")
  first = as.Date(sprintf("01 %s", x), "%d %b, %Y")
  last = as.Date(format(first + 31L, "%Y-%m-01")) - 1L
  fcoalesce(last, as.Date(x, "%Y-%m-%d"))
}

#' Fetch South African Reserve Bank (SARB) economic indicators
#'
#' Retrieve the latest values of the economic and financial indicators for South Africa from the
#' South African Reserve Bank web API. Most are published under the Special Data Dissemination
#' Standard (SDDS) of the International Monetary Fund.
#'
#' @param type (`character(1)`)\cr
#'   The set of indicators to query. One of `"real"` for the real sector, `"fiscal"`,
#'   `"financial"`, `"external"`, `"population"`, `"business_cycles"`, `"other"` for
#'   indicators outside the SDDS, or `"rate_changes"` for the latest change in the policy rate and
#'   the prime lending rate. Default `"real"`.
#' @returns A [data.table::data.table()] with the latest values of each indicator, usually the
#'   two most recent periods. The `key` column holds the series key that [sarb_data()] accepts,
#'   which for `"rate_changes"` returns the full history of changes.
#' @source <https://custom.resbank.co.za/SarbWebApi/swagger/index.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' sarb_indicators()
#'
#' sarb_indicators("external")
#'
#' # latest change in the policy rate and the prime lending rate
#' sarb_indicators("rate_changes")
#' }
sarb_indicators = function(type = "real") {
  assert_choice(
    type,
    c(
      "real",
      "fiscal",
      "financial",
      "external",
      "population",
      "business_cycles",
      "other",
      "rate_changes"
    )
  )
  resource = switch(
    type,
    real = "EconFinDataForSA/GetRealSectorData",
    fiscal = "EconFinDataForSA/GetFiscalSectorData",
    financial = "EconFinDataForSA/GetFinancialSectorData",
    external = "EconFinDataForSA/GetExternalSectorData",
    population = "EconFinDataForSA/GetPopulationData",
    business_cycles = "EconFinDataForSA/GetBusinessCyclesData",
    other = "OtherIndicators",
    rate_changes = "OtherIndicators/HistoricalDatesOfRateChanges"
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

#' Fetch South African Reserve Bank (SARB) releases
#'
#' Retrieve the data sets of the monthly release of selected data from the South African Reserve
#' Bank web API, such as money and banking, international economic data, and credit aggregates.
#'
#' @returns A [data.table::data.table()] with one row per data set. The `type` column holds the
#'   code that [sarb_release_data()] accepts, `date` the latest period covered, and `updated` the
#'   date of the latest release.
#' @source <https://custom.resbank.co.za/SarbWebApi/swagger/index.html>
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' sarb_releases()
#' }
sarb_releases = function() {
  parse_sarb_releases(sarb("ReleaseOfSelectedData"))
}

parse_sarb_releases = function(json) {
  data.table(
    type = map_chr(json, "DataType"),
    title = trimws(map_chr(json, \(x) x$Indicator %||% NA_character_)),
    date = parse_sarb_date(map_chr(json, \(x) x$LatestDate %||% NA_character_)),
    updated = as.Date(map_chr(json, \(x) x$LastPeriod %||% NA_character_), "%Y-%m-%d")
  )
}

#' Fetch South African Reserve Bank (SARB) release data
#'
#' Retrieve the latest values of a data set in the monthly release of selected data from the South
#' African Reserve Bank web API.
#'
#' @param type (`character(1)`)\cr
#'   The code of the data set to query (e.g., `"MRDMA"` for money and banking). See
#'   [sarb_releases()] for the available data sets.
#' @returns A [data.table::data.table()] with the latest values of each series, usually the four
#'   most recent periods. The `key` column holds the series key that [sarb_data()] accepts. A
#'   `type` that the SARB doesn't know returns no rows, because the API doesn't report it as an
#'   error.
#' @source <https://custom.resbank.co.za/SarbWebApi/swagger/index.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # money and banking
#' sarb_release_data("MRDMA")
#' }
sarb_release_data = function(type) {
  assert_string(type, min.chars = 1L)
  json = sarb("ReleaseOfSelectedData/MonthlyIndicators", toupper(type))
  parse_sarb_release_data(json)
}

parse_sarb_release_data = function(json) {
  # values are formatted like "1\u00a0424\u00a0136" and "8,57"
  value = map_chr(json, \(x) x$Value %||% NA_character_)
  value = chartr(",", ".", gsub("[[:space:]\u00a0]", "", value))
  dt = as.data.table(list(
    date = parse_sarb_date(map_chr(json, "Period")),
    key = map_chr(json, "TimeSeriesCode"),
    value = as.numeric(value),
    title = trimws(map_chr(json, \(x) x$MeasureName %||% NA_character_)),
    section = trimws(map_chr(json, \(x) x$CategoryName %||% NA_character_)),
    description = trimws(map_chr(json, \(x) x$Description %||% NA_character_))
  ))
  setorderv(dt, c("section", "key", "date"))
  dt[]
}

sarb = function(...) {
  base_request("https://custom.resbank.co.za/SarbWebApi/WebIndicators") |>
    req_url_path_append(...) |>
    req_perform() |>
    resp_body_json()
}
