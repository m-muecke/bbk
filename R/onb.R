#' Fetch Österreichische Nationalbank (OeNB) data
#'
#' Retrieve time series data from the OeNB Web Service.
#'
#' @param hier_id (`integer(1)`)\cr
#'   Hierarchy id to query.
#' @param key (`character()`)\cr
#'   The series keys to query.
#' @param ... (`any`)\cr
#'   Additional parameters to pass to the API.
#' @param start_period (`character(1)` | `integer(1)` | `NULL`)\cr
#'   Start date of the data.
#' @param end_period (`character(1)` | `integer(1)` | `NULL`)\cr
#'   End date of the data.
#' @param freq (`character(1)` | `NULL`)\cr
#'   Frequency of the data.
#' @param lang (`character(1)`)\cr
#'   Language to query. Default `"en"`.
#' @returns A [data.table::data.table()] with the requested data.
#' @details
#' A `key` can cover several series, such as one per partner country, which share the same `key` and
#' differ only in their `attr` columns. Group by `key` and the `attr` columns to separate them.
#' @source <https://www.oenb.at/en/daten-und-forschung/individuelle-datenabfrage/webservice.html>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' onb_data(hier_id = 11, key = "VDBFKBSC217000")
#'
#' # Loans to euro area residents, since 2000:
#' onb_data(hier_id = 11, key = "VDBFKBSC217000", start_period = "2000-01-01")
#'
#' # Austrian imports and exports of goods from/to Germany, 2002–2012, annual frequency:
#' onb_data(hier_id = 901, key = "VDBQZA1000", start_period = 2002, end_period = 2012, freq = "A")
#'
#' # Number of Austrian banks' subsidiaries abroad and in the EU, from 2005, semiannual:
#' onb_data(
#'   hier_id = 321,
#'   key = c("VDBKISDANZTAU", "VDBKISDANZTEU"),
#'   start_period = 200501,
#'   freq = "H"
#' )
#' }
onb_data = function(
  hier_id,
  key,
  ...,
  start_period = NULL,
  end_period = NULL,
  freq = NULL,
  lang = "en"
) {
  hier_id = assert_count(hier_id, positive = TRUE, coerce = TRUE)
  assert_character(key, min.chars = 1L, min.len = 1L, any.missing = FALSE)
  assert_period(start_period)
  assert_period(end_period)
  assert_string(freq, min.chars = 1L, null.ok = TRUE)
  assert_string(lang, n.chars = 2L)

  xml = onb(
    resource = "data",
    hierid = hier_id,
    pos = key,
    starttime = start_period,
    endtime = end_period,
    freq = freq,
    lang = toupper(lang),
    ...
  )
  parse_onb_data(xml)
}

parse_onb_data = function(xml) {
  ns = xml2::xml_ns(xml)
  datasets = xml2::xml_find_all(xml, ".//dataSet", ns)
  if (length(datasets) == 0L) {
    return(as.data.table(list(
      date = as.Date(character()),
      key = character(),
      value = numeric(),
      freq = character(),
      title = character()
    )))
  }

  dt = datasets |>
    map_dtr(
      function(x) {
        obs = xml2::xml_find_all(x, ".//obs", ns)
        attrs = xml2::xml_attrs(x)
        attrs["freq"] = sdmx_freq(unname(attrs["freq"]))
        dt = data.table(
          date = parse_date(xml2::xml_attr(obs, "periode"), attrs[["freq"]]),
          value = as.numeric(xml2::xml_attr(obs, "value"))
        )
        dt[, names(attrs) := as.list(attrs)]
      },
      .fill = TRUE
    ) |>
    setnames(convert_camel_case) |>
    setnames(c("pos", "pos_title"), c("key", "title")) |>
    setcolorder(col_order, skip_absent = TRUE)
  dt[]
}

#' Fetch Österreichische Nationalbank (OeNB) metadata
#'
#' @inheritParams onb_data
#' @inherit onb_data return
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' onb_metadata(hier_id = 11, key = "VDBFKBSC217000")
#' }
onb_metadata = function(hier_id, key, ..., lang = "en") {
  hier_id = assert_count(hier_id, positive = TRUE, coerce = TRUE)
  assert_string(key, min.chars = 1L)
  assert_string(lang, n.chars = 2L)

  xml = onb(resource = "meta", hierid = hier_id, pos = key, lang = toupper(lang), ...)
  parse_onb_metadata(xml)
}

parse_onb_metadata = function(xml) {
  meta = xml |> xml2::xml_find_all("meta") |> xml2::xml_children()
  # <data_available> and <releases> hold repeated sub-elements rather than a scalar, and are
  # dropped even when empty so that the columns do not depend on the series
  nested = c("data_available", "releases")
  meta = meta[xml2::xml_length(meta) == 0L & xml2::xml_name(meta) %nin% nested]
  x = setNames(as.list(xml2::xml_text(meta)), xml2::xml_name(meta))
  dt = setDT(x)
  dt[, names(.SD) := map(.SD, trimws), .SDcols = is.character]
  dt[, names(.SD) := map(.SD, \(x) replace(x, x == "-", NA_character_)), .SDcols = is.character]
  dt[]
}

#' Fetch Österreichische Nationalbank (OeNB) data frequency
#'
#' @inheritParams onb_data
#' @inherit onb_data return
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' onb_frequency(hier_id = 74, key = "VDBOSBHAGBSTIN")
#' onb_frequency(hier_id = 11, key = "VDBFKBSC217000")
#' }
onb_frequency = function(hier_id, key, ..., lang = "en") {
  hier_id = assert_count(hier_id, positive = TRUE, coerce = TRUE)
  assert_string(key, min.chars = 1L)
  assert_string(lang, n.chars = 2L)

  xml = onb(resource = "datafrequency", hierid = hier_id, pos = key, lang = toupper(lang), ...)
  parse_onb_frequency(xml)
}

parse_onb_frequency = function(xml) {
  ns = xml2::xml_ns(xml)
  dt = xml |>
    xml2::xml_find_all(".//dataSet", ns) |>
    map_dtr(
      function(x) {
        freq = x |> xml2::xml_find_all(".//periods", ns) |> xml2::xml_attr("frequency")
        avail = x |> xml2::xml_find_all(".//periods/available", ns) |> xml2::xml_text()
        dt = data.table(freq = freq, available = avail)
        attrs = xml2::xml_attrs(x)
        dt[, names(attrs) := as.list(attrs)]
      },
      .fill = TRUE
    ) |>
    setnames(\(x) sub("_code", "", tolower(x), fixed = TRUE))
  dt
}

#' Fetch Österreichische Nationalbank (OeNB) table of contents
#'
#' @inheritParams onb_data
#' @inherit onb_data return
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' onb_toc()
#' }
onb_toc = function(lang = "en") {
  assert_string(lang, n.chars = 2L)
  xml = onb(resource = "content", lang = toupper(lang))
  parse_onb_toc(xml)
}

#' Fetch Österreichische Nationalbank (OeNB) hierarchy
#'
#' @inheritParams onb_data
#' @inherit onb_data return
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' onb_hierarchy(hier_id = 11)
#' }
onb_hierarchy = function(hier_id, lang = "en") {
  hier_id = assert_count(hier_id, positive = TRUE, coerce = TRUE)
  assert_string(lang, n.chars = 2L)
  xml = onb(resource = "content", hierid = hier_id, lang = toupper(lang))
  parse_onb_hierarchy(xml)
}

#' Fetch Österreichische Nationalbank (OeNB) dimension
#'
#' @inheritParams onb_data
#' @inherit onb_data return
#' @family metadata
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' onb_dimension(hier_id = 11, key = "VDBFKBSC217000")
#' }
onb_dimension = function(hier_id, key, lang = "en") {
  hier_id = assert_count(hier_id, positive = TRUE, coerce = TRUE)
  assert_string(key, min.chars = 1L)
  assert_string(lang, n.chars = 2L)

  xml = onb(resource = "content", hierid = hier_id, pos = key, lang = toupper(lang))
  parse_onb_dimension(xml)
}

parse_onb_toc = function(xml) {
  elem = xml2::xml_find_all(xml, ".//content/element")
  dt = elem |>
    xml2::xml_attrs() |>
    map_dtr(as.list, .fill = TRUE)
  desc = elem |> xml2::xml_find_first("text") |> xml2::xml_text()
  id = parent = NULL
  dt[, let(id = as.integer(id), parent = as.integer(parent), description = desc)]
  dt[]
}

parse_onb_hierarchy = function(xml) {
  ns = xml2::xml_ns(xml)
  xml |>
    xml2::xml_find_all(".//group", ns) |>
    map_dtr(function(grp) {
      pos = xml2::xml_find_all(grp, ".//position", ns)
      data.table(
        group = xml2::xml_attr(grp, "name"),
        id = xml2::xml_attr(pos, "id"),
        value = xml2::xml_text(pos)
      )
    })
}

parse_onb_dimension = function(xml) {
  dt = xml |>
    xml2::xml_find_all(".//data_content/structure/dimension") |>
    xml2::xml_attrs() |>
    map_dtr(as.list, .fill = TRUE)
  nr = NULL
  dt[, let(nr = as.integer(nr))]
  dt[]
}

onb = function(resource, ...) {
  base_request("https://www.oenb.at/isadataservice") |>
    req_url_path_append(resource) |>
    req_url_query(..., .multi = "explode") |>
    req_error(
      is_error = function(resp) {
        if (resp_status(resp) >= 400L) {
          return(TRUE)
        }
        x = resp |> resp_body_xml() |> xml2::xml_find_first("errors")
        !is.na(x)
      },
      body = onb_error_body
    ) |>
    req_perform() |>
    resp_body_xml()
}

onb_error_body = function(resp) {
  content_type = resp_content_type(resp)
  if (grepl("[+/]xml$", content_type)) {
    trimws(xml2::xml_text(resp_body_xml(resp)))
  }
}
