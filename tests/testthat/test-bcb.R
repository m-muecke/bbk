test_that("bcb_data input validation works", {
  expect_error(bcb_data("a"))
  expect_error(bcb_data(TRUE))
  expect_error(bcb_data(NULL))
  expect_error(bcb_data(NA))
  expect_error(bcb_data(-1))
  expect_error(bcb_data(c(1, 2)))
  # start_date
  expect_error(bcb_data(1, start_date = TRUE))
  expect_error(bcb_data(1, start_date = c("a", "b")))
  # end_date
  expect_error(bcb_data(1, end_date = TRUE))
  expect_error(bcb_data(1, end_date = c("a", "b")))
})

test_that("parse_bcb_data works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-data.json"), simplifyVector = FALSE)
  actual = parse_bcb_data(json, 1L)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$value)
  expect_names(names(actual), permutation.of = c("date", "key", "value"))
  expect_set_equal(actual$key, "1")
})

test_that("parse_bcb_data handles empty response", {
  actual = parse_bcb_data(list(), 1L)
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), permutation.of = c("date", "key", "value"))
})

test_that("bcb_fx_rates input validation works", {
  expect_error(bcb_fx_rates(1L, "2024-01-01"))
  expect_error(bcb_fx_rates(NA, "2024-01-01"))
  expect_error(bcb_fx_rates(character(), "2024-01-01"))
  expect_error(bcb_fx_rates("US", "2024-01-01"))
  expect_error(bcb_fx_rates("USD", NULL))
  expect_error(bcb_fx_rates("USD", "2024-01-01", end_date = TRUE))
})

test_that("bcb_fx_rates requires three-character currency codes", {
  expect_snapshot(error = TRUE, bcb_fx_rates("USDD", "2024-01-01"))
})

test_that("parse_bcb_fx_rates works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-fx-rates.json"), simplifyVector = FALSE)
  actual = parse_bcb_fx_rates(json, "USD")
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$bid)
  expect_numeric(actual$ask)
  expect_names(names(actual), permutation.of = c("date", "currency", "bid", "ask"))
  expect_set_equal(actual$currency, "USD")
})

test_that("parse_bcb_fx_rates handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-fx-rates.json"), simplifyVector = FALSE)
  actual = parse_bcb_fx_rates(list(value = list()), "USD")
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_bcb_fx_rates(json, "USD"), class))
})

test_that("parse_bcb_currencies works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-currencies.json"), simplifyVector = FALSE)
  actual = parse_bcb_currencies(json)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), permutation.of = c("code", "name", "type"))
  expect_choice("USD", actual$code)
})

test_that("bcb_expectations input validation works", {
  expect_error(bcb_expectations("yearly"))
  expect_error(bcb_expectations(1L))
  expect_error(bcb_expectations("annual", indicator = 1L))
  expect_error(bcb_expectations("annual", start_date = TRUE))
  expect_error(bcb_expectations("annual", end_date = TRUE))
})

test_that("parse_bcb_expectations works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-expectations.json"), simplifyVector = FALSE)
  actual = parse_bcb_expectations(json)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$mean)
  expect_integer(actual$respondents)
  expect_names(
    names(actual),
    permutation.of = c(
      "date",
      "indicator",
      "detail",
      "reference",
      "mean",
      "median",
      "sd",
      "min",
      "max",
      "respondents",
      "base"
    )
  )
  expect_set_equal(actual$indicator, "IPCA")
})

test_that("parse_bcb_expectations handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-expectations.json"), simplifyVector = FALSE)
  actual = parse_bcb_expectations(list(value = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_bcb_expectations(json), class))
})

test_that("bcb_top5 input validation works", {
  expect_error(bcb_top5("yearly"))
  expect_error(bcb_top5(1L))
  expect_error(bcb_top5("annual", indicator = 1L))
  expect_error(bcb_top5("annual", start_date = TRUE))
  expect_error(bcb_top5("annual", end_date = TRUE))
})

test_that("parse_bcb_top5 works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-top5.json"), simplifyVector = FALSE)
  actual = parse_bcb_top5(json)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$mean)
  expect_names(
    names(actual),
    permutation.of = c("date", "indicator", "type_calc", "reference", "mean", "median", "sd", "min", "max")
  )
  expect_set_equal(actual$indicator, "IPCA")
})

test_that("parse_bcb_top5 handles the Selic resource's lower-case schema", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-top5-selic.json"), simplifyVector = FALSE)
  actual = parse_bcb_top5(json)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$mean)
  expect_set_equal(actual$indicator, "Selic")
  expect_match(actual$reference, "^R[0-9]+/[0-9]{4}$")
})

test_that("parse_bcb_top5 handles a missing mean or median", {
  row = function(...) list(Indicador = "IPCA", Data = "2001-11-06", DataReferencia = "06/2002", ...)
  json = list(value = list(row(Media = NULL, Mediana = 3.1), row(Media = 3.2, Mediana = NULL)))
  actual = parse_bcb_top5(json)
  expect_identical(actual$mean, c(NA, 3.2))
  expect_identical(actual$median, c(3.1, NA))
})

test_that("parse_bcb_top5 handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-top5.json"), simplifyVector = FALSE)
  actual = parse_bcb_top5(list(value = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_bcb_top5(json), class))
})

test_that("bcb_inflation input validation works", {
  expect_error(bcb_inflation("36m"))
  expect_error(bcb_inflation(1L))
  expect_error(bcb_inflation("12m", indicator = 1L))
  expect_error(bcb_inflation("12m", start_date = TRUE))
  expect_error(bcb_inflation("12m", end_date = TRUE))
})

test_that("parse_bcb_inflation works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-inflation.json"), simplifyVector = FALSE)
  actual = parse_bcb_inflation(json)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_logical(actual$smoothed)
  expect_integer(actual$respondents)
  expect_names(
    names(actual),
    permutation.of = c("date", "indicator", "smoothed", "mean", "median", "sd", "min", "max", "respondents", "base")
  )
  expect_set_equal(actual$indicator, "IPCA")
})

test_that("parse_bcb_inflation handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-inflation.json"), simplifyVector = FALSE)
  actual = parse_bcb_inflation(list(value = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_bcb_inflation(json), class))
})

test_that("bcb_selic input validation works", {
  expect_error(bcb_selic(start_date = TRUE))
  expect_error(bcb_selic(end_date = TRUE))
})

test_that("parse_bcb_selic works", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-selic.json"), simplifyVector = FALSE)
  actual = parse_bcb_selic(json)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_character(actual$meeting)
  expect_integer(actual$respondents)
  expect_names(
    names(actual),
    permutation.of = c("date", "meeting", "mean", "median", "sd", "min", "max", "respondents", "base")
  )
})

test_that("parse_bcb_selic handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "bcb-selic.json"), simplifyVector = FALSE)
  actual = parse_bcb_selic(list(value = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_bcb_selic(json), class))
})

test_that("bcb survey functions filter by indicator and date range", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response_json(body = list(value = list()))
  })
  bcb_expectations(indicator = "IPCA", start_date = "2024-01-01", end_date = "2024-01-31")
  bcb_top5("selic", indicator = "Selic")
  bcb_inflation()
  bcb_selic(start_date = "2024-01-01")
  urls = map(urls, httr2::url_parse)
  expect_identical(
    map_chr(urls, \(x) basename(x$path)),
    c(
      "ExpectativasMercadoAnuais",
      "ExpectativasMercadoTop5Selic",
      "ExpectativasMercadoInflacao12Meses",
      "ExpectativasMercadoSelic"
    )
  )
  expect_identical(
    map(urls, \(x) x$query$`$filter`),
    list(
      "Indicador eq 'IPCA' and Data ge '2024-01-01' and Data le '2024-01-31'",
      "indicador eq 'Selic'",
      NULL,
      "Data ge '2024-01-01'"
    )
  )
  expect_all_equal(map_chr(urls, \(x) x$query$`$orderby`), "Data")
})

test_that("bcb_error_body drops HTML error pages", {
  resp = function(status, type, body) {
    httr2::response(status, headers = list("content-type" = type), body = charToRaw(body))
  }
  text = resp(404L, "text/plain; charset=utf-8", "A serie nao existe!")
  expect_identical(bcb_error_body(text), "A serie nao existe!")
  olinda = httr2::response(400L, body = charToRaw('/*{"codigo":400,"mensagem":"Not found"}*/'))
  expect_identical(bcb_error_body(olinda), '/*{"codigo":400,"mensagem":"Not found"}*/')
  html = resp(502L, "text/html", "<html><title>Banco Central do Brasil</title></html>")
  expect_null(bcb_error_body(html))
})

test_that("bcb_error_body reads the message from JSON error bodies", {
  range = httr2::response_json(
    406L,
    body = list(
      error = "O sistema aceita uma janela de consulta de, no maximo, 10 anos",
      message = "Para acessar uma serie de periodicidade diaria, informe a dataInicial",
      syntax = "https://api.bcb.gov.br/dados/serie/bcdata.sgs.1/dados?formato=json"
    )
  )
  expect_identical(
    bcb_error_body(range),
    c(
      "O sistema aceita uma janela de consulta de, no maximo, 10 anos",
      "Para acessar uma serie de periodicidade diaria, informe a dataInicial"
    )
  )
  order = httr2::response_json(400L, body = list(erro = "DataFinal deve ser maior ou igual a dataInicial."))
  expect_identical(bcb_error_body(order), "DataFinal deve ser maior ou igual a dataInicial.")
})

test_that("bcb_data shows the HTTP status when the API answers an error without a body", {
  httr2::local_mocked_responses(\(req) httr2::response(404L))
  expect_error(bcb_data(1L), class = "httr2_http_404")
})
