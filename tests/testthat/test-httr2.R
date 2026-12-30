test_that("show_progress respects the bbk.progress option", {
  withr::local_options(bbk.progress = NULL)
  expect_identical(show_progress(), TRUE)
  withr::local_options(bbk.progress = FALSE)
  expect_identical(show_progress(), FALSE)
  withr::local_options(bbk.progress = NA)
  expect_identical(show_progress(), FALSE)
})

test_that("resp_is_json detects JSON responses", {
  expect_identical(resp_is_json(httr2::response_json(400L)), TRUE)
  problem = httr2::response(400L, headers = list("content-type" = "application/problem+json"))
  expect_identical(resp_is_json(problem), TRUE)
  html = httr2::response(502L, headers = list("content-type" = "text/html"))
  expect_identical(resp_is_json(html), FALSE)
  expect_identical(resp_is_json(httr2::response(500L)), FALSE)
})

test_that("resp_is_xml detects XML responses", {
  xml = httr2::response(400L, headers = list("content-type" = "application/vnd.sdmx+xml"))
  expect_identical(resp_is_xml(xml), TRUE)
  expect_identical(resp_is_xml(httr2::response_json(400L)), FALSE)
})
