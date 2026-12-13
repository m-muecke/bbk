test_that("nyfed_rates input validation works", {
  expect_error(nyfed_rates(1L))
  expect_error(nyfed_rates("sofr"))
  expect_error(nyfed_rates("LIBOR"))
  expect_error(nyfed_rates(c("SOFR", "EFFR")))
  expect_error(nyfed_rates(start_date = TRUE))
  expect_error(nyfed_rates(end_date = "2024-02-30"))
})

test_that("parse_nyfed_rates works", {
  json = jsonlite::fromJSON(test_path("fixtures", "nyfed-rates.json"), simplifyVector = FALSE)
  actual = parse_nyfed_rates(json)
  expect_data_table(actual, nrows = 10L)
  expect_names(
    names(actual)[1:8],
    identical.to = c(
      "date",
      "key",
      "value",
      "percentile1",
      "percentile25",
      "percentile75",
      "percentile99",
      "volume"
    )
  )
  expect_names(
    names(actual)[ncol(actual) - 1:0],
    identical.to = c("revision_indicator", "footnote_id")
  )
  expect_date(actual$date, any.missing = FALSE)
  expect_identical(actual$date, sort(actual$date))
  expect_all_true(map_lgl(
    actual[, !c("date", "key", "revision_indicator", "footnote_id")],
    is.double
  ))

  effr = actual[key == "EFFR" & date == as.Date("2026-12-10")]
  expect_identical(effr$value, 4.14)
  expect_identical(effr$percentile99, 4.2)
  expect_identical(effr$volume, 103)
  expect_identical(c(effr$target_rate_from, effr$target_rate_to), c(4, 4.25))

  sofrai = actual[key == "SOFRAI"]
  expect_identical(sofrai$value, NA_real_)
  expect_identical(sofrai$average30day, 3.93703)
  expect_identical(sofrai$index, 1.27062619)
})

test_that("parse_nyfed_rates reads the \"NA\" strings of the API as missing", {
  json = list(
    refRates = list(
      list(
        effectiveDate = "2019-05-31",
        type = "BGCR",
        percentRate = 2.48,
        percentPercentile1 = "NA"
      ),
      list(
        effectiveDate = "2019-06-03",
        type = "BGCR",
        percentRate = 2.4,
        percentPercentile1 = 2.35
      )
    )
  )
  expect_no_warning(actual <- parse_nyfed_rates(json))
  expect_identical(actual$percentile1, c(NA, 2.35))
})

test_that("parse_nyfed_rates keeps fields outside its columns as they are", {
  rec = list(effectiveDate = "2024-01-02", type = "SOFR", percentRate = "5.4", newLabel = "abc")
  expect_no_warning(actual <- parse_nyfed_rates(list(refRates = list(rec)), "SOFR"))
  expect_identical(actual$value, 5.4)
  expect_identical(actual$new_label, "abc")
  expect_names(names(actual)[ncol(actual)], identical.to = "new_label")

  rec = list(effectiveDate = "2024-01-02", type = "SOFR")
  expect_data_table(parse_nyfed_rates(list(refRates = list(rec)), "SOFR"), nrows = 1L, ncols = 10L)
})

test_that("parse_nyfed_rates handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "nyfed-rates.json"), simplifyVector = FALSE)
  actual = parse_nyfed_rates(list(refRates = list()))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_nyfed_rates(json), class))
})

test_that("parse_nyfed_rates returns the columns of the rate", {
  rec = list(effectiveDate = "2024-01-02", type = "EFFR", percentRate = 5.33)
  actual = parse_nyfed_rates(list(refRates = list(rec)), "EFFR")
  expect_data_table(actual, nrows = 1L)
  expect_identical(lapply(actual, class), lapply(nyfed_rates_empty("EFFR"), class))
  expect_identical(actual$target_rate_from, NA_real_)

  expect_names(
    names(nyfed_rates_empty("SOFR")),
    identical.to = c(
      "date",
      "key",
      "value",
      "percentile1",
      "percentile25",
      "percentile75",
      "percentile99",
      "volume",
      "revision_indicator",
      "footnote_id"
    )
  )
  expect_names(
    names(nyfed_rates_empty("SOFRAI")),
    identical.to = c(
      "date",
      "key",
      "average30day",
      "average90day",
      "average180day",
      "index",
      "revision_indicator"
    )
  )
  expect_names(
    names(nyfed_rates_empty("EFFR")),
    must.include = c("value", "target_rate_from", "std_deviation"),
    disjunct.from = "index"
  )
})

test_that("nyfed_rates builds the request for each rate", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response_json(body = list(refRates = list()))
  })
  nyfed_rates()
  nyfed_rates("SOFR", "2024-01-01")
  nyfed_rates("EFFR", "2024-01-01", "2024-01-31")
  nyfed_rates("SOFRAI", end_date = "2024-01-31")
  base = "https://markets.newyorkfed.org/api/rates"
  expect_identical(
    urls,
    file.path(
      base,
      c(
        "all/search.json?startDate=1900-01-01",
        "secured/sofr/search.json?startDate=2024-01-01",
        "unsecured/effr/search.json?startDate=2024-01-01&endDate=2024-01-31",
        "secured/sofrai/search.json?startDate=1900-01-01&endDate=2024-01-31"
      )
    )
  )
})

test_that("nyfed_repo input validation works", {
  expect_error(nyfed_repo(start_date = TRUE))
  expect_error(nyfed_repo(end_date = "2024-02-30"))
})

test_that("parse_nyfed_repo works", {
  json = jsonlite::fromJSON(test_path("fixtures", "nyfed-repo.json"), simplifyVector = FALSE)
  actual = parse_nyfed_repo(json)
  expect_data_table(actual, nrows = 7L)
  expect_names(
    names(actual),
    must.include = c(
      "date",
      "operation_id",
      "operation_type",
      "settlement_date",
      "maturity_date",
      "term_days",
      "last_updated",
      "total_amt_submitted",
      "total_amt_accepted",
      "security_type",
      "amt_submitted",
      "amt_accepted",
      "offering_rate",
      "award_rate"
    ),
    disjunct.from = c("details", "propositions")
  )
  expect_identical(
    actual$date,
    as.Date(rep(c("2000-07-07", "2026-10-30", "2026-12-11"), c(3L, 1L, 3L)))
  )
  expect_date(actual$maturity_date, any.missing = FALSE)
  expect_double(actual$total_amt_accepted, any.missing = FALSE)
  expect_double(actual$amt_accepted, any.missing = FALSE)

  reverse = actual[operation_type == "Reverse Repo"]
  expect_identical(reverse$operation_id, "RP 103026 26")
  expect_identical(reverse$security_type, "Treasury")
  expect_identical(reverse$amt_accepted, 4375000000)
  expect_identical(reverse$award_rate, 3.75)
  expect_identical(reverse$participating_cpty, 3L)
  expect_identical(
    reverse$last_updated,
    as.POSIXct("2026-10-30 13:15:35", tz = "America/New_York")
  )

  repo = actual[operation_id == "RP 121126 1"]
  expect_identical(repo$security_type, c("Treasury", "Agency", "Mortgage-Backed"))
  expect_identical(repo$offering_rate, rep(4.25, 3L))
  expect_identical(repo$total_amt_accepted, rep(0, 3L))
})

test_that("parse_nyfed_repo handles empty response", {
  json = jsonlite::fromJSON(test_path("fixtures", "nyfed-repo.json"), simplifyVector = FALSE)
  actual = parse_nyfed_repo(list(repo = list(operations = list())))
  expect_data_table(actual, nrows = 0L)
  expect_identical(lapply(actual, class), lapply(parse_nyfed_repo(json), class))
})

test_that("nyfed_repo requests the date range", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    httr2::response_json(body = list(repo = list(operations = list())))
  })
  nyfed_repo()
  nyfed_repo("2024-01-01", "2024-01-31")
  base = "https://markets.newyorkfed.org/api/rp/results/search.json"
  expect_identical(
    urls,
    paste0(base, c("?startDate=1900-01-01", "?startDate=2024-01-01&endDate=2024-01-31"))
  )
})

test_that("nyfed_soma input validation works", {
  expect_error(nyfed_soma(1L))
  expect_error(nyfed_soma("mbs"))
  expect_error(nyfed_soma(c("treasury", "agency")))
  expect_error(nyfed_soma("treasury", date = TRUE))
  expect_error(nyfed_soma("summary", date = "2024-01-03"), "only supported")
})

test_that("parse_nyfed_soma works for the summary", {
  json = jsonlite::fromJSON(
    test_path("fixtures", "nyfed-soma-summary.json"),
    simplifyVector = FALSE
  )
  actual = parse_nyfed_soma(json$soma$summary, "summary")
  expect_names(
    names(actual),
    identical.to = c(
      "date",
      "mbs",
      "cmbs",
      "tips",
      "frn",
      "tips_inflation_compensation",
      "notesbonds",
      "bills",
      "agencies",
      "total"
    )
  )
  expect_identical(actual$date, as.Date(c("2003-07-09", "2026-12-09")))
  expect_identical(actual$bills, c(239304992000, 594705926700))
  expect_identical(actual$frn, c(NA, 22873047100))
  expect_identical(actual$total[[1L]], 650982322000)
})

test_that("parse_nyfed_soma works for Treasury holdings", {
  json = jsonlite::fromJSON(
    test_path("fixtures", "nyfed-soma-treasury.json"),
    simplifyVector = FALSE
  )
  actual = parse_nyfed_soma(json$soma$holdings, "treasury")
  expect_data_table(actual, nrows = 2L)
  expect_set_equal(actual$date, as.Date("2026-12-09"))
  expect_identical(actual$cusip, c("912797VG9", "912810US5"))
  expect_identical(actual$maturity_date, as.Date(c("2026-12-10", "2056-02-15")))
  expect_identical(actual$coupon, c(NA, 2.375))
  expect_identical(actual$par_value, c(20471557900, 1028445800))
  expect_identical(actual$security_type, c("Bills", "TIPS"))
})

test_that("parse_nyfed_soma works for agency holdings", {
  json = jsonlite::fromJSON(test_path("fixtures", "nyfed-soma-agency.json"), simplifyVector = FALSE)
  actual = parse_nyfed_soma(json$soma$holdings, "agency")
  expect_data_table(actual, nrows = 4L)
  expect_identical(actual$security_type, c("Agency Debts", "MBS", "MBS", "CMBS"))
  expect_identical(actual$maturity_date, as.Date(c("2029-05-15", NA, NA, NA)))
  expect_identical(actual$par_value, c(486000000, NA, NA, NA))
  expect_identical(actual$current_face_value, c(NA, 61287520724.40, 12803840534.26, 0.19))
  expect_identical(actual$is_aggregated, c(FALSE, TRUE, FALSE, FALSE))
  expect_character(actual$term)
})

test_that("parse_nyfed_soma keeps fields outside its columns as they are", {
  rec = list(asOfDate = "2024-01-03", cusip = "912797VG9", parValue = "5", newLabel = "abc")
  expect_no_warning(actual <- parse_nyfed_soma(list(rec), "treasury"))
  expect_identical(actual$par_value, 5)
  expect_identical(actual$new_label, "abc")
})

test_that("parse_nyfed_soma handles empty response", {
  fixtures = c(summary = "summary", treasury = "holdings", agency = "holdings")
  for (type in names(fixtures)) {
    file = sprintf("nyfed-soma-%s.json", type)
    json = jsonlite::fromJSON(test_path("fixtures", file), simplifyVector = FALSE)
    actual = parse_nyfed_soma(list(), type)
    expect_data_table(actual, nrows = 0L)
    expect_identical(
      lapply(actual, class),
      lapply(parse_nyfed_soma(json$soma[[fixtures[[type]]]], type), class)
    )
  }
})

test_that("parse_nyfed_soma returns the agency columns for agency debt alone", {
  rec = list(asOfDate = "2003-07-09", cusip = "31359MEY5", parValue = "10000000")
  actual = parse_nyfed_soma(list(rec), "agency")
  expect_identical(lapply(actual, class), lapply(nyfed_soma_empty("agency"), class))
  expect_identical(actual$is_aggregated, NA)
})

test_that("nyfed_soma requests the resource for each type", {
  urls = character()
  httr2::local_mocked_responses(function(req) {
    urls <<- c(urls, req$url)
    body = if (grepl("asofdates", req$url, fixed = TRUE)) {
      list(soma = list(asOfDates = list("2024-01-10")))
    } else {
      list(soma = list(summary = list(), holdings = list()))
    }
    httr2::response_json(body = body)
  })
  nyfed_soma()
  nyfed_soma("treasury")
  nyfed_soma("agency", "2024-01-03")
  base = "https://markets.newyorkfed.org/api/soma"
  expect_identical(
    urls,
    file.path(
      base,
      c(
        "summary.json",
        "asofdates/latest.json",
        "tsy/get/asof/2024-01-10.json",
        "agency/get/asof/2024-01-03.json"
      )
    )
  )
})
