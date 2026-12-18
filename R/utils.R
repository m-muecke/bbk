col_order = c("date", "key", "value", "freq", "title", "description")

`%nin%` = function(x, y) {
  !match(x, y, nomatch = 0L)
}

`%||%` = function(lhs, rhs) {
  if (is.null(lhs)) rhs else lhs # nolint
}

`%&&%` = function(lhs, rhs) {
  if (is.null(lhs)) lhs else rhs
}

grepv = function(...) {
  grep(..., value = TRUE)
}

parse_date = function(date, freq) {
  if (length(freq) != 1L || is.na(freq)) {
    return(date)
  }
  uniq = unique(date)
  parsed = switch(
    freq,
    daily = as.Date(uniq),
    weekly = parse_week(uniq),
    monthly = parse_period(uniq, 1L),
    quarterly = parse_period(uniq, 3L),
    `semi-annual` = parse_period(uniq, 6L),
    annual = as.Date(sprintf("%s-01-01", uniq), format = "%Y-%m-%d"),
    uniq
  )
  parsed[match(date, uniq)]
}

parse_timestamp = function(x) {
  as.POSIXct(x, format = "%Y-%m-%dT%H:%M:%OSZ", tz = "UTC")
}

parse_period = function(date, months, start = 1L) {
  n = as.integer(sub("^\\d{4}\\D*", "", date))
  month = (n - 1L) * months + start
  as.Date(sprintf("%s-%02d-01", substr(date, 1L, 4L), month), format = "%Y-%m-%d")
}

parse_week = function(date) {
  if (all(grepl("^\\d{4}-\\d{2}-\\d{2}$", date))) as.Date(date) else parse_iso_week(date)
}

parse_iso_week = function(date) {
  jan4 = as.Date(sprintf("%s-01-04", substr(date, 1L, 4L)), format = "%Y-%m-%d")
  week1 = jan4 - (as.integer(format(jan4, "%u")) - 1L)
  week1 + (as.integer(sub("^\\d{4}\\D*", "", date)) - 1L) * 7L
}

extract_metadata = function(string, pattern) {
  x = grepv(pattern, string)
  if (length(x) == 0L) {
    return(NA_character_)
  }
  fields = scan(
    text = x[[1L]],
    what = "",
    sep = ",",
    quote = "\"",
    quiet = TRUE,
    na.strings = character()
  )
  if (length(fields) < 2L) NA_character_ else fields[[2L]]
}

to_snake_case = function(x) {
  tolower(gsub("((?<=[a-z0-9])[A-Z]|(?!^)[A-Z](?=[a-z]))", "_\\1", x, perl = TRUE))
}

get_api_key = function(env_var) {
  key = Sys.getenv(env_var)
  if (nzchar(key)) {
    return(key)
  }
  if (is_testing()) {
    testthat::skip(sprintf("%s env var is not configured", env_var))
  }
  stop(
    sprintf(
      "No API key found, please supply with `api_key` argument or with %s env var.",
      env_var
    ),
    call. = FALSE
  )
}

with_time_locale = function(new, code) {
  old = Sys.getlocale("LC_TIME")
  on.exit(Sys.setlocale("LC_TIME", old), add = TRUE)
  Sys.setlocale("LC_TIME", new)
  code
}

is_testing = function() {
  identical(Sys.getenv("TESTTHAT"), "true")
}

keep_scalars = function(x) {
  x[lengths(x) == 1L & !map_lgl(x, is.list)]
}

fill_schema = function(dt, empty) {
  rbindlist(list(empty, dt), use.names = TRUE, fill = TRUE)
}
