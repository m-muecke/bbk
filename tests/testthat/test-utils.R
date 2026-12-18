test_that("parse_timestamp parses ISO 8601 UTC timestamps", {
  x = parse_timestamp(c("2024-01-02T03:04:05Z", "2024-01-02T03:04:05.5Z", NA))
  expect_s3_class(x, "POSIXct")
  expect_identical(attr(x, "tzone"), "UTC")
  expect_equal(x, as.POSIXct(c("2024-01-02 03:04:05", "2024-01-02 03:04:05.5", NA), tz = "UTC"))
})

test_that("with_time_locale sets the locale for the code and restores it afterwards", {
  old = Sys.getlocale("LC_TIME")
  expect_identical(with_time_locale("C", Sys.getlocale("LC_TIME")), "C")
  expect_identical(Sys.getlocale("LC_TIME"), old)
})

test_that("with_time_locale restores the locale when the code fails", {
  old = Sys.getlocale("LC_TIME")
  try(with_time_locale("C", stop("boom")), silent = TRUE)
  expect_identical(Sys.getlocale("LC_TIME"), old)
})

test_that("keep_scalars drops NULL, nested, and longer fields", {
  x = list(a = 1L, b = NULL, c = list(1L), d = c("x", "y"), e = "z")
  expect_identical(keep_scalars(x), list(a = 1L, e = "z"))
  expect_identical(keep_scalars(list()), list())
})
