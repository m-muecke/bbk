#' Fetch Banco de España (BdE) data
#'
#' Retrieve time series data from the BdE statistics API.
#'
#' @details
#' You can search for the series codes in the
#' [BIEST](https://app.bde.es/bie_www/bie_wwwias/xml/Arranque.html) application or in the tables
#' published by the Banco de España.
#'
#' @param key (`character()`)\cr
#'   The series keys to query.
#' @param time_range (`character(1)` | `integer(1)` | `NULL`)\cr
#'   The time range for the data. Can be an annual range (e.g., `2024`) or a frequency-based code:
#'   * Daily frequency (D): `"3M"` (last 3 months), `"12M"`, `"36M"`
#'   * Monthly frequency (M): `"30M"`, `"60M"`, `"MAX"` (entire series)
#'   * Quarterly frequency (Q): `"30M"`, `"60M"`, `"MAX"`
#'   * Annual frequency (A): `"60M"`, `"MAX"`
#'
#'   If `NULL` (default), returns the smallest range for the series frequency
#'   (e.g., `"30M"` for monthly series).
#' @param lang (`character(1)`)\cr
#'   Language to query, either `"en"` or `"es"`.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://www.bde.es/webbe/en/estadisticas/recursos/api-estadisticas-bde.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' bde_data("D_1NBAF472", time_range = "30M")
#' bde_data(c("DTNPDE2010_P0000P_PS_APU", "DTNSEC2010_S0000P_APU_SUMAMOVIL"), time_range = "MAX")
#' bde_data("DEEQ.N.ES.W1.S1.S1.T.B.G._Z._Z._Z.EUR._T._X.N.ALL", time_range = 2024)
#' }
bde_data = function(key, time_range = NULL, lang = "en") {
  assert_character(key, min.chars = 1L, min.len = 1L, any.missing = FALSE)
  assert_period(time_range)
  assert_choice(lang, c("en", "es"))

  json = bde(key, lang = lang, rango = time_range)
  parse_bde_data(json)
}

parse_bde_data = function(json) {
  old_cols = c(
    "serie",
    "descripcion",
    "descripcionCorta",
    "codFrecuencia",
    "decimales",
    "simbolo",
    "fechaInicio",
    "fechaFin",
    "fechas",
    "valores"
  )
  new_cols = c(
    "key",
    "description",
    "title",
    "freq",
    "decimals",
    "symbol",
    "start_date",
    "end_date",
    "date",
    "value"
  )
  dt = json |>
    map_dtr(
      function(x) {
        dt = as.data.table(x[names(x) != "informacion"])
        meta = setnames(rbindlist(x$informacion), c("name", "value"))
        name = NULL
        # accents are folded first, as tolower() leaves accented capitals unchanged in a C locale
        meta[, let(name = chartr(bde_accents, "AEIOUaeiou", name))]
        meta[, let(name = gsub("[()]", "", chartr(" ", "_", tolower(name))))]
        meta[name %chin% names(bde_translations), let(name = bde_translations[name])]
        exclude = c(
          "name",
          "decimals",
          "first_value",
          "last_value",
          "number_of_observations",
          "min_value",
          "max_value"
        )
        meta = meta[name %nin% exclude]
        meta = transpose(meta, make.names = "name")
        setnames(meta, c("units", "description"), c("unit", "long_description"))
        dt[, names(meta) := meta]
      },
      .fill = TRUE
    ) |>
    setnames(old_cols, new_cols)

  value = NULL
  dt[, let(date = unlist(date, use.names = FALSE), value = unlist(value, use.names = FALSE))]
  dt[, names(.SD) := map(.SD, parse_timestamp), .SDcols = patterns("date")]
  setcolorder(dt, col_order, skip_absent = TRUE)
  dt[]
}

#' Fetch latest Banco de España (BdE) data
#'
#' Retrieve the most recently published value for one or more series from the BdE statistics API.
#'
#' @inheritParams bde_data
#' @returns A [data.table::data.table()] with the latest observation per series.
#' @source <https://www.bde.es/webbe/en/estadisticas/recursos/api-estadisticas-bde.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' bde_latest("D_1NBAF472")
#' bde_latest(c("D_1NBAF472", "DTNPDE2010_P0000P_PS_APU"))
#' }
bde_latest = function(key, lang = "en") {
  assert_character(key, min.chars = 1L, min.len = 1L, any.missing = FALSE)
  assert_choice(lang, c("en", "es"))

  json = bde(key, lang = lang, resource = "favoritas")
  parse_bde_latest(json)
}

parse_bde_latest = function(json) {
  # the favoritas resource reports an unknown series with a 200 and a per-series error object
  failed = map_lgl(json, \(x) !is.null(x[["errNum"]]))
  if (any(failed)) {
    keys = pluck_chr(json[failed], "codigo")
    stop(sprintf("Series not found: %s.", toString(keys)), call. = FALSE)
  }

  old_cols = c(
    "serie",
    "descripcionCorta",
    "codFrecuencia",
    "decimales",
    "simbolo",
    "tendencia",
    "fechaValor",
    "valor"
  )
  new_cols = c("key", "title", "freq", "decimals", "symbol", "trend", "date", "value")
  dt = setnames(rbindlist(json), old_cols, new_cols)
  dt[, let(date = parse_timestamp(date))]
  setcolorder(dt, col_order, skip_absent = TRUE)
  dt[]
}

bde_accents = "\u00c1\u00c9\u00cd\u00d3\u00da\u00e1\u00e9\u00ed\u00f3\u00fa"

# the names are written without accents, see `bde_accents`
# fmt: skip
bde_translations = c(
  nombre = "name",
  descripcion = "description",
  unidades = "units",
  decimales = "decimals",
  numero_de_observaciones = "number_of_observations",
  primer_valor = "first_value",
  ultimo_valor = "last_value",
  valor_minimo = "min_value",
  valor_maximo = "max_value",
  fuente = "source",
  notas = "notes",
  series_relacionadas_cuadro_pdf = "related_series_pdf_table",
  series_relacionadas_archivo_excel = "related_series_excel_file"
)

bde = function(key, ..., lang, resource = "listaSeries") {
  url = sprintf("https://app.bde.es/bierest/resources/srdatosapp/%s", resource)
  base_request(url) |>
    req_url_query(idioma = lang, series = key, ..., .multi = "comma") |>
    req_error(body = bde_error_body) |>
    req_perform() |>
    resp_body_json()
}

bde_error_body = function(resp) {
  if (resp_is_json(resp)) {
    json = resp_body_json(resp)
    msg = c(json$errMsgUsr, json$errMsgDebug)
    docs = "See docs at <https://www.bde.es/webbe/en/estadisticas/recursos/api-estadisticas-bde.html>" # nolint
    c(msg, docs)
  }
}
