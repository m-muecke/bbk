# Changelog

## bbk (development version)

- [`ecb_fx_rates()`](https://m-muecke.github.io/bbk/reference/ecb_fx_rates.md)
  now uses the cache enabled with `options(bbk.cache = TRUE)` and
  retries when the ECB is temporarily unavailable, like the other
  functions.

## bbk 0.15.0

CRAN release: 2026-12-20

- bbk now requires xml2 1.2.0 or later. Earlier versions fail on the
  node sets that the OeNB and SDMX parsers pass to `xml_length()` and
  `xml_find_first()`.
- [`banxico_data()`](https://m-muecke.github.io/bbk/reference/banxico_data.md),
  [`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md),
  [`bdf_data()`](https://m-muecke.github.io/bbk/reference/bdf_data.md),
  [`bdf_dataset()`](https://m-muecke.github.io/bbk/reference/bdf_dataset.md),
  [`bdf_codelist()`](https://m-muecke.github.io/bbk/reference/bdf_codelist.md),
  and
  [`bdf_dimension()`](https://m-muecke.github.io/bbk/reference/bdf_dimension.md)
  now mark the API key header as redacted, so it is no longer shown when
  the request is printed, for example by
  [`httr2::last_request()`](https://httr2.r-lib.org/reference/last_response.html).
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
  [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
  [`boe_data()`](https://m-muecke.github.io/bbk/reference/boe_data.md),
  [`boi_data()`](https://m-muecke.github.io/bbk/reference/boi_data.md),
  [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md),
  [`nbb_data()`](https://m-muecke.github.io/bbk/reference/nbb_data.md),
  [`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md),
  and
  [`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md)
  parse responses with many series about ten times faster.
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
  [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md),
  and the other functions that show the message of a JSON error now also
  find it when the API answers with a JSON media type such as
  `application/problem+json`, instead of showing only the HTTP status.
- [`bcb_data()`](https://m-muecke.github.io/bbk/reference/bcb_data.md)
  and the other BCB functions no longer include the HTML page that the
  BCB serves during outages in their error message, which now shows only
  the HTTP status.
- [`bcb_data()`](https://m-muecke.github.io/bbk/reference/bcb_data.md),
  [`nbp_fx_rates()`](https://m-muecke.github.io/bbk/reference/nbp_fx_rates.md),
  [`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
  and the other BCB, NBP, and SRb functions now show the HTTP status
  when the API answers with an error that has no body, instead of
  failing to parse the error body.
- [`bcb_data()`](https://m-muecke.github.io/bbk/reference/bcb_data.md),
  [`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
  and the other BCB and SRb functions now show only the message of a
  JSON error, such as a start date after the end date or the SRb rate
  limit, instead of the raw JSON.
- [`bcb_top5()`](https://m-muecke.github.io/bbk/reference/bcb_top5.md)
  no longer fails for periods before March 2010, where some forecasts
  have no mean or median. These are now `NA`.
- [`bcra_data()`](https://m-muecke.github.io/bbk/reference/bcra_data.md),
  [`bcra_series()`](https://m-muecke.github.io/bbk/reference/bcra_series.md),
  [`bcra_fx_rates()`](https://m-muecke.github.io/bbk/reference/bcra_fx_rates.md),
  and
  [`bcra_currencies()`](https://m-muecke.github.io/bbk/reference/bcra_currencies.md)
  now support Banco Central de la República Argentina (BCRA) data.
- [`bde_data()`](https://m-muecke.github.io/bbk/reference/bde_data.md)
  with `lang = "es"` no longer fails when bbk is installed in a C
  locale, as is common in containers. The Spanish metadata names with
  accented letters were not translated there.
- [`cnb_fx_averages()`](https://m-muecke.github.io/bbk/reference/cnb_fx_averages.md),
  [`cnb_fx_forwards()`](https://m-muecke.github.io/bbk/reference/cnb_fx_forwards.md),
  [`cnb_omo()`](https://m-muecke.github.io/bbk/reference/cnb_omo.md),
  and [`cnb_skd()`](https://m-muecke.github.io/bbk/reference/cnb_skd.md)
  return the average exchange rates, forward points, open market
  operations, and short-term bond prices from the CNB API.
- [`cnb_fx_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_rates.md)
  and the other CNB API functions now show the HTTP status when the CNB
  answers with an error that isn’t JSON, such as a gateway error page,
  instead of failing to parse the error body.
- [`nyfed_rates()`](https://m-muecke.github.io/bbk/reference/nyfed_rates.md),
  [`nyfed_repo()`](https://m-muecke.github.io/bbk/reference/nyfed_repo.md),
  and
  [`nyfed_soma()`](https://m-muecke.github.io/bbk/reference/nyfed_soma.md)
  now support Federal Reserve Bank of New York (NY Fed) data: its
  reference rates such as SOFR and EFFR, repo and reverse repo
  operations, and System Open Market Account holdings.
- [`sarb_data()`](https://m-muecke.github.io/bbk/reference/sarb_data.md),
  [`sarb_indicators()`](https://m-muecke.github.io/bbk/reference/sarb_indicators.md),
  and
  [`sarb_rates()`](https://m-muecke.github.io/bbk/reference/sarb_rates.md)
  now support South African Reserve Bank (SARB) data
  ([\#61](https://github.com/m-muecke/bbk/issues/61)).
- [`sarb_indicators()`](https://m-muecke.github.io/bbk/reference/sarb_indicators.md)
  gains `type = "rate_changes"` for the latest change in the policy rate
  and the prime lending rate.
- [`sarb_releases()`](https://m-muecke.github.io/bbk/reference/sarb_releases.md)
  and
  [`sarb_release_data()`](https://m-muecke.github.io/bbk/reference/sarb_release_data.md)
  return the data sets of the SARB monthly release of selected data and
  their latest values.
- [`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md)
  without `end_date` now sends one request instead of two, which halves
  its use of the Riksbank rate limit.
- [`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
  [`srb_calendar()`](https://m-muecke.github.io/bbk/reference/srb_calendar.md),
  [`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
  [`srb_series()`](https://m-muecke.github.io/bbk/reference/srb_series.md),
  and
  [`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)
  gain an `api_key` argument, which defaults to the `RIKSBANK_KEY`
  environment variable. A free key from the Riksbank API portal raises
  the rate limit of the SWEA and SWESTR APIs from 5 to 200 calls per
  minute. Without a key, the functions work as before.
- [`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md)
  returns the forecasts and outcomes of each Riksbank policy round from
  the Sveriges Riksbank monetary policy data API, and
  [`srb_series()`](https://m-muecke.github.io/bbk/reference/srb_series.md)
  gains `type = "forecasts"` to list their series.
- [`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)
  returns the Swedish krona Short Term Rate (SWESTR), its compounded
  averages, and its index from the Sveriges Riksbank SWESTR API.

## bbk 0.14.0

CRAN release: 2026-10-21

- Date arguments such as `start_date` and `end_date` now reject
  impossible dates like `"2024-02-30"` with an informative error that
  names the argument, instead of failing inside
  [`as.Date()`](https://rdrr.io/r/base/as.Date.html).
- Progress bars for slow paginated requests can now be turned off with
  `options(bbk.progress = FALSE)`.
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
  [`bde_data()`](https://m-muecke.github.io/bbk/reference/bde_data.md),
  [`bde_latest()`](https://m-muecke.github.io/bbk/reference/bde_latest.md),
  [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md),
  [`bdp_series()`](https://m-muecke.github.io/bbk/reference/bdp_series.md),
  [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
  [`boc_data()`](https://m-muecke.github.io/bbk/reference/boc_data.md),
  [`boe_data()`](https://m-muecke.github.io/bbk/reference/boe_data.md),
  [`boj_data()`](https://m-muecke.github.io/bbk/reference/boj_data.md),
  [`cnb_data()`](https://m-muecke.github.io/bbk/reference/cnb_data.md),
  [`cnb_indicators()`](https://m-muecke.github.io/bbk/reference/cnb_indicators.md),
  [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md),
  and
  [`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md)
  now reject `NA` and zero-length series keys with an informative error
  instead of sending a malformed request.
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
  [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md),
  [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
  and
  [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md)
  now convert a `POSIXlt` `updated_after` outside UTC to the correct
  time. It was previously read as if it were already in UTC.
- [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md)
  no longer adds rows with a missing `value` for dates on which a series
  has no observation. They appeared when the series in a request covered
  different date ranges, including with `last_n`.
- [`boc_data()`](https://m-muecke.github.io/bbk/reference/boc_data.md)
  with `group_name` and
  [`boc_metadata()`](https://m-muecke.github.io/bbk/reference/boc_metadata.md)
  work again after the Valet API added a nested `metadata` field and
  renamed `groupDetails` to `groupDetail`.
- [`boc_metadata()`](https://m-muecke.github.io/bbk/reference/boc_metadata.md)
  now works for groups with a single series. It previously dropped the
  `series_name` column and added a stray `group_groupSeries` column.
- [`boi_data()`](https://m-muecke.github.io/bbk/reference/boi_data.md)
  now parses the dates of weekly series, which the BoI labels with a
  calendar date rather than an ISO week. They were previously `NA`.
- [`boj_data()`](https://m-muecke.github.io/bbk/reference/boj_data.md)
  and
  [`boj_metadata()`](https://m-muecke.github.io/bbk/reference/boj_metadata.md)
  now report the HTTP status when the BoJ returns an error that isn’t
  JSON, such as an HTML maintenance page, instead of failing to parse
  it.
- [`cnb_fx_other_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_other_rates.md)
  now rejects a `year_month` with a month outside `01` to `12` instead
  of sending an invalid request.
- [`cnb_fx_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_rates.md)
  with `year` now returns the `currency` and `country` columns in the
  requested `lang`, like a query by `date`. The yearly CNB endpoint
  omits the names, so they are looked up from the first and last fixings
  of the year.
- [`nbb_data()`](https://m-muecke.github.io/bbk/reference/nbb_data.md),
  [`nbb_dimension()`](https://m-muecke.github.io/bbk/reference/nbb_dimension.md),
  and
  [`nbb_metadata()`](https://m-muecke.github.io/bbk/reference/nbb_metadata.md)
  now support National Bank of Belgium (NBB) data.
- [`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md)
  now returns `date` as a `Date` and `freq` as a name such as
  `"monthly"`, like the other `*_data()` functions. They were previously
  the raw OeNB labels, such as `"2005-B1"` and `"H"`. Periods use their
  first day, so `"2005-B2"` becomes `2005-07-01`.
- [`onb_frequency()`](https://m-muecke.github.io/bbk/reference/onb_frequency.md)
  now requires `key`, which the OeNB API needs, instead of failing with
  an HTTP 500 error.
- [`onb_hierarchy()`](https://m-muecke.github.io/bbk/reference/onb_hierarchy.md)
  now checks that `lang` is a two-letter code.
- [`onb_metadata()`](https://m-muecke.github.io/bbk/reference/onb_metadata.md),
  [`onb_hierarchy()`](https://m-muecke.github.io/bbk/reference/onb_hierarchy.md),
  and [`onb_toc()`](https://m-muecke.github.io/bbk/reference/onb_toc.md)
  now include the OeNB error message, such as an unknown `key` or
  `lang`, instead of only “HTTP 200 OK”. The API serves these errors as
  `text/xml`, which was not recognized.
- [`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md)
  and the other SNB functions now report the HTTP status when an error
  response is empty or isn’t JSON, instead of failing to parse it.

## bbk 0.13.0

CRAN release: 2026-08-28

### Breaking changes

- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
  [`bbk_series()`](https://m-muecke.github.io/bbk/reference/bbk_series.md),
  [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
  [`boi_data()`](https://m-muecke.github.io/bbk/reference/boi_data.md),
  [`boj_data()`](https://m-muecke.github.io/bbk/reference/boj_data.md),
  [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md),
  [`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md),
  and
  [`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md)
  now return `date` as a `Date` at every frequency. Annual observations
  use January 1, except BoJ fiscal years, which use April 1. Weekly,
  quarterly, and semiannual observations use the first day of the period
  rather than raw labels such as `"2024-Q1"`. This fixes corrupted dates
  in results that mix annual and subannual series.

### New features

- [`boi_data()`](https://m-muecke.github.io/bbk/reference/boi_data.md),
  [`boi_dimension()`](https://m-muecke.github.io/bbk/reference/boi_dimension.md),
  and
  [`boi_metadata()`](https://m-muecke.github.io/bbk/reference/boi_metadata.md)
  now support Bank of Israel (BoI) data.

### Bug fixes

- [`banxico_data()`](https://m-muecke.github.io/bbk/reference/banxico_data.md)
  and
  [`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md)
  now enforce the API’s 20-series limit.
- [`banxico_data()`](https://m-muecke.github.io/bbk/reference/banxico_data.md)
  and
  [`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md)
  now include the full error messages returned by the Banxico API.
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md)
  can now combine series with different attributes.
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md)
  now keeps untranslated attribute values when English translations are
  unavailable, so `unit` is no longer missing.
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
  [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
  and
  [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md)
  no longer treat observation attributes as series metadata.
- [`bbk_metadata()`](https://m-muecke.github.io/bbk/reference/bbk_metadata.md),
  [`bis_metadata()`](https://m-muecke.github.io/bbk/reference/bis_metadata.md),
  [`boi_metadata()`](https://m-muecke.github.io/bbk/reference/boi_metadata.md),
  and
  [`nob_metadata()`](https://m-muecke.github.io/bbk/reference/nob_metadata.md)
  now keep entries without a name in the requested language and set
  their names to `NA`.
- [`bbk_metadata()`](https://m-muecke.github.io/bbk/reference/bbk_metadata.md),
  [`bis_metadata()`](https://m-muecke.github.io/bbk/reference/bis_metadata.md),
  [`boi_metadata()`](https://m-muecke.github.io/bbk/reference/boi_metadata.md),
  [`ecb_metadata()`](https://m-muecke.github.io/bbk/reference/ecb_metadata.md),
  and
  [`nob_metadata()`](https://m-muecke.github.io/bbk/reference/nob_metadata.md)
  no longer return names nested inside codelists and concept schemes as
  separate rows.
- [`bbk_series()`](https://m-muecke.github.io/bbk/reference/bbk_series.md)
  now keeps leading observations when a series has a shorter metadata
  header.
- [`bbk_series()`](https://m-muecke.github.io/bbk/reference/bbk_series.md)
  now preserves commas in metadata fields.
- [`bbk_series()`](https://m-muecke.github.io/bbk/reference/bbk_series.md)
  now returns a numeric `value` column and omits observations flagged as
  “Nothing exists”.
- [`bcb_fx_rates()`](https://m-muecke.github.io/bbk/reference/bcb_fx_rates.md)
  now requires three-character currency codes.
- [`bde_data()`](https://m-muecke.github.io/bbk/reference/bde_data.md)
  now supports `lang = "es"`.
- [`bde_latest()`](https://m-muecke.github.io/bbk/reference/bde_latest.md)
  now reports unknown series keys instead of an internal error.
- [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md)
  now detects weekly, biweekly, and semiannual frequencies. It returns
  `NA` when there are too few observations to infer a frequency instead
  of assuming `"annual"`.
- [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md)
  now returns correct values for requests covering more than one series,
  which previously landed on the wrong `key` and, for sparse responses,
  the wrong dates.
- [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md)
  now fetches every page of a result instead of only the first 10
  series.
- [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md)
  now uses `TITLE_TS` when a series has no `TITLE`.
- [`boc_data()`](https://m-muecke.github.io/bbk/reference/boc_data.md)
  now returns an empty table when the requested window has no
  observations, such as on a weekend.
- [`boc_fx_rates()`](https://m-muecke.github.io/bbk/reference/boc_fx_rates.md)
  now returns an empty table when the requested window has no rates.
- [`boe_data()`](https://m-muecke.github.io/bbk/reference/boe_data.md)
  now works outside English locales.
- [`boj_data()`](https://m-muecke.github.io/bbk/reference/boj_data.md)
  now dates fiscal half-year periods to April and October rather than
  treating them as calendar half-years.
- [`cnb_czeonia()`](https://m-muecke.github.io/bbk/reference/cnb_czeonia.md)
  now returns an integer `volume` column when no data are available.
- [`cnb_fx_other_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_other_rates.md)
  now requires either `year_month` or `year`. Omitting both previously
  returned an empty table rather than the documented latest month.
- `ecb_fx_rates("latest")` now works outside English locales.
- [`nbp_fx_rates()`](https://m-muecke.github.io/bbk/reference/nbp_fx_rates.md)
  and
  [`nbp_gold()`](https://m-muecke.github.io/bbk/reference/nbp_gold.md)
  now reject `end_date` without `start_date` instead of ignoring it and
  returning the latest quotation.
- [`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md)
  now requests generic SDMX data and builds series keys from dimensions
  only. Dataflows with extra series attributes such as `SEC` therefore
  return valid keys.
- [`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md)
  now keeps dates and values aligned when observations have no value.
- [`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md)
  now supports dataflows without a `FREQ` dimension.
- [`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md)
  and
  [`onb_frequency()`](https://m-muecke.github.io/bbk/reference/onb_frequency.md)
  can now combine series with different attributes.
- [`onb_metadata()`](https://m-muecke.github.io/bbk/reference/onb_metadata.md)
  no longer fails for series whose metadata lists a single release.
- [`onb_toc()`](https://m-muecke.github.io/bbk/reference/onb_toc.md) now
  matches each description to the correct element.
- [`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md)
  no longer makes a second request when only `end_date` is supplied.
- `srb_series("groups")` now flattens nested groups without error.

## bbk 0.12.0

CRAN release: 2026-07-10

- [`bcb_data()`](https://m-muecke.github.io/bbk/reference/bcb_data.md),
  [`bcb_currencies()`](https://m-muecke.github.io/bbk/reference/bcb_currencies.md),
  [`bcb_fx_rates()`](https://m-muecke.github.io/bbk/reference/bcb_fx_rates.md),
  [`bcb_expectations()`](https://m-muecke.github.io/bbk/reference/bcb_expectations.md),
  [`bcb_inflation()`](https://m-muecke.github.io/bbk/reference/bcb_inflation.md),
  [`bcb_selic()`](https://m-muecke.github.io/bbk/reference/bcb_selic.md),
  and
  [`bcb_top5()`](https://m-muecke.github.io/bbk/reference/bcb_top5.md)
  add support for Banco Central do Brasil (BCB) data, covering SGS
  series, currency lists and exchange rates, and Focus survey market
  expectations.
- [`banxico_data()`](https://m-muecke.github.io/bbk/reference/banxico_data.md)
  and
  [`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md)
  add support for the Banco de México (Banxico) SIE API, using an API
  key from `BANXICO_KEY`.
- [`nbp_fx_rates()`](https://m-muecke.github.io/bbk/reference/nbp_fx_rates.md)
  and
  [`nbp_gold()`](https://m-muecke.github.io/bbk/reference/nbp_gold.md)
  now build the request path with the correct dates instead of integer
  day counts when `start_date`/`end_date` are supplied.

## bbk 0.11.0

CRAN release: 2026-06-11

### New features

- [`bdf_dimension()`](https://m-muecke.github.io/bbk/reference/bdf_dimension.md)
  returns the dimension structure for a given Banque de France dataset.
- [`cnb_czeonia()`](https://m-muecke.github.io/bbk/reference/cnb_czeonia.md)
  returns the CZEONIA overnight reference rate from the Czech National
  Bank (CNB).
- [`cnb_data()`](https://m-muecke.github.io/bbk/reference/cnb_data.md),
  [`cnb_indicators()`](https://m-muecke.github.io/bbk/reference/cnb_indicators.md),
  [`cnb_dimension()`](https://m-muecke.github.io/bbk/reference/cnb_dimension.md),
  [`cnb_tree()`](https://m-muecke.github.io/bbk/reference/cnb_tree.md),
  and
  [`cnb_snapshots()`](https://m-muecke.github.io/bbk/reference/cnb_snapshots.md)
  add support for the Czech National Bank (CNB) ARAD database, using an
  API key from `CNB_ARAD_KEY`.
- [`cnb_fx_other_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_other_rates.md)
  returns the Czech National Bank (CNB) monthly exchange rates for other
  (less commonly traded) currencies.
- [`cnb_fx_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_rates.md)
  and
  [`cnb_pribor()`](https://m-muecke.github.io/bbk/reference/cnb_pribor.md)
  add support for Czech National Bank (CNB) exchange rate fixings and
  PRIBOR reference rates.
- [`snb_metadata()`](https://m-muecke.github.io/bbk/reference/snb_metadata.md)
  returns cube-level metadata (title, frequency, source, publication
  date) from the SNB data portal.
- [`snb_toc()`](https://m-muecke.github.io/bbk/reference/snb_toc.md)
  returns the publication topic tree from the SNB data portal.

### Bug fixes

- Data requests no longer abort when a series uses an unsupported
  frequency code; the code is kept and the date is returned unparsed.
- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md)
  now returns the correct observations per series when querying multiple
  keys.
- [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md)
  now keeps missing observations as `NA` instead of returning an empty
  result.
- [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md)
  and
  [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md)
  now keep dates and values aligned when a series has observations
  without a value.
- [`boc_data()`](https://m-muecke.github.io/bbk/reference/boc_data.md)
  now applies `start_date` and `end_date` when fetching a group, which
  were previously ignored.
- [`boj_data()`](https://m-muecke.github.io/bbk/reference/boj_data.md)
  no longer errors when a series omits both the English and Japanese
  translations of its name or unit.
- [`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md)
  no longer errors and returns an empty table when a series has no
  observations in the requested period.

## bbk 0.10.0

CRAN release: 2026-05-16

- [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
  [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
  and
  [`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md)
  gained an `updated_after` argument for incremental retrieval of
  revised observations, matching the existing parameter on
  [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md).
  All four now accept a `Date`, `POSIXct`, or ISO 8601 string.
- [`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md)
  now requests the SDMX generic data format explicitly, fixing a silent
  regression where the BIS endpoint started returning structure-specific
  data and the parser produced zero rows.
- Support for Banco de Portugal (BdP) data.
- Support for Bank of Japan (BoJ) data.
- Support for National Bank of Poland (NBP) exchange rates and gold
  prices.

## bbk 0.9.0

CRAN release: 2026-03-21

- Add optional caching of API responses via `options(bbk.cache = TRUE)`.
  Cached responses are stored for 1 day by default and can be customized
  with `options(bbk.cache_max_age = seconds)`. Use
  [`bbk_cache_dir()`](https://m-muecke.github.io/bbk/reference/cache.md)
  to find the cache location and
  [`bbk_cache_clear()`](https://m-muecke.github.io/bbk/reference/cache.md)
  to clear it.
- Support for Bank for International Settlements (BIS) data.
- Support for Norges Bank (NoB) data.
- [`boc_data()`](https://m-muecke.github.io/bbk/reference/boc_data.md)
  now returns a `value` column instead of `rate` for consistency with
  other data functions.
- [`bde_latest()`](https://m-muecke.github.io/bbk/reference/bde_latest.md)
  returns the most recently published value for one or more BdE series.
- [`bbk_dimension()`](https://m-muecke.github.io/bbk/reference/bbk_dimension.md)
  returns the dimension structure for a given Bundesbank dataflow.
- [`bis_dimension()`](https://m-muecke.github.io/bbk/reference/bis_dimension.md)
  returns the dimension structure for a given BIS dataflow.
- [`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md)
  gains an `updated_after` parameter to retrieve only observations
  updated after a given timestamp.
- [`ecb_dimension()`](https://m-muecke.github.io/bbk/reference/ecb_dimension.md)
  returns the dimension structure for a given ECB dataflow.
- [`nob_dimension()`](https://m-muecke.github.io/bbk/reference/nob_dimension.md)
  returns the dimension structure for a given Norges Bank dataflow.
- [`snb_dimension()`](https://m-muecke.github.io/bbk/reference/snb_dimension.md)
  returns the dimension structure for a given SNB cube.
- [`srb_calendar()`](https://m-muecke.github.io/bbk/reference/srb_calendar.md)
  returns Swedish banking calendar day information.
- [`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md)
  computes cross exchange rates between two Riksbank currency series.
- Support for Sveriges Riksbank (SRb) data.

## bbk 0.8.0

CRAN release: 2025-10-01

- Add missing data in
  [`bbk_series()`](https://m-muecke.github.io/bbk/reference/bbk_series.md).
- Support for exchange rates from the Bank of Canada (BoC).
- Support for Bank of Canada (BoC) data.

## bbk 0.7.0

CRAN release: 2025-08-25

- Switch to checkmate for input validation.
- Documentation improvements.
- Support for Bank of England (BoE) data.
- Support for Banque de France (BdF) data.
- Support for Banco de España (BdE) data.
- Support for Österreichische Nationalbank (OeNB) data.

## bbk 0.6.0

CRAN release: 2025-02-02

- Migration to data.table package. Internal data manipulation is now
  done using data.table and all functions return data.table objects.
- Support for Swiss National Bank (SNB) data.

## bbk 0.5.0

CRAN release: 2024-12-02

- New function
  [`ecb_euro_rates()`](https://m-muecke.github.io/bbk/reference/ecb_fx_rates.md)
  to get euro foreign exchange reference rates from the European Central
  Bank (ECB).

## bbk 0.4.0

CRAN release: 2024-07-08

- Support for European Central Bank (ECB) data.

## bbk 0.3.0

CRAN release: 2024-06-12

- Prefix in function name has changed from `bb_` to `bbk_`.
- Allow multiple keys in
  [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md).
- Dynamically parse column names in
  [`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md).
- Support for `/data/flowRef` endpoint.

## bbk 0.2.0

CRAN release: 2024-04-30

- Remove missing rows in `bb_series()`.
- Better title and unit parsing for `bb_series()`.

## bbk 0.1.0

CRAN release: 2024-04-23

- Initial CRAN submission.
