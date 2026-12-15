sdmx_generic_data = "application/vnd.sdmx.genericdata+xml;version=2.1"

sdmx_request = function(base_url, resource, error_body, ..., accept = NULL) {
  base_request(base_url) |>
    req_headers(accept = accept) |>
    req_url_path_append(resource) |>
    req_url_query(...) |>
    req_error(body = error_body) |>
    req_perform() |>
    resp_body_xml()
}

sdmx_error_body = function(resp, docs = NULL) {
  tryCatch(
    {
      type = resp_content_type(resp)
      msg = if (grepl("[+/]xml$", type)) {
        xml = resp_body_xml(resp, check_type = FALSE)
        trimws(xml2::xml_text(xml2::xml_find_all(xml, "//*[local-name() = 'Text']")))
      } else if (grepl("[+/]json$", type)) {
        json = resp_body_json(resp, check_type = FALSE)
        msg = json$detail %||% json$title %||% json$message
        trimws(sub("[[:space:]:]*<\\?xml.*$", "", msg))
      } else if (identical(type, "text/plain")) {
        resp_body_string(resp, "UTF-8")
      }
      c(msg, docs)
    },
    error = \(e) docs
  )
}

sdmx_data_resource = function(flow, key, default_key = NULL) {
  flow = toupper(flow)
  key = if (is.null(key)) default_key else paste(toupper(key), collapse = "+")
  paste(c("data", flow, key), collapse = "/")
}

sdmx_metadata_type = function(type, ns_prefix = "str") {
  meta = switch(
    type,
    datastructure = list(resource = "datastructure", xpath = "DataStructure"),
    dataflow = list(resource = "dataflow", xpath = "Dataflow"),
    codelist = list(resource = "codelist", xpath = "Codelist"),
    concept = list(resource = "conceptscheme", xpath = "ConceptScheme")
  )
  meta$xpath = sprintf("//%s:%s", ns_prefix, meta$xpath)
  meta
}

sdmx_freq = function(code) {
  if (length(code) != 1L || is.na(code)) {
    return(NA_character_)
  }
  switch(
    code,
    # ISO 8601 duration codes (BBk)
    P1D = "daily",
    P7D = "weekly",
    P1M = "monthly",
    P3M = "quarterly",
    P6M = "semi-annual",
    P1Y = "annual",
    # SDMX frequency codes (ECB, NoB)
    A = "annual",
    # the ECB uses the older H alongside S, both are half-yearly
    H = ,
    S = "semi-annual",
    Q = "quarterly",
    M = "monthly",
    W = "weekly",
    B = ,
    D = "daily",
    # unknown codes
    code
  )
}

sdmx_dimension = function(xml, ns_prefix = "str") {
  xpath = sprintf(".//%s:DimensionList/%s:Dimension", ns_prefix, ns_prefix)
  dims = xml2::xml_find_all(xml, xpath)
  codelist_xpath = sprintf(".//%s:Enumeration/Ref", ns_prefix)
  data.table(
    id = xml2::xml_attr(dims, "id"),
    position = as.integer(xml2::xml_attr(dims, "position")),
    codelist = dims |> xml2::xml_find_first(codelist_xpath) |> xml2::xml_attr("id")
  )
}

sdmx_metadata = function(entries, lang = "en", ns_prefix = "com") {
  xpath = sprintf("./%s:Name[@xml:lang='%s']", ns_prefix, lang)
  data.table(
    id = xml2::xml_attr(entries, "id"),
    name = entries |> xml2::xml_find_first(xpath) |> xml2::xml_text()
  )
}

parse_sdmx_data = function(xml) {
  ns = xml2::xml_ns(xml)
  series = xml2::xml_find_all(xml, ".//generic:Series", ns)
  res = map_dtr(
    series,
    function(x) {
      series_key = sdmx_values(x, "SeriesKey", ns)
      data = c(series_key, sdmx_values(x, "Attributes", ns))
      data = data[names(data) %nin% c("collection", "calculated", "decimals", "unit_mult")]
      data$key = paste(series_key, collapse = ".")
      data$freq = sdmx_freq(data$freq)
      data[c("date", "value")] = sdmx_obs(x, data$freq, ns)

      # some services return the last n observations newest first
      setorderv(as.data.table(data), "date")
    },
    .fill = TRUE
  )
  setcolorder(res, col_order, skip_absent = TRUE)
  res[]
}

sdmx_values = function(x, name, ns) {
  nodes = xml2::xml_children(xml2::xml_find_first(x, paste0("./generic:", name), ns))
  setNames(as.list(xml2::xml_attr(nodes, "value")), tolower(xml2::xml_attr(nodes, "id")))
}

sdmx_obs = function(x, freq, ns) {
  obs = xml2::xml_find_all(x, "./generic:Obs[generic:ObsValue]", ns)
  date = xml2::xml_attr(xml2::xml_find_all(obs, "./generic:ObsDimension", ns), "value")
  value = xml2::xml_attr(xml2::xml_find_all(obs, "./generic:ObsValue", ns), "value")
  list(date = parse_date(date, freq), value = as.numeric(value))
}
