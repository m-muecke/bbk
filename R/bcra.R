#' Fetch Banco Central de la República Argentina (BCRA) data
#'
#' Retrieve time series data from the monetary statistics API of the Banco Central de la República
#' Argentina.
#'
#' @param key (`integer()`)\cr
#'   The series IDs to query (e.g., `1` for the international reserves). See [bcra_series()] for
#'   the available series.
#' @param start_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   Start date of the data (e.g., `"2024-01-01"`). If `NULL`, all available data is returned.
#'   Default `NULL`.
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the data, in the same format as `start_date`. If `NULL`, data up to the latest
#'   available date is returned. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://www.bcra.gob.ar/en/central-bank-api-catalog/>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # fetch the international reserves
#' bcra_data(1, start_date = "2024-01-01", end_date = "2024-01-31")
#'
#' # fetch the reserves and the retail exchange rate
#' bcra_data(c(1, 4), start_date = "2024-01-01", end_date = "2024-01-31")
#' }
bcra_data = function(key, start_date = NULL, end_date = NULL) {
  key = assert_integerish(key, lower = 1L, min.len = 1L, any.missing = FALSE, coerce = TRUE)
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  map_dtr(key, function(x) {
    json = bcra(
      file.path("estadisticas/v4.0/monetarias", x),
      desde = start_date %&&% format(start_date),
      hasta = end_date %&&% format(end_date),
      limit = 3000L,
      data = \(resp) resp_body_json(resp)$results[[1L]]$detalle
    )
    parse_bcra_data(json, x)
  })
}

parse_bcra_data = function(json, key) {
  dt = as.data.table(list(
    date = as.Date(map_chr(json, "fecha"), "%Y-%m-%d"),
    key = key,
    value = map_dbl(json, \(x) x$valor %||% NA_real_)
  ))
  setorderv(dt, "date")
  dt[]
}

#' Fetch Banco Central de la República Argentina (BCRA) series
#'
#' Retrieve the series available from the monetary statistics API of the Banco Central de la
#' República Argentina.
#'
#' @returns A [data.table::data.table()] with one row per series. The `key` column holds the series
#'   ID that [bcra_data()] accepts. Titles, categories, and units are in Spanish.
#' @source <https://www.bcra.gob.ar/en/central-bank-api-catalog/>
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' bcra_series()
#' }
bcra_series = function() {
  json = bcra("estadisticas/v4.0/monetarias", limit = 3000L)
  parse_bcra_series(json)
}

parse_bcra_series = function(json) {
  chr = \(field) map_chr(json, \(x) x[[field]] %||% NA_character_)
  freq = c(D = "daily", M = "monthly")[chr("periodicidad")]
  as.data.table(list(
    key = map_int(json, "idVariable"),
    title = chr("descripcion"),
    category = chr("categoria"),
    type = chr("tipoSerie"),
    freq = unname(fcoalesce(freq, chr("periodicidad"))),
    unit = chr("unidadExpresion"),
    currency = chr("moneda"),
    first_date = as.Date(chr("primerFechaInformada"), "%Y-%m-%d"),
    last_date = as.Date(chr("ultFechaInformada"), "%Y-%m-%d"),
    last_value = map_dbl(json, \(x) x$ultValorInformado %||% NA_real_)
  ))
}

#' Fetch Banco Central de la República Argentina (BCRA) exchange rates
#'
#' Retrieve the official exchange rates of the Argentine peso from the exchange rate statistics API
#' of the Banco Central de la República Argentina.
#'
#' @param currency (`character(1)` | `NULL`)\cr
#'   ISO 4217 currency code (e.g. `"USD"`). If `NULL`, the rates of all currencies on `start_date`
#'   are returned. See [bcra_currencies()] for the available currencies. Default `NULL`.
#' @param start_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   Start date of the data (e.g., `"2024-01-01"`). If both dates are `NULL`, the latest rates are
#'   returned. Default `NULL`.
#' @param end_date (`Date(1)` | `character(1)` | `NULL`)\cr
#'   End date of the data, in the same format as `start_date`. Requires `currency`, because the API
#'   returns all currencies for a single day only. If `NULL` and `start_date` is supplied, data up
#'   to the latest available date is returned. Default `NULL`.
#' @returns A [data.table::data.table()] with the requested exchange rates. The `rate` column holds
#'   the Argentine pesos per unit of the currency and `usd_rate` the US dollars per unit of the
#'   currency. Currency names are in Spanish.
#' @source <https://www.bcra.gob.ar/en/central-bank-api-catalog/>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # latest rates for all currencies
#' bcra_fx_rates()
#'
#' # US dollar rates for a date range
#' bcra_fx_rates("USD", start_date = "2024-01-01", end_date = "2024-01-31")
#' }
bcra_fx_rates = function(currency = NULL, start_date = NULL, end_date = NULL) {
  assert_string(currency, n.chars = 3L, null.ok = TRUE)
  start_date = assert_dateish(start_date, null.ok = TRUE)
  end_date = assert_dateish(end_date, null.ok = TRUE)

  resource = "estadisticascambiarias/v1.0/Cotizaciones"
  if (is.null(currency)) {
    if (!is.null(end_date)) {
      stop("`end_date` requires `currency`.", call. = FALSE)
    }
    json = bcra(resource, fecha = start_date %&&% format(start_date), data = NULL)
    return(parse_bcra_fx_rates(list(json$results)))
  }
  # the API wants both dates or neither and has no rates before 1992
  if (!is.null(start_date) || !is.null(end_date)) {
    start_date = start_date %||% as.Date("1992-01-02")
    end_date = end_date %||% Sys.Date()
  }
  json = bcra(
    file.path(resource, toupper(currency)),
    fechadesde = start_date %&&% format(start_date),
    fechahasta = end_date %&&% format(end_date),
    limit = 1000L
  )
  parse_bcra_fx_rates(json)
}

parse_bcra_fx_rates = function(json) {
  n = lengths(map(json, "detalle"))
  rates = unlist(map(json, "detalle"), recursive = FALSE)
  dt = data.table(
    date = as.Date(rep(map_chr(json, \(x) x$fecha %||% NA_character_), n), "%Y-%m-%d"),
    currency = map_chr(rates, "codigoMoneda"),
    name = trimws(map_chr(rates, \(x) x$descripcion %||% NA_character_)),
    rate = map_dbl(rates, \(x) x$tipoCotizacion %||% NA_real_),
    usd_rate = map_dbl(rates, \(x) x$tipoPase %||% NA_real_)
  )
  # the API repeats some early quotations
  dt = unique(dt)
  setorderv(dt, c("date", "currency"))
  dt[]
}

#' Fetch Banco Central de la República Argentina (BCRA) currencies
#'
#' Retrieve the list of currencies available from the exchange rate statistics API of the Banco
#' Central de la República Argentina.
#'
#' @returns A [data.table::data.table()] with columns `code` and `name`. Names are in Spanish.
#' @source <https://www.bcra.gob.ar/en/central-bank-api-catalog/>
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' bcra_currencies()
#' }
bcra_currencies = function() {
  json = bcra("estadisticascambiarias/v1.0/Maestros/Divisas", data = NULL)
  parse_bcra_currencies(json$results)
}

parse_bcra_currencies = function(json) {
  data.table(
    code = map_chr(json, "codigo"),
    name = trimws(map_chr(json, \(x) x$denominacion %||% NA_character_))
  )
}

# `data` extracts the records of a page; `NULL` returns the body of an unpaginated resource
bcra = function(path, ..., data = \(resp) resp_body_json(resp)$results) {
  req = base_request("https://api.bcra.gob.ar") |>
    req_url_path_append(path) |>
    req_url_query(...) |>
    req_error(body = bcra_error_body)
  if (is.null(data)) {
    return(resp_body_json(req_perform(req)))
  }
  limit = list(...)$limit
  resps = req_perform_iterative(
    req,
    next_req = iterate_with_offset(
      "offset",
      start = 0L,
      offset = limit,
      resp_complete = bcra_is_complete
    ),
    max_reqs = Inf,
    progress = bbk_progress()
  )
  resps_data(resps, data)
}

bcra_is_complete = function(resp) {
  page = resp_body_json(resp)$metadata$resultset
  is.null(page) || page$offset + page$limit >= page$count
}

bcra_error_body = function(resp) {
  if (identical(resp_content_type(resp), "application/json")) {
    unlist(resp_body_json(resp)$errorMessages)
  }
}
