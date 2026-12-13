test_that("map_dtr binds rows by name", {
  actual = map_dtr(list(a = 1L, b = 2L), \(x) data.table(x = x, y = x * 2L))
  expect_identical(actual, data.table(x = 1:2, y = c(2L, 4L)))
  actual = map_dtr(1:2, \(x) {
    if (x == 1L) data.table(x = x, y = "a") else data.table(y = "b", x = x)
  })
  expect_identical(actual, data.table(x = 1:2, y = c("a", "b")))
})

test_that("map_dtr fills missing columns and skips NULL", {
  x = list(list(a = 1), NULL, list(a = 2, b = "x"))
  actual = map_dtr(x, \(x) if (!is.null(x)) as.data.table(x), .fill = TRUE)
  expect_identical(actual, data.table(a = c(1, 2), b = c(NA, "x")))
  expect_data_table(map_dtr(list(), identity), nrows = 0L, ncols = 0L)
})

test_that("pluck_* extract a field and fill missing or NULL fields with NA", {
  x = list(list(a = "x", b = 1.5, c = 1L), list(a = NULL, c = NULL), list(ab = "y"))
  expect_identical(pluck_chr(x, "a"), c("x", NA, NA))
  expect_identical(pluck_dbl(x, "b"), c(1.5, NA, NA))
  expect_identical(pluck_int(x, "c"), c(1L, NA, NA))
  expect_identical(pluck_chr(list(), "a"), character())
})
