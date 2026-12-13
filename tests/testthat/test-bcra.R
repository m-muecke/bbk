test_that("bcra_data input validation works", {
  expect_error(bcra_data("a"))
  expect_error(bcra_data(NULL))
  expect_error(bcra_data(NA_integer_))
  expect_error(bcra_data(0L))
  expect_error(bcra_data(1.5))
  expect_error(bcra_data(integer()))
  expect_error(bcra_data(1L, start_date = TRUE))
  expect_error(bcra_data(1L, end_date = "2024-02-30"))
})

test_that("parse_bcra_data works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-data.json"), simplifyVector = FALSE)
  actual = parse_bcra_data(json$results[[1L]]$detalle, 1L)
  expect_names(names(actual), identical.to = c("date", "key", "value"))
  expect_identical(
    actual$date,
    as.Date(c("2026-12-01", "2026-12-02", "2026-12-03", "2026-12-04", "2026-12-09"))
  )
  expect_set_equal(actual$key, 1L)
  expect_identical(actual$value, c(49371, 48805, 49167, 49259, 49321))
})

test_that("parse_bcra_data handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-data.json"), simplifyVector = FALSE)
  actual = parse_bcra_data(list(), 1L)
  expect_data_table(actual, nrows = 0L)
  expect_identical(
    lapply(actual, class),
    lapply(parse_bcra_data(json$results[[1L]]$detalle, 1L), class)
  )
})

test_that("bcra_data requests each key and follows the pages", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    offset = as.integer(httr2::url_parse(req$url)$query$offset %||% 0L)
    obs = list(
      list(fecha = "2024-01-03", valor = 3),
      list(fecha = "2024-01-02", valor = 2),
      list(fecha = "2024-01-01", valor = 1)
    )
    page = if (offset == 0L) obs[1:2] else obs[3L]
    httr2::response_json(
      body = list(
        status = 200L,
        metadata = list(resultset = list(count = 3L, offset = offset, limit = 2L)),
        results = list(list(idVariable = 1L, detalle = page))
      )
    )
  })
  withr::local_options(bbk.progress = FALSE)
  actual = bcra_data(c(1, 4), "2024-01-01", "2024-01-31")
  expect_data_table(actual, nrows = 6L)
  expect_identical(actual$key, rep(c(1L, 4L), each = 3L))
  expect_identical(actual$value, rep(c(1, 2, 3), 2L))
  base = "https://api.bcra.gob.ar/estadisticas/v4.0/monetarias"
  query = "?desde=2024-01-01&hasta=2024-01-31&limit=3000"
  expect_identical(
    urls,
    c(
      paste0(base, "/1", query),
      paste0(base, "/1", query, "&offset=3000"),
      paste0(base, "/4", query),
      paste0(base, "/4", query, "&offset=3000")
    )
  )
})

test_that("bcra_page_count counts the pages of a result", {
  pages = function(count) {
    resultset = list(count = count, offset = 0L, limit = 1000L)
    bcra_page_count(httr2::response_json(body = list(metadata = list(resultset = resultset))))
  }
  expect_identical(pages(0L), 1)
  expect_identical(pages(1000L), 1)
  expect_identical(pages(1001L), 2)
  expect_identical(bcra_page_count(httr2::response_json(body = list(results = list()))), 1L)
})

test_that("bcra_error_body reads the messages of the API", {
  resp = httr2::response_json(
    400L,
    body = list(
      status = 400L,
      errorMessages = list("Fecha desde no debe ser mayor a la fecha hasta.")
    )
  )
  expect_identical(bcra_error_body(resp), "Fecha desde no debe ser mayor a la fecha hasta.")
  expect_null(bcra_error_body(httr2::response(502L, headers = "Content-Type: text/html")))
})

test_that("parse_bcra_series works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-series.json"), simplifyVector = FALSE)
  actual = parse_bcra_series(json$results)
  expect_names(
    names(actual),
    identical.to = c(
      "key",
      "title",
      "category",
      "type",
      "freq",
      "unit",
      "currency",
      "first_date",
      "last_date",
      "last_value"
    )
  )
  expect_identical(actual$key, c(1L, 4L, 1761L))
  expect_identical(actual$title[[1L]], "Reservas internacionales")
  expect_identical(actual$freq, c("daily", "daily", "monthly"))
  expect_identical(actual$first_date, as.Date(c("1996-01-03", "2010-06-01", "2018-01-31")))
  expect_identical(actual$last_date, as.Date(c("2026-12-09", "2026-12-11", NA)))
  expect_identical(actual$last_value, c(49321, 1654.49, NA))
})

test_that("parse_bcra_series handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-series.json"), simplifyVector = FALSE)
  actual = parse_bcra_series(list())
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_bcra_series(json$results), class))
})

test_that("bcra_fx_rates input validation works", {
  expect_error(bcra_fx_rates(1L))
  expect_error(bcra_fx_rates("US"))
  expect_error(bcra_fx_rates(c("USD", "EUR")))
  expect_error(bcra_fx_rates("USD", start_date = TRUE))
  expect_error(bcra_fx_rates("USD", end_date = "2024-02-30"))
  expect_error(bcra_fx_rates(end_date = "2024-01-31"), "requires `currency`")
})

test_that("parse_bcra_fx_rates works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-fx-rates.json"), simplifyVector = FALSE)
  actual = parse_bcra_fx_rates(json$results)
  expect_names(names(actual), identical.to = c("date", "currency", "name", "rate", "usd_rate"))
  expect_identical(actual$date, as.Date(c("2026-12-09", "2026-12-10")))
  expect_set_equal(actual$currency, "USD")
  expect_identical(actual$rate, c(1625, 1628))
})

test_that("parse_bcra_fx_rates works for all currencies of a day", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-fx-rates-all.json"), simplifyVector = FALSE)
  actual = parse_bcra_fx_rates(list(json$results))
  expect_data_table(actual, nrows = 3L)
  expect_set_equal(actual$date, as.Date("2026-12-10"))
  expect_identical(actual$currency, c("ARS", "AUD", "AWG"))
  expect_identical(actual$name[[2L]], "DOLAR AUSTRALIA")
  expect_identical(actual$usd_rate[[2L]], 0.6516)
})

test_that("parse_bcra_fx_rates drops repeated quotations", {
  quote = list(
    codigoMoneda = "USD",
    descripcion = "DOLAR E.E.U.U.",
    tipoPase = 0,
    tipoCotizacion = 1
  )
  json = list(
    list(fecha = "2001-01-11", detalle = list(quote)),
    list(fecha = "2001-01-11", detalle = list(quote))
  )
  expect_data_table(parse_bcra_fx_rates(json), nrows = 1L)
})

test_that("parse_bcra_fx_rates handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-fx-rates.json"), simplifyVector = FALSE)
  empty = list(list(fecha = NULL, detalle = list()))
  for (x in list(list(), empty)) {
    actual = parse_bcra_fx_rates(x)
    expect_data_table(actual, nrows = 0L)
    expect_identical(lapply(actual, class), lapply(parse_bcra_fx_rates(json$results), class))
  }
})

test_that("bcra_fx_rates builds the request", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response_json(body = list(status = 200L, results = list()))
  })
  withr::local_options(bbk.progress = FALSE)
  bcra_fx_rates()
  bcra_fx_rates(start_date = "2024-01-02")
  bcra_fx_rates("usd")
  bcra_fx_rates("USD", "2024-01-01", "2024-01-31")
  bcra_fx_rates("USD", end_date = "2024-01-31")
  bcra_fx_rates("USD", "2024-01-01")
  base = "https://api.bcra.gob.ar/estadisticascambiarias/v1.0/Cotizaciones"
  expect_identical(
    urls,
    c(
      base,
      paste0(base, "?fecha=2024-01-02"),
      paste0(base, "/USD?limit=1000"),
      paste0(base, "/USD?fechadesde=2024-01-01&fechahasta=2024-01-31&limit=1000"),
      paste0(base, "/USD?fechadesde=1992-01-02&fechahasta=2024-01-31&limit=1000"),
      sprintf("%s/USD?fechadesde=2024-01-01&fechahasta=%s&limit=1000", base, Sys.Date())
    )
  )
})

test_that("parse_bcra_currencies works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcra-currencies.json"), simplifyVector = FALSE)
  actual = parse_bcra_currencies(json$results)
  expect_names(names(actual), identical.to = c("code", "name"))
  expect_identical(actual$code, c("ARS", "ATS", "AUD"))
  expect_identical(actual$name[[1L]], "PESO")
})
