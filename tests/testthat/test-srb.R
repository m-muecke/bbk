test_that("srb_data input validation works", {
  expect_error(srb_data(1L))
  expect_error(srb_data(TRUE))
  expect_error(srb_data(NULL))
  expect_error(srb_data(NA))
  expect_error(srb_data(c("a", "b")))
  # start_date
  expect_error(srb_data("SEKUSDPMI", start_date = TRUE))
  expect_error(srb_data("SEKUSDPMI", start_date = c("a", "b")))
  # end_date
  expect_error(srb_data("SEKUSDPMI", end_date = TRUE))
  expect_error(srb_data("SEKUSDPMI", end_date = c("a", "b")))
  # api_key
  expect_error(srb_data("SEKUSDPMI", api_key = ""))
  expect_error(srb_data("SEKUSDPMI", api_key = 1L))
})

test_that("srb_key reads RIKSBANK_KEY and is NULL when it isn't set", {
  withr::local_envvar(RIKSBANK_KEY = "abc")
  expect_identical(srb_key(), "abc")
  withr::local_envvar(RIKSBANK_KEY = "")
  expect_null(srb_key())
})

test_that("srb_data and srb_swestr send the API key header only when a key is supplied", {
  keys = character()
  httr2::local_mocked_responses(function(req) {
    key = httr2::req_get_headers(req, "reveal")[["Ocp-Apim-Subscription-Key"]]
    keys <<- c(keys, key %||% NA_character_)
    httr2::response(204L)
  })
  srb_data("SEKEURPMI", "2024-01-01", "2024-01-31", api_key = "abc")
  srb_swestr(api_key = "abc")
  srb_data("SEKEURPMI", "2024-01-01", "2024-01-31", api_key = NULL)
  srb_swestr(api_key = NULL)
  expect_identical(keys, c("abc", "abc", NA, NA))
})

test_that("srb_data sends one request and only appends end_date when supplied", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response(204L)
  })
  srb_data("SEKEURPMI", api_key = NULL)
  srb_data("SEKEURPMI", "2024-01-01", api_key = NULL)
  srb_data("SEKEURPMI", "2024-01-01", "2024-01-31", api_key = NULL)
  base = "https://api.riksbank.se/swea/v1/Observations/SEKEURPMI"
  expect_identical(
    urls,
    file.path(base, c("1900-01-01", "2024-01-01", "2024-01-01/2024-01-31"))
  )
})

test_that("parse_srb_data works", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-data.json"), simplifyVector = FALSE)
  actual = parse_srb_data(json, "SEKUSDPMI")
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$value)
  expect_names(names(actual), must.include = c("date", "key", "value"))
})

test_that("parse_srb_data handles empty response", {
  actual = parse_srb_data(list(), "SEKUSDPMI")
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), must.include = c("date", "key", "value"))
})

test_that("srb_data returns an empty table when the API answers 204 No Content", {
  httr2::local_mocked_responses(\(req) httr2::response(204L))
  actual = srb_data("SEKUSDPMI", start_date = "2024-01-06", end_date = "2024-01-07")
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), must.include = c("date", "key", "value"))
})

test_that("srb_cross_rates input validation works", {
  expect_error(srb_cross_rates(1L, "b", "2024-01-01"))
  expect_error(srb_cross_rates("a", 1L, "2024-01-01"))
  expect_error(srb_cross_rates("a", "b", NULL))
  expect_error(srb_cross_rates("a", "b", "2024-01-01", end_date = TRUE))
})

test_that("srb_cross_rates works", {
  json = readRDS(test_path("fixtures", "srb-crossrates.rds"))
  actual = parse_srb_data(json, "SEKUSDPMI/SEKEURPMI")
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$value)
  expect_set_equal(actual$key, "SEKUSDPMI/SEKEURPMI")
})

test_that("srb_calendar input validation works", {
  expect_error(srb_calendar(1L))
  expect_error(srb_calendar(NULL))
  expect_error(srb_calendar("2024-01-01", end_date = TRUE))
})

test_that("srb_cross_rates and srb_calendar only append end_date when supplied", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response(204L)
  })
  srb_cross_rates("SEKEURPMI", "SEKUSDPMI", "2024-01-01")
  srb_cross_rates("SEKEURPMI", "SEKUSDPMI", "2024-01-01", "2024-01-31")
  srb_calendar("2024-01-01")
  srb_calendar("2024-01-01", "2024-01-31")
  base = "https://api.riksbank.se/swea/v1"
  expect_identical(
    urls,
    c(
      file.path(base, "CrossRates/SEKEURPMI/SEKUSDPMI/2024-01-01"),
      file.path(base, "CrossRates/SEKEURPMI/SEKUSDPMI/2024-01-01/2024-01-31"),
      file.path(base, "CalendarDays/2024-01-01"),
      file.path(base, "CalendarDays/2024-01-01/2024-01-31")
    )
  )
})

test_that("parse_srb_calendar works", {
  json = readRDS(test_path("fixtures", "srb-calendar.rds"))
  actual = parse_srb_calendar(json)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$calendar_date)
  expect_logical(actual$swedish_bankday)
  expect_names(names(actual), must.include = c("calendar_date", "swedish_bankday", "week_number"))
})

test_that("parse_srb_calendar handles empty response", {
  actual = parse_srb_calendar(list())
  expect_data_table(actual, nrows = 0L)
  expect_date(actual$calendar_date)
  expect_names(names(actual), must.include = c("calendar_date", "swedish_bankday", "week_number"))
})

test_that("srb_series input validation works", {
  expect_error(srb_series(1L))
  expect_error(srb_series("invalid"))
})

test_that("parse_srb_series works", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-series.json"), simplifyVector = FALSE)
  actual = parse_srb_series(json)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), must.include = c("series_id", "source", "long_description"))
  expect_choice("SEKUSDPMI", actual$series_id)
})

test_that("parse_srb_forecast_series works", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-forecast-series.json"), simplifyVector = FALSE)
  actual = parse_srb_forecast_series(json)
  expect_names(
    names(actual),
    identical.to = c("series_id", "decimals", "start_date", "description", "source_agency", "unit", "note")
  )
  expect_identical(actual$series_id, c("SEQGDPNAASA", "SEQGDPNAYSA", "SEQGDPNAACA"))
  expect_identical(actual$start_date[[1L]], as.Date("1981-03-31"))
  expect_identical(actual$unit[[1L]], "Million, SEK, constant prices")
})

test_that("parse_srb_forecast_series handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-forecast-series.json"), simplifyVector = FALSE)
  actual = parse_srb_forecast_series(list())
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_srb_forecast_series(json), class))
})

test_that("parse_srb_groups handles a single root group and nested children", {
  json = list(
    groupId = 1L,
    name = "Interest rates and exchange rates",
    description = "",
    childGroups = list(
      list(groupId = 11L, name = "Exchange rates", description = "d", childGroups = list()),
      list(groupId = 137L, name = "Riksbank interest rates", description = "e")
    )
  )
  actual = parse_srb_groups(json)
  expect_data_table(actual, nrows = 3L)
  expect_identical(actual$group_id, c(1L, 11L, 137L))
  expect_identical(actual$name[[2L]], "Exchange rates")
})

test_that("parse_srb_groups works", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-groups.json"), simplifyVector = FALSE)
  actual = parse_srb_groups(json)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), must.include = c("group_id", "name"))
})

test_that("srb_swestr input validation works", {
  expect_error(srb_swestr(1L))
  expect_error(srb_swestr("swestr"))
  expect_error(srb_swestr("SWESTRAVG9M"))
  expect_error(srb_swestr(c("SWESTR", "SWESTRINDEX")))
  expect_error(srb_swestr(start_date = TRUE))
  expect_error(srb_swestr(end_date = "2024-02-30"))
})

test_that("parse_srb_swestr works", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-swestr.json"), simplifyVector = FALSE)
  actual = parse_srb_swestr(json, "SWESTR")
  expect_data_table(actual, nrows = 4L)
  expect_identical(actual$date[[1L]], as.Date("2024-01-02"))
  expect_set_equal(actual$key, "SWESTR")
  expect_identical(actual$value[[1L]], 3.892)
  expect_identical(actual$volume[[1L]], 47734L)
  expect_identical(actual$alternative_calculation_reason[[1L]], NA_character_)
  expect_identical(
    actual$publication_time[[1L]],
    as.POSIXct("2024-01-03 08:00:00", tz = "UTC")
  )
})

test_that("parse_srb_swestr keeps column types for an alternative calculation", {
  json = list(list(
    rate = 2.394,
    date = "2023-01-25",
    pctl12_5 = NULL,
    pctl87_5 = NULL,
    volume = NULL,
    alternativeCalculation = TRUE,
    alternativeCalculationReason = "4",
    publicationTime = "2023-01-26T15:03:00Z",
    republication = FALSE,
    numberOfTransactions = NULL,
    numberOfAgents = NULL
  ))
  actual = parse_srb_swestr(json, "SWESTR")
  expect_identical(lapply(actual, class), lapply(parse_srb_swestr(list(), "SWESTR"), class))
  expect_identical(actual$volume, NA_integer_)
  expect_identical(actual$pctl12_5, NA_real_)
  expect_identical(actual$alternative_calculation_reason, "4")
})

test_that("parse_srb_swestr works for compounded averages", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-swestr-avg.json"), simplifyVector = FALSE)
  actual = parse_srb_swestr(json, "SWESTRAVG3M")
  expect_names(
    names(actual),
    identical.to = c("date", "key", "value", "start_date", "publication_time", "republication")
  )
  expect_identical(actual$value[[1L]], 3.50363)
  expect_identical(actual$start_date[[1L]], as.Date("2023-10-02"))
})

test_that("parse_srb_swestr works for the index", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-swestr-index.json"), simplifyVector = FALSE)
  actual = parse_srb_swestr(json, "SWESTRINDEX")
  expect_names(names(actual), identical.to = c("date", "key", "value", "publication_time", "republication"))
  expect_identical(actual$value[[1L]], 103.87101153)
})

test_that("parse_srb_swestr returns the same columns for an empty response", {
  fixtures = c(SWESTR = "srb-swestr", SWESTRAVG3M = "srb-swestr-avg", SWESTRINDEX = "srb-swestr-index")
  for (series in names(fixtures)) {
    file = test_path("fixtures", paste0(fixtures[[series]], ".json"))
    actual = parse_srb_swestr(jsonlite::fromJSON(file, simplifyVector = FALSE), series)
    empty = parse_srb_swestr(list(), series)
    expect_data_table(empty, nrows = 0L)
    expect_identical(lapply(empty, class), lapply(actual, class))
  }
})

test_that("srb_swestr returns an empty table when the API answers 404 without a body", {
  httr2::local_mocked_responses(\(req) httr2::response(404L))
  actual = srb_swestr(start_date = "2024-01-06", end_date = "2024-01-07")
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), must.include = c("date", "key", "value"))
})

test_that("srb_swestr errors when the API answers 404 with a body", {
  httr2::local_mocked_responses(function(req) {
    httr2::response_json(404L, body = list(statusCode = 404L, message = "Resource not found"))
  })
  expect_error(srb_swestr(), class = "httr2_http_404")
})

test_that("srb_error_body reads the message from JSON error bodies", {
  order = httr2::response_json(400L, body = "From date must be less than To date.")
  expect_identical(srb_error_body(order), "From date must be less than To date.")
  limit = httr2::response_json(
    429L,
    body = list(statusCode = 429L, message = "Rate limit is exceeded. Try again in 41 seconds.")
  )
  expect_identical(srb_error_body(limit), "Rate limit is exceeded. Try again in 41 seconds.")
})

test_that("srb_data shows the HTTP status when the API answers an error without a body", {
  httr2::local_mocked_responses(\(req) httr2::response(404L))
  expect_error(srb_data("SEKUSDPMI", api_key = NULL), class = "httr2_http_404")
})

test_that("srb_swestr builds the request for each series", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response(404L)
  })
  srb_swestr()
  srb_swestr("SWESTRAVG1W", "2024-01-01")
  srb_swestr("SWESTRINDEX", "2024-01-01", "2024-01-31")
  base = "https://api.riksbank.se/swestr/v1"
  expect_identical(
    urls,
    c(
      file.path(base, "all/SWESTR?fromDate=1900-01-01"),
      file.path(base, "avg/SWESTRAVG1W?fromDate=2024-01-01"),
      file.path(base, "index/SWESTRINDEX?fromDate=2024-01-01&toDate=2024-01-31")
    )
  )
})

test_that("srb_forecasts input validation works", {
  expect_error(srb_forecasts(1L))
  expect_error(srb_forecasts(NULL))
  expect_error(srb_forecasts(c("a", "b")))
  expect_error(srb_forecasts("SEQGDPNAYCA", policy_round = 2024L))
  expect_error(srb_forecasts("SEQGDPNAYCA", policy_round = "2024-3"), "Must comply to pattern")
  expect_error(srb_forecasts("SEQGDPNAYCA", policy_round = c("2024:1", "2024:2")))
})

test_that("parse_srb_forecasts works", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-forecasts.json"), simplifyVector = FALSE)
  actual = parse_srb_forecasts(json)
  expect_names(
    names(actual),
    identical.to = c(
      "date",
      "key",
      "value",
      "policy_round",
      "policy_round_date",
      "cutoff_date",
      "forecast",
      "title",
      "unit"
    )
  )
  expect_data_table(actual, nrows = 10L)
  expect_set_equal(actual$key, "SEQGDPNAYCA")
  expect_identical(actual$policy_round, rep(c("2026:2", "2026:3"), each = 5L))
  expect_identical(actual$policy_round_date, as.Date(rep(c("2026-06-17", "2026-09-24"), each = 5L)))
  expect_identical(actual$cutoff_date, as.Date(rep(c("2026-03-31", "2026-06-30"), each = 5L)))
  expect_identical(actual$date[1:2], as.Date(c("2025-12-31", "2026-03-31")))
  expect_identical(actual$value[1:3], c(2.02, 2.02, 1.93))
  expect_identical(actual$forecast, rep(c(FALSE, TRUE, FALSE, TRUE), c(2L, 3L, 3L, 2L)))
  expect_set_equal(actual$title, "GDP")
  expect_set_equal(actual$unit, "Annual percentage change")
})

test_that("parse_srb_forecasts handles a single policy round", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-forecasts.json"), simplifyVector = FALSE)
  json$data[[1L]]$vintages = json$data[[1L]]$vintages[[1L]]
  actual = parse_srb_forecasts(json)
  expect_data_table(actual, nrows = 5L)
  expect_set_equal(actual$policy_round, "2026:3")
  expect_identical(actual$value, c(2.19, 2.02, 3.3, 2.73, 2.22))
})

test_that("parse_srb_forecasts handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "srb-forecasts.json"), simplifyVector = FALSE)
  actual = parse_srb_forecasts(list())
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_srb_forecasts(json), class))
})

test_that("srb_forecasts returns an empty table when the API answers 404 without a body", {
  httr2::local_mocked_responses(\(req) httr2::response(404L))
  actual = srb_forecasts("FOO")
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), must.include = c("date", "key", "value", "policy_round"))
})

test_that("srb_forecasts reads JSON that the API sends without a content type", {
  body = readBin(test_path("fixtures", "srb-forecasts.json"), "raw", 10000L)
  httr2::local_mocked_responses(\(req) httr2::response(200L, body = body))
  expect_data_table(srb_forecasts("SEQGDPNAYCA"), nrows = 10L)
})

test_that("srb_forecasts and srb_series build the request", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response(404L)
  })
  srb_forecasts("seqgdpnayca")
  srb_forecasts("SEQGDPNAYCA", "2024:3")
  srb_series("forecasts")
  base = "https://api.riksbank.se/monetary_policy_data/v1/forecasts"
  expect_identical(
    urls,
    c(
      paste0(base, "?series=SEQGDPNAYCA"),
      paste0(base, "?series=SEQGDPNAYCA&policy_round_name=2024:3"),
      paste0(base, "/series_ids")
    )
  )
})
