#' Fetch Sveriges Riksbank (SRb) data
#'
#' Retrieve time series data from the Sveriges Riksbank SWEA API.
#'
#' @param series (`character(1)`)\cr
#'   The series ID to query. See [srb_series()] for available series.
#' @param start_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   Start date of the data (e.g., `"2024-01-01"`). If `NULL`, all available data is returned.
#'   Default `NULL`.
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the data, in the same format as start_date. If `NULL`, data up to the latest
#'   available date is returned. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://developer.api.riksbank.se/>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # fetch USD/SEK exchange rate
#' srb_data("SEKUSDPMI", start_date = "2024-01-01")
#'
#' # fetch EUR/SEK exchange rate
#' srb_data("SEKEURPMI", start_date = "2024-01-01")
#' }
srb_data = function(series, start_date = NULL, end_date = NULL) {
  assert_string(series, min.chars = 1L)
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  start_date = start_date %||% as.Date("1900-01-01")
  if (is.null(end_date)) {
    end_date = as.Date(srb("Observations/Latest", series)$date)
  }

  json = srb("Observations", series, format(start_date), format(end_date))
  parse_srb_data(json, series)
}

#' Fetch Sveriges Riksbank (SRb) series metadata
#'
#' Retrieve available series or group metadata from the Sveriges Riksbank SWEA API.
#'
#' @param type (`character(1)`)\cr
#'   The type of metadata to query. One of `"series"` or `"groups"`. Default `"series"`.
#' @returns A [data.table::data.table()] with the requested metadata.
#' @source <https://developer.api.riksbank.se/>
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' srb_series()
#' }
srb_series = function(type = "series") {
  assert_choice(type, c("series", "groups"))
  if (type == "series") {
    parse_srb_series(srb("Series"))
  } else {
    parse_srb_groups(srb("Groups"))
  }
}

parse_srb_data = function(json, series) {
  if (length(json) == 0L) {
    return(as.data.table(list(date = as.Date(character()), key = character(), value = numeric())))
  }
  value = NULL
  dt = rbindlist(json)
  dt[, let(
    date = as.Date(date),
    key = toupper(series),
    value = as.numeric(value)
  )]
  setcolorder(dt, c("date", "key", "value"))
  dt[]
}

parse_srb_series = function(json) {
  dt = json |>
    map_dtr(\(x) setDT(map(x, \(v) v %||% NA_character_))) |>
    setnames(convert_camel_case)
  dt[]
}

parse_srb_groups = function(json) {
  if (!is.null(json$groupId)) {
    json = list(json)
  }

  flatten_groups = function(groups) {
    res = list()
    for (g in groups) {
      children = g$childGroups
      g$childGroups = NULL
      res = c(res, list(setDT(map(g, \(v) v %||% NA_character_))))
      if (length(children) > 0L) {
        res = c(res, flatten_groups(children))
      }
    }
    res
  }

  dt = json |>
    flatten_groups() |>
    rbindlist() |>
    setnames(convert_camel_case)
  dt[]
}

#' Fetch Sveriges Riksbank (SRb) cross rates
#'
#' Compute cross exchange rates between two currency series from the Sveriges Riksbank SWEA API.
#'
#' @param series1 (`character(1)`)\cr
#'   The first series ID (e.g., `"SEKUSDPMI"`).
#' @param series2 (`character(1)`)\cr
#'   The second series ID (e.g., `"SEKEURPMI"`).
#' @inheritParams srb_data
#' @returns A [data.table::data.table()] with the cross rate data.
#' @source <https://developer.api.riksbank.se/>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # USD/EUR cross rate
#' srb_cross_rates("SEKUSDPMI", "SEKEURPMI", start_date = "2024-01-01", end_date = "2024-01-31")
#' }
srb_cross_rates = function(series1, series2, start_date, end_date = NULL) {
  assert_string(series1, min.chars = 1L)
  assert_string(series2, min.chars = 1L)
  start_date = assert_dateish(start_date)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  json = srb("CrossRates", series1, series2, format(start_date), end_date %&&% format(end_date))
  series = paste(series1, series2, sep = "/")
  parse_srb_data(json, series)
}

#' Fetch Sveriges Riksbank (SRb) calendar days
#'
#' Retrieve Swedish banking calendar information from the Sveriges Riksbank SWEA API.
#'
#' @param start_date (`Date(1)` | `character(1)`)\cr
#'   Start date of the range (e.g., `"2024-01-01"`).
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the range. If `NULL`, data up to the latest available date is returned.
#'   Default `NULL`.
#' @returns A [data.table::data.table()] with the calendar day information.
#' @source <https://developer.api.riksbank.se/>
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' srb_calendar("2024-01-01", "2024-01-31")
#' }
srb_calendar = function(start_date, end_date = NULL) {
  start_date = assert_dateish(start_date)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  json = srb("CalendarDays", format(start_date), end_date %&&% format(end_date))
  parse_srb_calendar(json)
}

parse_srb_calendar = function(json) {
  if (length(json) == 0L) {
    return(data.table(
      calendar_date = as.Date(character()),
      swedish_bankday = logical(),
      week_year = integer(),
      week_number = integer(),
      quarter_number = integer(),
      ultimo = logical()
    ))
  }
  dt = setnames(rbindlist(json), convert_camel_case)
  calendar_date = NULL
  dt[, let(calendar_date = as.Date(calendar_date))]
  dt[]
}

#' Fetch Sveriges Riksbank (SRb) SWESTR rates
#'
#' Retrieve the Swedish krona Short Term Rate (SWESTR), its compounded averages, or its index from
#' the Sveriges Riksbank SWESTR API.
#'
#' @param series (`character(1)`)\cr
#'   The series to query. One of `"SWESTR"` for the rate, `"SWESTRAVG1W"`, `"SWESTRAVG1M"`,
#'   `"SWESTRAVG2M"`, `"SWESTRAVG3M"`, or `"SWESTRAVG6M"` for a compounded average, or
#'   `"SWESTRINDEX"` for the index. Default `"SWESTR"`.
#' @inheritParams srb_data
#' @returns A [data.table::data.table()] with the requested data. The `value` column holds the rate
#'   or average in percent, or the index value. `"SWESTR"` also returns the trimmed `pctl12_5` and
#'   `pctl87_5` percentiles, the `volume` in millions of Swedish kronor, and the number of
#'   transactions and reporting agents, which are `NA` on days when the Riksbank used an
#'   alternative calculation. The compounded averages also return the `start_date` of the
#'   averaging period.
#' @source <https://developer.api.riksbank.se/>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # fetch the SWESTR rate
#' srb_swestr(start_date = "2024-01-01", end_date = "2024-01-31")
#'
#' # fetch the 3-month compounded average
#' srb_swestr("SWESTRAVG3M", start_date = "2024-01-01", end_date = "2024-01-31")
#'
#' # fetch the index
#' srb_swestr("SWESTRINDEX", start_date = "2024-01-01", end_date = "2024-01-31")
#' }
srb_swestr = function(series = "SWESTR", start_date = NULL, end_date = NULL) {
  assert_choice(series, srb_swestr_series)
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  start_date = start_date %||% as.Date("1900-01-01")
  path = switch(
    series,
    SWESTR = "all/SWESTR",
    SWESTRINDEX = "index/SWESTRINDEX",
    file.path("avg", series)
  )
  json = srb_swestr_request(
    path,
    fromDate = format(start_date),
    toDate = end_date %&&% format(end_date)
  )
  parse_srb_swestr(json, series)
}

srb_swestr_series = c(
  "SWESTR",
  "SWESTRAVG1W",
  "SWESTRAVG1M",
  "SWESTRAVG2M",
  "SWESTRAVG3M",
  "SWESTRAVG6M",
  "SWESTRINDEX"
)

parse_srb_swestr = function(json, series) {
  if (length(json) == 0L) {
    return(srb_swestr_empty(series))
  }
  value = publication_time = alternative_calculation_reason = start_date = NULL
  dt = json |>
    map_dtr(\(x) setDT(map(x, \(v) v %||% NA))) |>
    setnames(convert_camel_case) |>
    setnames("rate", "value", skip_absent = TRUE)
  dt[, let(
    date = as.Date(date),
    key = series,
    value = as.numeric(value),
    publication_time = parse_timestamp(publication_time)
  )]
  if (series == "SWESTR") {
    dt[, names(.SD) := map(.SD, as.numeric), .SDcols = patterns("^pctl")]
    dt[, names(.SD) := map(.SD, as.integer), .SDcols = patterns("^(volume|number_of)")]
    dt[, let(alternative_calculation_reason = as.character(alternative_calculation_reason))]
  } else if (series != "SWESTRINDEX") {
    dt[, let(start_date = as.Date(start_date))]
  }
  setcolorder(dt, names(srb_swestr_empty(series)))
  dt[]
}

srb_swestr_empty = function(series) {
  dt = as.data.table(list(date = as.Date(character()), key = character(), value = numeric()))
  if (series == "SWESTR") {
    dt[, let(
      pctl12_5 = numeric(),
      pctl87_5 = numeric(),
      volume = integer(),
      number_of_transactions = integer(),
      number_of_agents = integer(),
      alternative_calculation = logical(),
      alternative_calculation_reason = character()
    )]
  } else if (series != "SWESTRINDEX") {
    dt[, let(start_date = as.Date(character()))]
  }
  dt[, let(publication_time = parse_timestamp(character()), republication = logical())]
  dt[]
}

srb_swestr_request = function(path, ...) {
  resp = base_request("https://api.riksbank.se/swestr/v1") |>
    req_url_path_append(path) |>
    req_url_query(...) |>
    req_error(is_error = srb_swestr_is_error, body = srb_error_body) |>
    req_perform()
  if (!resp_has_body(resp)) {
    return(list())
  }
  resp_body_json(resp)
}

srb_swestr_is_error = function(resp) {
  status = resp_status(resp)
  status >= 400L && !(status == 404L && !resp_has_body(resp))
}

srb = function(...) {
  resp = base_request("https://api.riksbank.se/swea/v1") |>
    req_url_path_append(...) |>
    req_error(body = srb_error_body) |>
    req_perform()
  if (!resp_has_body(resp)) {
    return(list())
  }
  resp_body_json(resp)
}

srb_error_body = function(resp) {
  if (identical(resp_content_type(resp), "application/json")) {
    json = resp_body_json(resp)
    if (is.character(json)) json else json[["message"]]
  } else {
    resp_body_string(resp, "UTF-8")
  }
}
