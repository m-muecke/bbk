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
