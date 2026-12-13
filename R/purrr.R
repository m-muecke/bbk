map = function(.x, .f, ...) {
  if (is.function(.f)) {
    lapply(.x, .f, ...)
  } else {
    lapply(.x, `[[`, .f, ...)
  }
}

map_mold = function(.x, .f, .value, ...) {
  out = if (is.function(.f)) {
    vapply(.x, .f, FUN.VALUE = .value, USE.NAMES = FALSE, ...)
  } else {
    vapply(.x, `[[`, .f, FUN.VALUE = .value, USE.NAMES = FALSE, ...)
  }
  stats::setNames(out, names(.x))
}

map_lgl = function(.x, .f, ...) {
  map_mold(.x, .f, NA, ...)
}

map_int = function(.x, .f, ...) {
  map_mold(.x, .f, NA_integer_, ...)
}

map_dbl = function(.x, .f, ...) {
  map_mold(.x, .f, NA_real_, ...)
}

map_chr = function(.x, .f, ...) {
  map_mold(.x, .f, NA_character_, ...)
}

map_dtr = function(.x, .f, ..., .fill = FALSE, .idcol = NULL) {
  rbindlist(unname(map(.x, .f, ...)), use.names = TRUE, fill = .fill, idcol = .idcol)
}

pluck_chr = function(.x, .name) {
  map_chr(.x, \(x) x[[.name]] %||% NA_character_)
}

pluck_dbl = function(.x, .name) {
  map_dbl(.x, \(x) x[[.name]] %||% NA_real_)
}

pluck_int = function(.x, .name) {
  map_int(.x, \(x) x[[.name]] %||% NA_integer_)
}
