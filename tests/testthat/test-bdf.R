test_that("bdf_dimension input validation works", {
  expect_error(bdf_dimension(NULL))
  expect_error(bdf_dimension(123L))
  expect_error(bdf_dimension(c("a", "b")))
  expect_error(bdf_dimension("a", lang = ""))
  expect_error(bdf_dimension("a", api_key = ""))
})

test_that("parse_bdf_dimension() works", {
  dt = readRDS(test_path("fixtures", "bdf-dimension.rds"))
  actual = parse_bdf_dimension(dt)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), identical.to = c("id", "position", "codelist"))
  expect_character(actual$id, any.missing = FALSE)
  expect_integer(actual$position, any.missing = FALSE)
  expect_character(actual$codelist)
  expect_equal(actual$position, seq_len(nrow(actual)))
})

test_that("parse_bdf_dimension() handles empty input", {
  empty = data.table(dimensions_and_codelists = character())
  actual = parse_bdf_dimension(empty)
  expect_data_table(actual, nrows = 0L)
  expect_names(names(actual), identical.to = c("id", "position", "codelist"))
})

test_that("parse_bdf_data() splits paths and parses the embedded JSON", {
  dt = data.table(
    series_key = "A",
    path_fr = "a,b",
    observations_attributes_and_values = '{""OBS_STATUS"":""A""}'
  )
  actual = parse_bdf_data(dt)
  expect_identical(actual$path_fr, list(c("a", "b")))
  expect_identical(actual$observations_attributes_and_values, list(list(OBS_STATUS = "A")))
})

test_that("parse_bdf_data() leaves a table without paths or JSON alone", {
  dt = data.table(series_key = "A", value = 1)
  expect_identical(parse_bdf_data(copy(dt)), dt)
})

test_that("parse_bdf_dataset() splits paths and parses the codelists", {
  dt = data.table(
    dataset_id = "D1",
    paths_fr = "a,b",
    dimensions_and_codelists = '{""FREQ"":""CL_FREQ""}'
  )
  actual = parse_bdf_dataset(dt)
  expect_identical(actual$paths_fr, list(c("a", "b")))
  expect_identical(actual$dimensions_and_codelists, list(list(FREQ = "CL_FREQ")))
})
