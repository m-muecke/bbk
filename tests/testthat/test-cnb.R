test_that("cnb_fx_rates input validation works", {
  expect_error(cnb_fx_rates(date = ""))
  expect_error(cnb_fx_rates(year = -1L))
  expect_error(cnb_fx_rates(lang = "DE"))
  expect_error(cnb_fx_rates(date = "2024-01-01", year = 2024L), "mutually exclusive")
})

test_that("cnb_pribor input validation works", {
  expect_error(cnb_pribor(date = ""))
  expect_error(cnb_pribor(year = -1L))
  expect_error(cnb_pribor(date = "2024-01-01", year = 2024L), "mutually exclusive")
})

test_that("cnb_czeonia input validation works", {
  expect_error(cnb_czeonia(date = ""))
  expect_error(cnb_czeonia(year = -1L))
  expect_error(cnb_czeonia(date = "2024-01-01", year = 2024L), "mutually exclusive")
})

test_that("cnb_fx_other_rates input validation works", {
  expect_error(cnb_fx_other_rates(year_month = "2024"))
  expect_error(cnb_fx_other_rates(year_month = "2024-13"), "Must comply to pattern")
  expect_error(cnb_fx_other_rates(year_month = "2024-00"), "Must comply to pattern")
  expect_error(cnb_fx_other_rates(year = -1L))
  expect_error(cnb_fx_other_rates(lang = "DE"))
  expect_error(cnb_fx_other_rates(year_month = "2024-01", year = 2024L), "Exactly one")
  expect_error(cnb_fx_other_rates(), "Exactly one")
})

test_that("parse_cnb_czeonia works", {
  json = list(
    rates = list(
      list(rate = 6.5, validFor = "2024-01-02", volumeInCZKmio = 100L),
      list(rate = 6.4, validFor = "2024-01-03", volumeInCZKmio = 120L)
    )
  )
  actual = parse_cnb_czeonia(json)
  expect_names(names(actual), identical.to = c("date", "czeonia", "volume"))
  expect_date(actual$date)
  expect_identical(actual$czeonia, c(6.5, 6.4))
  expect_identical(actual$volume, c(100L, 120L))
})

test_that("parse_cnb_czeonia handles a single daily record", {
  json = list(czeoniaDaily = list(rate = 6.5, validFor = "2024-01-02", volumeInCZKmio = 100L))
  actual = parse_cnb_czeonia(json)
  expect_shape(actual, nrow = 1L)
  expect_identical(actual$czeonia, 6.5)
  expect_identical(actual$volume, 100L)
})

test_that("parse_cnb_fx_rates works", {
  json = readRDS(test_path("fixtures", "cnb-fx-rates.rds"))
  actual = parse_cnb_fx_rates(json)
  expect_data_table(actual, min.rows = 1L)
  expect_names(
    names(actual),
    identical.to = c("date", "currency_code", "currency", "country", "amount", "rate")
  )
  expect_date(actual$date)
  expect_double(actual$rate)
})

test_that("parse_cnb_fx_rates handles no rates", {
  actual = parse_cnb_fx_rates(list(rates = list()))
  expect_data_table(actual, nrows = 0L)
  expect_names(
    names(actual),
    identical.to = c("date", "currency_code", "currency", "country", "amount", "rate")
  )
  expect_date(actual$date)
})

test_that("cnb_fx_rates adds names to yearly rates", {
  rate = function(date, code, rate, ...) {
    list(validFor = date, currencyCode = code, amount = 1L, rate = rate, ...)
  }
  local_mocked_bindings(cnb = function(resource, date = NULL, lang = NULL, ...) {
    if (resource == "exrates/daily-year") {
      return(list(
        rates = list(
          rate("2024-01-02", "HRK", 3.1),
          rate("2024-01-02", "USD", 22.1),
          rate("2024-12-31", "USD", 24.2)
        )
      ))
    }
    expect_identical(lang, "CZ")
    if (date == "2024-01-02") {
      list(
        rates = list(
          rate(date, "HRK", 3.1, currency = "kuna", country = "Chorvatsko"),
          rate(date, "USD", 22.1, currency = "dolar (old)", country = "USA")
        )
      )
    } else {
      list(rates = list(rate(date, "USD", 24.2, currency = "dolar", country = "USA")))
    }
  })
  actual = cnb_fx_rates(year = 2024L, lang = "CZ")
  expect_names(
    names(actual),
    identical.to = c("date", "currency_code", "currency", "country", "amount", "rate")
  )
  expect_identical(actual$currency, c("kuna", "dolar", "dolar"))
  expect_identical(actual$country, c("Chorvatsko", "USA", "USA"))
  expect_identical(actual$rate, c(3.1, 22.1, 24.2))
})

test_that("parse_cnb_pribor works", {
  json = readRDS(test_path("fixtures", "cnb-pribor.rds"))
  actual = parse_cnb_pribor(json)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), identical.to = c("date", "period", "pribor"))
  expect_date(actual$date)
  expect_double(actual$pribor)
})

test_that("parse_cnb_pribor handles no rates", {
  actual = parse_cnb_pribor(list(pribs = list()))
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), identical.to = c("date", "period", "pribor"))
  expect_date(actual$date)
  expect_double(actual$pribor)
})

test_that("parse_cnb_czeonia handles no rates", {
  actual = parse_cnb_czeonia(list(rates = list()))
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), identical.to = c("date", "czeonia", "volume"))
  expect_date(actual$date)
  expect_double(actual$czeonia)
  expect_integer(actual$volume)
})

test_that("cnb_error_body only parses JSON error bodies", {
  json = httr2::response_json(400L, body = list(description = "Field: date; Value: notadate"))
  expect_identical(cnb_error_body(json), "Field: date; Value: notadate")
  html = httr2::response(
    502L,
    headers = list("content-type" = "text/html"),
    body = charToRaw("<html><body>Bad Gateway</body></html>")
  )
  expect_null(cnb_error_body(html))
  expect_null(cnb_error_body(httr2::response(500L, body = raw())))
})

test_that("cnb_data input validation works", {
  expect_error(cnb_data(api_key = "x"), "Exactly one")
  expect_error(cnb_data("a", set_id = "b", api_key = "x"), "Exactly one")
  expect_error(cnb_data("a", api_key = ""))
  expect_error(cnb_data("a", start_period = "", api_key = "x"))
  expect_error(cnb_data(NA_character_, api_key = "x"), "Contains missing values")
  expect_error(cnb_data(character(), api_key = "x"), "Must have length >= 1")
  expect_error(cnb_data("a", snapshot_id = NA_character_, api_key = "x"), "Contains missing values")
})

test_that("cnb_indicators input validation works", {
  expect_error(cnb_indicators(api_key = "x"), "Exactly one")
  expect_error(cnb_indicators(set_id = "a", base_id = "b", api_key = "x"), "Exactly one")
  expect_error(cnb_indicators(set_id = "a", lang = "de", api_key = "x"))
  expect_error(cnb_indicators(set_id = "a", api_key = ""))
  expect_error(cnb_indicators(NA_character_, api_key = "x"), "Contains missing values")
})

test_that("cnb_snapshots input validation works", {
  expect_error(cnb_snapshots(lang = "de", api_key = "x"))
  expect_error(cnb_snapshots(api_key = ""))
})

test_that("parse_cnb_data works", {
  dt = readRDS(test_path("fixtures", "cnb-arad-data.rds"))
  actual = parse_cnb_data(dt)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), identical.to = c("date", "indicator_id", "snapshot_id", "value"))
  expect_date(actual$date)
  expect_character(actual$indicator_id, any.missing = FALSE)
  expect_double(actual$value)
})

test_that("parse_cnb_data parses values and snapshot ids", {
  dt = data.table(
    indicator_id = c("X", "X", "X"),
    snapshot_id = c("NULL", "", "29"),
    period = c("20230131", "20230228", "20230331"),
    value = c("1 234,56", "2,5", "-3,0")
  )
  actual = parse_cnb_data(dt)
  expect_equal(actual$date, as.Date(c("2023-01-31", "2023-02-28", "2023-03-31")))
  expect_equal(actual$value, c(1234.56, 2.5, -3))
  expect_equal(actual$snapshot_id, c(NA_character_, NA_character_, "29"))
})

test_that("parse_cnb_data handles empty input", {
  empty = data.table(
    indicator_id = character(),
    snapshot_id = character(),
    period = character(),
    value = character()
  )
  actual = parse_cnb_data(empty)
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), identical.to = c("date", "indicator_id", "snapshot_id", "value"))
  expect_date(actual$date)
  expect_double(actual$value)
})

test_that("parse_cnb_dimension coerces dim_rank", {
  dt = readRDS(test_path("fixtures", "cnb-arad-dimension.rds"))
  actual = parse_cnb_dimension(dt)
  expect_data_table(actual, min.rows = 1L)
  expect_integer(actual$dim_rank, any.missing = FALSE)
})

test_that("cnb_fx_averages input validation works", {
  expect_error(cnb_fx_averages("daily"))
  expect_error(cnb_fx_averages(c("monthly", "quarterly")))
  expect_error(cnb_fx_averages(currency = "EURO"))
  expect_error(cnb_fx_averages(currency = 1L))
  expect_error(cnb_fx_averages(year = -1L))
  expect_error(cnb_fx_averages(currency = "EUR", year = 2024L), "mutually exclusive")
})

test_that("parse_cnb_fx_averages works for monthly averages", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-fx-averages.json"), simplifyVector = FALSE)
  actual = parse_cnb_fx_averages(json, "monthly")
  expect_names(
    names(actual),
    identical.to = c("date", "period", "currency_code", "amount", "rate")
  )
  expect_identical(actual$currency_code, rep(c("EUR", "USD"), each = 3L))
  expect_identical(actual$date, as.Date(rep(c("2025-01-01", "2025-02-01", "2025-12-01"), 2L)))
  expect_identical(actual$period, rep(c("JAN", "FEB", "DEC"), 2L))
  expect_identical(actual$rate[1:2], c(25.162, 25.076))
  expect_set_equal(actual$amount, 1L)
})

test_that("parse_cnb_fx_averages dates quarters at their start and cumulative periods at their end", {
  file = test_path("fixtures", "cnb-fx-averages-quarterly.json")
  actual = parse_cnb_fx_averages(jsonlite::fromJSON(file, simplifyVector = FALSE), "quarterly")
  expect_identical(
    actual$date,
    as.Date(c("2025-01-01", "2025-04-01", "2025-07-01", "2025-10-01"))
  )
  expect_identical(actual$period[[2L]], "APR_TO_JUN")
  expect_identical(actual$rate[[1L]], 25.082)

  file = test_path("fixtures", "cnb-fx-averages-cumulative.json")
  actual = parse_cnb_fx_averages(jsonlite::fromJSON(file, simplifyVector = FALSE), "cumulative")
  expect_identical(actual$date, as.Date(c("2025-01-01", "2025-02-01", "2025-12-01")))
  expect_identical(actual$period, c("JAN", "JAN_TO_FEB", "JAN_TO_DEC"))
})

test_that("parse_cnb_fx_averages handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-fx-averages.json"), simplifyVector = FALSE)
  actual = parse_cnb_fx_averages(list(averages = list()), "monthly")
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_cnb_fx_averages(json, "monthly"), class))
})

test_that("cnb_fx_forwards, cnb_omo, and cnb_skd input validation works", {
  expect_error(cnb_fx_forwards(date = ""))
  expect_error(cnb_fx_forwards(year = -1L))
  expect_error(cnb_fx_forwards(date = "2024-01-01", year = 2024L), "mutually exclusive")
  expect_error(cnb_omo(date = ""))
  expect_error(cnb_omo(year = -1L))
  expect_error(cnb_omo(date = "2024-01-01", year = 2024L), "mutually exclusive")
  expect_error(cnb_skd(date = ""))
  expect_error(cnb_skd(date = "2024-02-30"))
})

test_that("parse_cnb_fx_forwards works", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-fx-forwards.json"), simplifyVector = FALSE)
  actual = parse_cnb_fx_forwards(json)
  expect_names(
    names(actual),
    identical.to = c("date", "currency_pair", "maturity", "forward_points")
  )
  expect_set_equal(actual$date, as.Date("2026-12-10"))
  expect_identical(actual$currency_pair, rep(c("EUR_TO_CZK", "USD_TO_CZK"), each = 2L))
  expect_identical(actual$maturity, rep(c("THREE_MONTH", "SIX_MONTH"), 2L))
  expect_identical(actual$forward_points, c(55.21, 115.46, -36.51, -79.68))
})

test_that("parse_cnb_fx_forwards handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-fx-forwards.json"), simplifyVector = FALSE)
  actual = parse_cnb_fx_forwards(list(forwardPoints = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_cnb_fx_forwards(json), class))
})

test_that("cnb_fx_forwards with year drops the fixing that precedes the year", {
  url = NULL
  httr2::local_mocked_responses(function(req) {
    url <<- req$url
    point = function(date) {
      list(validFor = date, ccyPair = "EUR_TO_CZK", maturity = "THREE_MONTH", forwardPoints = 1)
    }
    httr2::response_json(
      body = list(forwardPoints = list(point("2023-12-29"), point("2024-01-02")))
    )
  })
  actual = cnb_fx_forwards(year = 2024L)
  expect_identical(actual$date, as.Date("2024-01-02"))
  expect_identical(
    url,
    paste0(
      "https://api.cnb.cz/cnbapi/forward/daily-range-currency-pair-maturity",
      "?currencyPair=ALL&maturity=ALL&dateFrom=2024-01-01&dateTo=2024-12-31"
    )
  )
})

test_that("parse_cnb_omo works", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-omo.json"), simplifyVector = FALSE)
  actual = parse_cnb_omo(json)
  expect_data_table(actual, nrows = 4L, ncols = 17L)
  expect_names(
    names(actual),
    must.include = c(
      "date",
      "operation_type",
      "liquidity_impact",
      "settlement_date",
      "maturity_date",
      "marginal_rate",
      "total_bid_volume",
      "total_number_of_bids",
      "total_alloted_volume",
      "allotment_percentage"
    )
  )
  expect_identical(
    actual$date,
    as.Date(c("2026-01-02", "2026-01-02", "2026-01-05", "2026-02-16"))
  )
  expect_date(actual$settlement_date, any.missing = FALSE)
  expect_date(actual$maturity_date, any.missing = FALSE)
  expect_identical(actual$operation_type[[2L]], "Repo")
  expect_identical(actual$marginal_rate, c(2.5, 3.5, 3.6, 4.5))
  expect_identical(actual$total_bid_volume, c(2.937, 503.5, 0, 1.7))
  expect_identical(actual$total_number_of_bids, c(4L, 31L, 0L, 1L))
  expect_identical(actual$allotment_percentage, c(100, 98, 100, 100))
})

test_that("parse_cnb_omo handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-omo.json"), simplifyVector = FALSE)
  actual = parse_cnb_omo(list(operations = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_cnb_omo(json), class))
})

test_that("parse_cnb_omo handles operations without rates and volumes", {
  op = list(
    tradeDate = "2026-01-02",
    operationType = "Repo",
    liquidityImpact = NULL,
    marginalRateInPercent = NULL
  )
  actual = parse_cnb_omo(list(operations = list(op)))
  expect_data_table(actual, nrows = 1L)
  expect_identical(lapply(actual, class), lapply(parse_cnb_omo(list()), class))
  expect_identical(actual$marginal_rate, NA_real_)

  op$marginalRateInPercent = 3L
  expect_identical(parse_cnb_omo(list(operations = list(op)))$marginal_rate, 3)
})

test_that("parse_cnb_skd works", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-skd.json"), simplifyVector = FALSE)
  actual = parse_cnb_skd(json)
  expect_names(
    names(actual),
    identical.to = c(
      "date",
      "isin",
      "issue_code",
      "issue_name",
      "nominal_value",
      "average_price_to_value",
      "nominal_value_of_settlement"
    )
  )
  expect_data_table(actual, nrows = 3L)
  expect_set_equal(actual$date, as.Date("2026-12-10"))
  expect_identical(actual$isin[[1L]], "CZ0001007678")
  expect_identical(actual$issue_name[[1L]], "SPP 52T 10/04")
  expect_identical(actual$nominal_value[[1L]], 1e6)
  expect_identical(actual$average_price_to_value[[1L]], 99.20846)
  expect_identical(actual$nominal_value_of_settlement, rep(NA_real_, 3L))
})

test_that("parse_cnb_skd handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "cnb-skd.json"), simplifyVector = FALSE)
  actual = parse_cnb_skd(list(skds = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_cnb_skd(json), class))
})

test_that("the new CNB functions request the resource for each argument", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response_json(body = list())
  })
  cnb_fx_averages()
  cnb_fx_averages(year = 2024L)
  cnb_fx_averages("cumulative", currency = "eur")
  cnb_fx_averages("quarterly", year = 2024L)
  cnb_fx_forwards()
  cnb_fx_forwards(date = "2024-01-02")
  cnb_omo()
  cnb_omo(year = 2024L)
  cnb_skd("2024-01-02")
  expect_identical(
    urls,
    file.path(
      "https://api.cnb.cz/cnbapi",
      c(
        "exrates/monthly-averages-year",
        "exrates/monthly-averages-year?year=2024",
        "exrates/monthly-cumulative-averages-currency?currency=EUR",
        "exrates/quarterly-averages-year?year=2024",
        "forward/daily",
        "forward/daily?date=2024-01-02",
        "omo/daily",
        "omo/daily-year?year=2024",
        "skd/daily?date=2024-01-02"
      )
    )
  )
})
