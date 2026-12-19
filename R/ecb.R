#' Fetch European Central Bank (ECB) data
#'
#' Retrieve time series data from the ECB SDMX Web Service.
#'
#' @param flow (`character(1)`)\cr
#'   Flow to query.
#' @param key (`character()` | `NULL`)\cr
#'   The series keys to query.
#' @param start_period (`character(1)` | `integer(1)` | `NULL`)\cr
#'   Start date of the data. Supported formats:
#'   * YYYY for annual data (e.g., `2019`)
#'   * YYYY-S\[1-2\] for semi-annual data (e.g., `"2019-S1"`)
#'   * YYYY-Q\[1-4\] for quarterly data (e.g., `"2019-Q1"`)
#'   * YYYY-MM for monthly data (e.g., `"2019-01"`)
#'   * YYYY-W\[01-53\] for weekly data (e.g., `"2019-W01"`)
#'   * YYYY-MM-DD for daily and business data (e.g., `"2019-01-01"`)
#'
#'   If `NULL`, no start date restriction is applied (data retrieved from the earliest available
#'   date). Default `NULL`.
#' @param end_period (`character(1)` | `integer(1)` | `NULL`)\cr
#'   End date of the data, in the same format as start_period. If `NULL`, no end date restriction is
#'   applied (data retrieved up to the most recent available date). Default `NULL`.
#' @param first_n (`numeric(1)` | `NULL`)\cr
#'   Number of observations to retrieve from the start of the series. If `NULL`, no restriction is
#'   applied. Default `NULL`.
#' @param last_n (`numeric(1)` | `NULL`)\cr
#'   Number of observations to retrieve from the end of the series. If `NULL`, no restriction is
#'   applied. Default `NULL`.
#' @param updated_after (`character(1)` | `Date(1)` | `POSIXct(1)` | `NULL`)\cr
#'   Retrieve only observations updated after the given timestamp (e.g.,
#'   `"2024-06-01T00:00:00"`). Useful for incremental retrieval. If `NULL`, no restriction is
#'   applied. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://data.ecb.europa.eu/help/api/data>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # fetch US dollar/Euro exchange rate
#' ecb_data("EXR", "D.USD.EUR.SP00.A")
#'
#' # fetch data for multiple keys
#' ecb_data("EXR", c("D.USD", "JPY.EUR.SP00.A"))
#' }
ecb_data = function(
  flow,
  key = NULL,
  start_period = NULL,
  end_period = NULL,
  first_n = NULL,
  last_n = NULL,
  updated_after = NULL
) {
  assert_string(flow, min.chars = 1L)
  assert_character(key, min.chars = 1L, min.len = 1L, any.missing = FALSE, null.ok = TRUE)
  assert_period(start_period)
  assert_period(end_period)
  first_n = assert_count(first_n, null.ok = TRUE, positive = TRUE, coerce = TRUE)
  last_n = assert_count(last_n, null.ok = TRUE, positive = TRUE, coerce = TRUE)
  updated_after = assert_timestampish(updated_after, null.ok = TRUE)

  resource = sdmx_data_resource(flow, key, default_key = "all")
  xml = ecb(
    resource = resource,
    accept = sdmx_generic_data,
    startPeriod = start_period,
    endPeriod = end_period,
    firstNObservations = first_n,
    lastNObservations = last_n,
    updatedAfter = updated_after
  )
  parse_ecb_data(xml)
}

#' Fetch Euro foreign exchange reference rates
#'
#' Fetch the latest or historical Euro foreign exchange reference rates from the
#' European Central Bank (ECB).
#'
#' @details
#' Note you can achieve the same by calling the [ecb_data()] function with the right
#' parameters for each currency.
#'
#' The reference rates are usually updated at around 16:00 CET every working day, except on [TARGET
#' closing days](https://www.ecb.europa.eu/ecb/contacts/working-hours/html/index.en.html).
#'
#' They are based on the daily concertation procedure between central banks across
#' Europe, which normally takes place around 14:10 CET. The reference rates are
#' published for information purposes only.
#' Using the rates for transaction purposes is strongly discouraged.
#'
#' @param x (`character(1)`)\cr
#'   One of `"latest"` or `"history"`. Default `"latest"`.
#' @returns A [data.table::data.table()] with the exchange rates.
#' @source <https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html>
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' ecb_fx_rates()
#' }
ecb_fx_rates = function(x = "latest") {
  assert_choice(x, c("latest", "history"))
  url = switch(
    x,
    latest = "https://www.ecb.europa.eu/stats/eurofxref/eurofxref.zip",
    history = "https://www.ecb.europa.eu/stats/eurofxref/eurofxref-hist.zip"
  )
  tf = tempfile()
  on.exit(unlink(tf), add = TRUE)
  curl::curl_download(url, tf)
  dt = fread(file = tf, sep = ",", na.strings = c("NA", "N/A"))
  Date = NULL
  dt[, let(Date = parse_ecb_fx_date(Date))]
  dt[, names(.SD) := map(.SD, as.numeric), .SDcols = !"Date"]
  dt = dt |>
    melt(id.vars = "Date", variable.name = "currency", value.name = "rate", na.rm = TRUE, variable.factor = FALSE) |>
    setnames(tolower)
  dt[]
}

parse_ecb_fx_date = function(x) {
  if (all(grepl("^\\d{4}-\\d{2}-\\d{2}$", x))) {
    return(as.Date(x))
  }
  with_time_locale("C", as.Date(x, "%d %B %Y"))
}

#' @rdname ecb_fx_rates
#' @export
ecb_euro_rates = ecb_fx_rates

#' Fetch European Central Bank (ECB) metadata
#'
#' Retrieve metadata from the ECB time series database via the SDMX Web Service.
#'
#' @param type (`character(1)`)\cr
#'   The type of metadata to query. One of: `"datastructure"`, `"dataflow"`, `"codelist"`, or
#'   `"concept"`.
#' @param agency (`character(1)` | `NULL`)\cr
#'   The id of the agency to query. Default `NULL`.
#' @param id (`character(1)` | `NULL`)\cr
#'   The id of the resource to query. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested metadata.
#' The columns are:
#'   \item{agency}{The agency of the metadata}
#'   \item{id}{The id of the metadata}
#'   \item{name}{The name of the metadata}
#' @source <https://data.ecb.europa.eu/help/api/metadata>
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' ecb_metadata("datastructure")
#' ecb_metadata("datastructure", "ECB")
#' ecb_metadata("datastructure", "ECB", "ECB_EXR1")
#' ecb_metadata("datastructure", id = "ECB_EXR1")
#' }
ecb_metadata = function(type, agency = NULL, id = NULL) {
  assert_choice(type, c("datastructure", "dataflow", "codelist", "concept"))
  meta = sdmx_metadata_type(type)
  fetch_ecb_metadata(meta$resource, meta$xpath, agency, id)
}

#' Fetch European Central Bank (ECB) dimensions
#'
#' Retrieve the dimension structure for a given dataflow from the ECB SDMX Web Service.
#'
#' @param id (`character(1)`)\cr
#'   The id of the data structure definition to query (e.g., `"ECB_EXR1"`).
#' @returns A [data.table::data.table()] with columns:
#'   \item{id}{The dimension id (e.g., `"FREQ"`, `"CURRENCY"`)}
#'   \item{position}{The position of the dimension in the series key}
#'   \item{codelist}{The id of the associated codelist (e.g., `"CL_FREQ"`)}
#' @source <https://data.ecb.europa.eu/help/api/metadata>
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' ecb_dimension("ECB_EXR1")
#' }
ecb_dimension = function(id) {
  assert_string(id, min.chars = 1L)
  resource = paste("datastructure", "ECB", toupper(id), sep = "/")
  xml = ecb(resource)
  sdmx_dimension(xml)
}

fetch_ecb_metadata = function(resource, xpath, agency = NULL, id = NULL) {
  assert_string(agency, min.chars = 1L, null.ok = TRUE)
  assert_string(id, min.chars = 1L, null.ok = TRUE)

  agency = if (is.null(agency)) "all" else toupper(agency)
  id = if (is.null(id)) "all" else toupper(id)
  resource = paste(resource, agency, id, sep = "/")
  xml = ecb(resource)
  entries = xml2::xml_find_all(xml, xpath)
  parse_ecb_metadata(entries)
}

parse_ecb_data = function(xml) {
  ns = xml2::xml_ns(xml)
  series = xml2::xml_find_all(xml, ".//generic:Series", ns)
  res = map_dtr(
    series,
    function(x) {
      series_key = sdmx_values(x, "SeriesKey", ns)
      attrs = sdmx_values(x, "Attributes", ns)
      names(attrs) = replace(names(attrs), names(attrs) == "title_compl", "description")
      data = c(series_key, attrs)
      data$key = paste(series_key, collapse = ".")
      data$freq = sdmx_freq(data$freq)
      data[c("date", "value")] = sdmx_obs(x, data$freq, ns)
      as.data.table(data)
    },
    .fill = TRUE
  )
  setcolorder(res, col_order, skip_absent = TRUE)
  res[]
}

parse_ecb_metadata = function(entries) {
  dt = sdmx_metadata(entries)
  dt[, let(agency = xml2::xml_attr(entries, "agencyID"))]
  setcolorder(dt, c("agency", "id", "name"))
  dt[]
}

ecb_error_body = function(resp) {
  c(sdmx_error_body(resp), "See docs at <https://data.ecb.europa.eu/help/api/status-codes>")
}

ecb = function(resource, ..., accept = NULL) {
  sdmx_request("https://data-api.ecb.europa.eu/service/", resource, ..., accept = accept, error_body = ecb_error_body)
}
