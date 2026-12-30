test_that("boj_data input validation works", {
  expect_error(boj_data(1L, "FXERD01"))
  expect_error(boj_data(TRUE, "FXERD01"))
  expect_error(boj_data(NULL, "FXERD01"))
  expect_error(boj_data(NA, "FXERD01"))
  # code
  expect_error(boj_data("FM08", 1L))
  expect_error(boj_data("FM08", TRUE))
  expect_error(boj_data("FM08", NULL))
  expect_error(boj_data("FM08", NA_character_), "Contains missing values")
  expect_error(boj_data("FM08", character()), "Must have length >= 1")
  # start_date
  expect_error(boj_data("FM08", "FXERD01", start_date = TRUE))
  expect_error(boj_data("FM08", "FXERD01", start_date = c("a", "b")))
  # end_date
  expect_error(boj_data("FM08", "FXERD01", end_date = TRUE))
  expect_error(boj_data("FM08", "FXERD01", end_date = c("a", "b")))
  # lang
  expect_error(boj_data("FM08", "FXERD01", lang = "fr"))
})

test_that("parse_boj_data works", {
  json = jsonlite::read_json(test_path("fixtures", "boj-data.json"))
  actual = parse_boj_data(json$RESULTSET)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$value)
  expect_names(names(actual), must.include = c("date", "key", "value", "freq"))
  expect_choice("FXERD01", actual$key)
  expect_set_equal(actual$freq, "daily")
})

test_that("parse_boj_data handles empty response", {
  actual = parse_boj_data(list())
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), must.include = c("date", "key", "value"))
})

test_that("boj_data follows NEXTPOSITION across pages", {
  json_resp = function(body) {
    httr2::response_json(body = body)
  }
  series = function(code) {
    list(
      SERIES_CODE = code,
      NAME_OF_TIME_SERIES = code,
      UNIT = "x",
      FREQUENCY = "DAILY",
      VALUES = list(SURVEY_DATES = list("20240101"), VALUES = list(1))
    )
  }
  httr2::local_mocked_responses(list(
    json_resp(list(NEXTPOSITION = 2L, RESULTSET = list(series("A")))),
    json_resp(list(NEXTPOSITION = NULL, RESULTSET = list(series("B"), series("C"))))
  ))

  x = boj_data("FM08", c("A", "B", "C"))
  expect_set_equal(x$key, c("A", "B", "C"))
  expect_shape(x, nrow = 3L)
})

test_that("boj_metadata input validation works", {
  expect_error(boj_metadata(1L))
  expect_error(boj_metadata(TRUE))
  expect_error(boj_metadata(NULL))
  expect_error(boj_metadata(NA))
  expect_error(boj_metadata("FM08", lang = "fr"))
})

test_that("parse_boj_metadata works", {
  json = jsonlite::read_json(test_path("fixtures", "boj-metadata.json"))
  actual = parse_boj_metadata(json$RESULTSET)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), must.include = c("code", "name", "unit", "frequency", "category"))
  expect_choice("FXERD01", actual$code)
  expect_all_true(nzchar(actual$code))
})

test_that("parse_boj_metadata handles empty response", {
  actual = parse_boj_metadata(list())
  expect_data_table(actual, nrows = 0L)
})

test_that("parse_boj_metadata drops the table headings", {
  headings = list(list(SERIES_CODE = "", NAME_OF_TIME_SERIES = "Heading"), list(NAME_OF_TIME_SERIES = "Heading"))
  expect_identical(parse_boj_metadata(headings), parse_boj_metadata(list()))
})

test_that("parse_boj_metadata falls back to the Japanese fields", {
  series = list(SERIES_CODE = "A", NAME_OF_TIME_SERIES_J = "name", UNIT_J = "unit", CATEGORY_J = "category")
  actual = parse_boj_metadata(list(series))
  expected = data.table(
    code = "A",
    name = "name",
    unit = "unit",
    frequency = NA_character_,
    category = "category"
  )
  expect_identical(actual, expected)
})

test_that("parse_boj_data handles weekly series", {
  series = list(
    SERIES_CODE = "A",
    FREQUENCY = "WEEKLY(MONDAY)",
    VALUES = list(SURVEY_DATES = list(20250106L, 20250113L), VALUES = list(1, 2))
  )
  actual = parse_boj_data(list(series))
  expect_equal(actual$date, as.Date(c("2025-01-06", "2025-01-13")))
  expect_identical(actual$freq, c("weekly", "weekly"))
})

test_that("parse_boj_date handles different frequencies", {
  expect_identical(parse_boj_date(20250115, "daily"), as.Date("2025-01-15"))
  expect_identical(parse_boj_date(20250113, "weekly"), as.Date("2025-01-13"))
  expect_identical(parse_boj_date(202501, "monthly"), as.Date("2025-01-01"))
  expect_identical(parse_boj_date(202501, "quarterly"), as.Date("2025-01-01"))
  expect_identical(parse_boj_date(202503, "quarterly"), as.Date("2025-07-01"))
  expect_identical(parse_boj_date(202501, "semiannual"), as.Date("2025-01-01"))
  expect_identical(parse_boj_date(202502, "semiannual"), as.Date("2025-07-01"))
  expect_identical(parse_boj_date(202501, "semiannual(sep)"), as.Date("2025-04-01"))
  expect_identical(parse_boj_date(202502, "semiannual(sep)"), as.Date("2025-10-01"))
  expect_identical(parse_boj_date(2025, "annual"), as.Date("2025-01-01"))
  expect_identical(parse_boj_date(2025, "annual(mar)"), as.Date("2025-04-01"))
  expect_identical(parse_boj_date(character(), "quarterly"), as.Date(character()))
})

test_that("boj_freq maps correctly", {
  expect_identical(boj_freq("daily"), "daily")
  expect_identical(boj_freq("monthly"), "monthly")
  expect_identical(boj_freq("quarterly"), "quarterly")
  expect_identical(boj_freq("annual"), "annual")
  expect_identical(boj_freq("annual(mar)"), "annual")
  expect_identical(boj_freq("semiannual"), "semi-annual")
  expect_identical(boj_freq("weekly"), "weekly")
})

test_that("assert_boj_date works", {
  expect_no_error(assert_boj_date(NULL))
  expect_no_error(assert_boj_date("202501"))
  expect_no_error(assert_boj_date("2025"))
  expect_no_error(assert_boj_date(2025L))
  expect_error(assert_boj_date(TRUE))
  expect_error(assert_boj_date("abc"))
  expect_error(assert_boj_date(c("a", "b")))
})

test_that("boj_error_body only parses JSON error bodies", {
  json = httr2::response_json(400L, body = list(STATUS = 400L, MESSAGE = "Invalid database name"))
  expect_identical(boj_error_body(json), "Invalid database name")
  html = httr2::response(
    503L,
    headers = list("content-type" = "text/html"),
    body = charToRaw("<html><body>Maintenance</body></html>")
  )
  expect_null(boj_error_body(html))
  expect_null(boj_error_body(httr2::response(500L, body = raw())))
})
