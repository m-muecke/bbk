#' Fetch Bank of England (BoE) data
#'
#' Retrieve time series data from the BoE database.
#'
#' @param key (`character()`)\cr
#'   The series keys to query.
#' @param start_date (`character(1)` | `Date(1)`)\cr
#'   Start date of the data.
#' @param end_date (`character(1)` | `Date(1)`)\cr
#'   End date of the data. Default is today's date.
#' @returns A [data.table::data.table()] with the requested data.
#' @source <https://www.bankofengland.co.uk/boeapps/database>
#' @family data
#' @export
#' @examplesIf curl::has_internet()
#' \donttest{
#' # Bank Rate
#' boe_data("IUDBEDR", "2015-01-01")
#'
#' # SONIA daily rate
#' boe_data("IUDSOIA", "2015-01-01")
#'
#' # 10-year nominal par yield
#' boe_data("IUDMNPY", "2015-01-01")
#'
#' # multiple series
#' boe_data(c("IUMABEDR", "IUALBEDR"), "2015-01-01")
#' }
boe_data = function(key, start_date, end_date = Sys.Date()) {
  assert_character(key, min.chars = 1L, min.len = 1L, max.len = 300L, any.missing = FALSE)
  start_date = assert_dateish(start_date)
  end_date = assert_dateish(end_date)

  xml = boe(
    SeriesCodes = key,
    Datefrom = boe_date(start_date),
    Dateto = boe_date(end_date)
  )
  parse_boe_data(xml)
}

# the BoE expects dd/Mmm/yyyy with English month abbreviations, so avoid the locale-aware %b
boe_date = function(x) {
  lt = as.POSIXlt(x)
  sprintf("%02d/%s/%d", lt$mday, month.abb[lt$mon + 1L], lt$year + 1900L)
}

parse_boe_data = function(xml) {
  xml2::xml_ns_strip(xml)
  ns = xml2::xml_ns(xml)
  xml |>
    xml2::xml_children() |>
    map_dtr(
      function(x) {
        id = xml2::xml_attr(x, "SCODE")
        desc = xml2::xml_attr(x, "DESC")
        freq_name = x |>
          xml2::xml_find_first("./Cube[@FREQ_NAME]", ns) |>
          xml2::xml_attr("FREQ_NAME") |>
          tolower()
        attrs = xml2::xml_find_all(x, "./Cube[@CAT_NAME]", ns)
        nms = xml2::xml_attr(attrs, "CAT_NAME")
        nms = chartr(" ", "_", tolower(nms))
        attrs = attrs |>
          xml2::xml_attr("VAL_DESC") |>
          setNames(nms) |>
          as.list()

        vals = xml2::xml_find_all(x, "./Cube[@TIME and @OBS_VALUE]", ns)
        date = as.Date(xml2::xml_attr(vals, "TIME"))
        value = as.numeric(xml2::xml_attr(vals, "OBS_VALUE"))
        dt = as.data.table(list(
          date = date,
          key = id,
          value = value,
          description = desc,
          freq = freq_name
        ))
        dt[, names(attrs) := attrs]
      },
      .fill = TRUE
    )
}

boe = function(...) {
  base_request("https://www.bankofengland.co.uk/boeapps/database/_iadb-fromshowcolumns.asp") |>
    req_url_query(..., xml.x = "yes", .multi = "comma") |>
    req_error(
      is_error = function(resp) {
        resp_status(resp) >= 400L || grepl("errorpage", resp_url(resp), ignore.case = TRUE)
      },
      body = boe_error_body
    ) |>
    req_perform() |>
    resp_body_xml()
}

boe_error_body = function(resp) {
  msg = "The BoE returned an error for the request."
  c(msg, sprintf("See docs at <%s>", resp_url(resp)))
}
