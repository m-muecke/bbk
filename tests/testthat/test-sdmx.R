test_that("sdmx_data_resource builds correct paths", {
  expect_identical(sdmx_data_resource("exr", NULL), "data/EXR")
  expect_identical(sdmx_data_resource("exr", "d.usd"), "data/EXR/D.USD")
  expect_identical(sdmx_data_resource("exr", c("d.usd", "d.eur")), "data/EXR/D.USD+D.EUR")
  expect_identical(sdmx_data_resource("exr", NULL, default_key = "all"), "data/EXR/all")
})

test_that("sdmx_metadata_type maps types to resources and xpaths", {
  expect_identical(
    sdmx_metadata_type("datastructure"),
    list(resource = "datastructure", xpath = "//str:DataStructure")
  )
  expect_identical(
    sdmx_metadata_type("dataflow"),
    list(resource = "dataflow", xpath = "//str:Dataflow")
  )
  expect_identical(
    sdmx_metadata_type("codelist"),
    list(resource = "codelist", xpath = "//str:Codelist")
  )
  expect_identical(
    sdmx_metadata_type("concept"),
    list(resource = "conceptscheme", xpath = "//str:ConceptScheme")
  )
  expect_identical(
    sdmx_metadata_type("dataflow", ns_prefix = "structure"),
    list(resource = "dataflow", xpath = "//structure:Dataflow")
  )
})

test_that("sdmx_freq maps codes correctly", {
  expect_identical(sdmx_freq("P1D"), "daily")
  expect_identical(sdmx_freq("P1M"), "monthly")
  expect_identical(sdmx_freq("P3M"), "quarterly")
  expect_identical(sdmx_freq("P1Y"), "annual")
  expect_identical(sdmx_freq("A"), "annual")
  expect_identical(sdmx_freq("S"), "semi-annual")
  expect_identical(sdmx_freq("H"), "semi-annual")
  expect_identical(sdmx_freq("Q"), "quarterly")
  expect_identical(sdmx_freq("M"), "monthly")
  expect_identical(sdmx_freq("W"), "weekly")
  expect_identical(sdmx_freq("P7D"), "weekly")
  expect_identical(sdmx_freq("P6M"), "semi-annual")
  expect_identical(sdmx_freq("D"), "daily")
  expect_identical(sdmx_freq("B"), "daily")
})

test_that("sdmx_freq passes unknown codes through instead of returning NULL", {
  expect_identical(sdmx_freq("N"), "N")
  expect_identical(sdmx_freq("P1W"), "P1W")
})

test_that("parse_date returns the date unchanged for an unknown or missing freq", {
  expect_identical(parse_date("2020-01", "H"), "2020-01")
  expect_identical(parse_date("2020-01", NULL), "2020-01")
  expect_identical(parse_date("2020-01", NA_character_), "2020-01")
})

test_that("parse_date maps annual periods to the first day of the year", {
  expect_identical(parse_date(c("2020", "2021"), "annual"), as.Date(c("2020-01-01", "2021-01-01")))
  expect_identical(parse_date(NA_character_, "annual"), as.Date(NA))
})

test_that("parse_date maps sub-annual periods to the first day", {
  expect_identical(
    parse_date(c("2020-01", "2020-12"), "monthly"),
    as.Date(c("2020-01-01", "2020-12-01"))
  )
  expect_identical(
    parse_date(c("2020-Q1", "2020-Q4"), "quarterly"),
    as.Date(c("2020-01-01", "2020-10-01"))
  )
  expect_identical(
    parse_date(c("2020-S1", "2020-S2"), "semi-annual"),
    as.Date(c("2020-01-01", "2020-07-01"))
  )
})

test_that("parse_date parses repeated periods", {
  expect_identical(
    parse_date(c("2020-02", "2020-01", NA, "2020-02"), "monthly"),
    as.Date(c("2020-02-01", "2020-01-01", NA, "2020-02-01"))
  )
  expect_identical(parse_date(c("2020-01", "2020-01"), "H"), c("2020-01", "2020-01"))
  expect_identical(parse_date(character(), "daily"), as.Date(character()))
})

test_that("parse_date maps weekly periods to the Monday of the ISO week", {
  # ISO week 1 is the week holding 4 January, so it can start in the previous calendar year
  weeks = c("2020-W01", "2020-W53", "2021-W01", "2015-W53", "2026-W33")
  actual = parse_date(weeks, "weekly")
  expect_identical(
    actual,
    as.Date(c("2019-12-30", "2020-12-28", "2021-01-04", "2015-12-28", "2026-08-10"))
  )
  expect_identical(format(actual, "%G-W%V"), weeks)
})

test_that("parse_date keeps weekly periods labelled with a calendar date", {
  expect_identical(
    parse_date(c("2026-08-19", "2026-08-26"), "weekly"),
    as.Date(c("2026-08-19", "2026-08-26"))
  )
})

test_that("sdmx_metadata parses entries", {
  body = xml2::read_xml(test_path("fixtures", "nob-metadata.xml"))
  entries = xml2::xml_find_all(body, "//str:Dataflow")
  actual = sdmx_metadata(entries)
  expect_data_table(actual, min.rows = 1L)
  expect_names(names(actual), must.include = c("id", "name"))
  expect_choice("EXR", actual$id)
})

test_that("sdmx_metadata ignores names of nested codes", {
  xml = xml2::read_xml(
    '<str:Codelist id="CL_TEST"
      xmlns:str="http://www.sdmx.org/resources/sdmxml/schemas/v2_1/structure"
      xmlns:com="http://www.sdmx.org/resources/sdmxml/schemas/v2_1/common">
      <com:Name xml:lang="en">Test codelist</com:Name>
      <str:Code id="A"><com:Name xml:lang="en">Alpha</com:Name></str:Code>
      <str:Code id="B"><com:Name xml:lang="en">Beta</com:Name></str:Code>
    </str:Codelist>'
  )
  actual = sdmx_metadata(xml)
  expect_identical(actual, data.table(id = "CL_TEST", name = "Test codelist"))
})

test_that("parse_sdmx_data works", {
  body = xml2::read_xml(test_path("fixtures", "nob-data.xml"))
  actual = parse_sdmx_data(body)
  expect_data_table(actual, min.rows = 1L)
  expect_date(actual$date)
  expect_numeric(actual$value)
  expect_names(names(actual), must.include = c("date", "key", "value", "freq"))
})

test_that("parse_sdmx_data drops observations without a value and keeps alignment", {
  body = xml2::read_xml(
    '<message:GenericData xmlns:message="m" xmlns:generic="http://generic">
      <message:DataSet>
        <generic:Series>
          <generic:SeriesKey>
            <generic:Value id="FREQ" value="B"/>
            <generic:Value id="BASE_CUR" value="USD"/>
          </generic:SeriesKey>
          <generic:Obs><generic:ObsDimension value="2024-01-02"/><generic:ObsValue value="1"/></generic:Obs>
          <generic:Obs><generic:ObsDimension value="2024-01-03"/></generic:Obs>
          <generic:Obs><generic:ObsDimension value="2024-01-04"/><generic:ObsValue value="3"/></generic:Obs>
        </generic:Series>
      </message:DataSet>
    </message:GenericData>'
  )
  actual = parse_sdmx_data(body)
  expect_identical(actual$date, as.Date(c("2024-01-02", "2024-01-04")))
  expect_identical(actual$value, c(1, 3))
})

test_that("parse_sdmx_data works without a FREQ dimension", {
  body = xml2::read_xml(
    '<message:GenericData xmlns:message="m" xmlns:generic="http://generic">
      <message:DataSet>
        <generic:Series>
          <generic:SeriesKey>
            <generic:Value id="INSTRUMENT_TYPE" value="KPRA"/>
          </generic:SeriesKey>
          <generic:Obs><generic:ObsDimension value="2024-01-02"/><generic:ObsValue value="4.25"/></generic:Obs>
        </generic:Series>
      </message:DataSet>
    </message:GenericData>'
  )
  actual = parse_sdmx_data(body)
  expect_identical(actual$date, "2024-01-02")
  expect_identical(actual$value, 4.25)
  expect_identical(actual$key, "KPRA")
  expect_identical(actual$freq, NA_character_)
})

test_that("parse_sdmx_data builds the key from dimensions only", {
  body = xml2::read_xml(
    '<message:GenericData xmlns:message="m" xmlns:generic="http://generic">
      <message:DataSet>
        <generic:Series>
          <generic:SeriesKey>
            <generic:Value id="FREQ" value="B"/>
            <generic:Value id="SECURITY" value="NO0013737973"/>
            <generic:Value id="UNIT_MEASURE" value="AY"/>
          </generic:SeriesKey>
          <generic:Attributes>
            <generic:Value id="DECIMALS" value="4"/>
            <generic:Value id="ISSUE_DATE" value="2026-03-18"/>
            <generic:Value id="MATURITY" value="2027-03-17"/>
          </generic:Attributes>
          <generic:Obs><generic:ObsDimension value="2026-08-21"/><generic:ObsValue value="4.4295"/></generic:Obs>
        </generic:Series>
      </message:DataSet>
    </message:GenericData>'
  )
  actual = parse_sdmx_data(body)
  expect_identical(actual$key, "B.NO0013737973.AY")
  expect_identical(actual$issue_date, "2026-03-18")
  expect_identical(actual$maturity, "2027-03-17")
  expect_names(names(actual), disjunct.from = "decimals")
})

test_that("parse_sdmx_data sorts observations by date within each series", {
  body = xml2::read_xml(
    '<message:GenericData xmlns:message="m" xmlns:generic="http://generic">
      <message:DataSet>
        <generic:Series>
          <generic:SeriesKey><generic:Value id="FREQ" value="M"/></generic:SeriesKey>
          <generic:Obs><generic:ObsDimension value="2024-02"/><generic:ObsValue value="2"/></generic:Obs>
          <generic:Obs><generic:ObsDimension value="2024-01"/><generic:ObsValue value="1"/></generic:Obs>
        </generic:Series>
      </message:DataSet>
    </message:GenericData>'
  )
  actual = parse_sdmx_data(body)
  expect_identical(actual$date, as.Date(c("2024-01-01", "2024-02-01")))
  expect_identical(actual$value, c(1, 2))
})

test_that("sdmx_values reads the series key and attributes", {
  xml = xml2::read_xml(test_path("fixtures", "nob-data.xml"))
  ns = xml2::xml_ns(xml)
  x = xml2::xml_find_first(xml, ".//generic:Series")
  expect_identical(
    sdmx_values(x, "SeriesKey", ns),
    list(freq = "B", base_cur = "USD", quote_cur = "NOK", tenor = "SP")
  )
  expect_named(
    sdmx_values(x, "Attributes", ns),
    c("collection", "calculated", "decimals", "unit_mult")
  )
  expect_length(sdmx_values(x, "Missing", ns), 0L)
})

test_that("sdmx_obs reads dates and values", {
  xml = xml2::read_xml(test_path("fixtures", "nob-data.xml"))
  ns = xml2::xml_ns(xml)
  x = xml2::xml_find_first(xml, ".//generic:Series")
  actual = sdmx_obs(x, "daily", ns)
  expect_identical(actual$date, as.Date(c("2026-08-20", "2026-08-21")))
  expect_double(actual$value, len = 2L, any.missing = FALSE)
  expect_identical(sdmx_obs(x, NA_character_, ns)$date, c("2026-08-20", "2026-08-21"))
})

test_that("sdmx_error_body extracts the message from an SDMX error response", {
  body = paste0(
    '<?xml version="1.0"?>',
    '<message:Error xmlns:message="http://www.sdmx.org/resources/sdmxml/schemas/v2_1/message"',
    ' xmlns:com="http://www.sdmx.org/resources/sdmxml/schemas/v2_1/common">',
    '<message:ErrorMessage code="100"><com:Text>No data found</com:Text></message:ErrorMessage>',
    "</message:Error>"
  )
  resp = httr2::response(
    404L,
    headers = "Content-Type: application/xml;charset=UTF-8",
    body = charToRaw(body)
  )
  expect_identical(sdmx_error_body(resp), "No data found")
})

test_that("sdmx_error_body extracts the detail from a JSON problem response", {
  body = '{"title":"Not Found","status":404,"detail":"No Series was returned for the query: <?xml version=\\"1.0\\"?><DataQuery/>"}'
  resp = httr2::response(
    404L,
    headers = "Content-Type: application/problem+json",
    body = charToRaw(body)
  )
  expect_identical(
    sdmx_error_body(resp, docs = "See docs"),
    c("No Series was returned for the query", "See docs")
  )
})

test_that("sdmx_error_body suppresses html and empty bodies", {
  html = httr2::response(
    522L,
    headers = "Content-Type: text/html",
    body = charToRaw("<!DOCTYPE html> <html>Connection timed out</html>")
  )
  expect_null(sdmx_error_body(html))
  expect_identical(sdmx_error_body(html, docs = "See docs"), "See docs")
  expect_null(sdmx_error_body(httr2::response(500L)))
})

test_that("sdmx_error_body passes plain text bodies through", {
  resp = httr2::response(
    404L,
    headers = "Content-Type: text/plain",
    body = charToRaw("No results found for the query")
  )
  expect_identical(sdmx_error_body(resp), "No results found for the query")
})
