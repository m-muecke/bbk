test_that("sarb_data input validation works", {
  expect_error(sarb_data(1L))
  expect_error(sarb_data(NULL))
  expect_error(sarb_data(NA_character_))
  expect_error(sarb_data(""))
  expect_error(sarb_data(character()))
  expect_error(sarb_data("MMRD002A", start_date = TRUE))
  expect_error(sarb_data("MMRD002A", end_date = "2024-02-30"))
})

test_that("parse_sarb_data works", {
  json = jsonlite::fromJSON(test_path("fixtures", "sarb-data.json"), simplifyVector = FALSE)
  actual = parse_sarb_data(json, "MMRD002A")
  expect_names(names(actual), identical.to = c("date", "key", "value", "title", "description"))
  expect_identical(actual$date, as.Date(c("2024-01-02", "2024-01-03", "2024-01-04")))
  expect_set_equal(actual$key, "MMRD002A")
  expect_identical(actual$value, c(8.25, 8.25, 8.25))
  expect_set_equal(actual$title, "SARB Policy Rate")
})

test_that("parse_sarb_data handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "sarb-data.json"), simplifyVector = FALSE)
  actual = parse_sarb_data(list(), "MMRD002A")
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_sarb_data(json, "MMRD002A"), class))
})

test_that("sarb_data requests each key over the date range", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response_json(body = list())
  })
  actual = sarb_data(c("mmrd002a", "EXCX135D"), "2024-01-01", "2024-01-31")
  expect_data_table(actual, nrows = 0L)
  base = "https://custom.resbank.co.za/SarbWebApi/WebIndicators/Shared/GetTimeseriesObservations"
  expect_identical(
    urls,
    file.path(base, c("MMRD002A", "EXCX135D"), "2024-01-01", "2024-01-31")
  )
})

test_that("sarb_data requests the full history by default", {
  url = NULL
  httr2::local_mocked_responses(function(req) {
    url <<- req$url
    httr2::response_json(body = list())
  })
  sarb_data("MMRD002A")
  expect_match(url, sprintf("MMRD002A/1900-01-01/%s$", Sys.Date()))
})

test_that("sarb_rates input validation works", {
  expect_error(sarb_rates(1L))
  expect_error(sarb_rates("daily"))
  expect_error(sarb_rates(c("home", "market")))
})

test_that("parse_sarb_rates works", {
  json = jsonlite::fromJSON(test_path("fixtures", "sarb-rates.json"), simplifyVector = FALSE)
  actual = parse_sarb_rates(json)
  expect_names(names(actual), identical.to = c("date", "key", "value", "title", "section"))
  expect_identical(actual$date, as.Date(c("2026-11-30", "2026-09-30", "2026-10-31")))
  expect_identical(actual$key, c("BOP5396M", "BOP5398M", "MMSM001R"))
  expect_identical(actual$value[[1L]], 97.8919)
  expect_identical(actual$section[[3L]], "Other interest rates")
})

test_that("parse_sarb_rates handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "sarb-rates.json"), simplifyVector = FALSE)
  actual = parse_sarb_rates(list())
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_sarb_rates(json), class))
})

test_that("parse_sarb_date handles dates and month labels", {
  expect_identical(
    parse_sarb_date(c("2026-12-11", "Nov, 2026", "Feb, 2024", "Dec, 2025")),
    as.Date(c("2026-12-11", "2026-11-30", "2024-02-29", "2025-12-31"))
  )
  expect_identical(parse_sarb_date(c("Foo, 2026", "n/a")), as.Date(c(NA, NA)))
  expect_identical(parse_sarb_date(character()), as.Date(character()))
})

test_that("sarb_indicators input validation works", {
  expect_error(sarb_indicators(1L))
  expect_error(sarb_indicators("monetary"))
  expect_error(sarb_indicators(c("real", "fiscal")))
})

test_that("parse_sarb_indicators works", {
  json = jsonlite::fromJSON(test_path("fixtures", "sarb-indicators.json"), simplifyVector = FALSE)
  actual = parse_sarb_indicators(json)
  expect_names(
    names(actual),
    identical.to = c("date", "key", "value", "title", "section", "unit", "source")
  )
  expect_data_table(actual, nrows = 4L)
  expect_date(actual$date, any.missing = FALSE)
  expect_identical(actual$key[[1L]], "NRI6631L")
  expect_identical(actual$title[[1L]], "Agriculture, forestry and fishing")
  expect_set_equal(actual$unit, "R Million")
  expect_set_equal(actual$source, "SARB")
})

test_that("parse_sarb_indicators handles indicators without a unit or source", {
  json = list(list(
    SectionName = "Other Indicators",
    TsCode = "KBP5260J",
    MeasureName = "Foreign Debt as % of GDP",
    TheValue = 46.9,
    ValueDate = "2025-12-31T00:00:00"
  ))
  actual = parse_sarb_indicators(json)
  expect_identical(actual$date, as.Date("2025-12-31"))
  expect_identical(actual$unit, NA_character_)
  expect_identical(actual$source, NA_character_)
})

test_that("parse_sarb_indicators handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "sarb-indicators.json"), simplifyVector = FALSE)
  actual = parse_sarb_indicators(list())
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_sarb_indicators(json), class))
})

test_that("sarb_rates and sarb_indicators request the resource for each type", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response_json(body = list())
  })
  sarb_rates()
  sarb_rates("fx_monthly")
  sarb_indicators()
  sarb_indicators("other")
  base = "https://custom.resbank.co.za/SarbWebApi/WebIndicators"
  expect_identical(
    urls,
    file.path(
      base,
      c(
        "HomePageRates",
        "HistoricalExchangeRatesMonthly",
        "EconFinDataForSA/GetRealSectorData",
        "OtherIndicators"
      )
    )
  )
})
