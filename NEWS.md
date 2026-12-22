# bbk (development version)

* `ecb_fx_rates()` now uses the cache enabled with `options(bbk.cache = TRUE)` and retries when the ECB is temporarily unavailable, like the other functions.

# bbk 0.15.0

* bbk now requires xml2 1.2.0 or later. Earlier versions fail on the node sets that the OeNB and SDMX parsers pass to `xml_length()` and `xml_find_first()`.
* `banxico_data()`, `banxico_metadata()`, `bdf_data()`, `bdf_dataset()`, `bdf_codelist()`, and `bdf_dimension()` now mark the API key header as redacted, so it is no longer shown when the request is printed, for example by `httr2::last_request()`.
* `bbk_data()`, `bis_data()`, `boe_data()`, `boi_data()`, `ecb_data()`, `nbb_data()`, `nob_data()`, and `onb_data()` parse responses with many series about ten times faster.
* `bbk_data()`, `bdp_data()`, and the other functions that show the message of a JSON error now also find it when the API answers with a JSON media type such as `application/problem+json`, instead of showing only the HTTP status.
* `bcb_data()` and the other BCB functions no longer include the HTML page that the BCB serves during outages in their error message, which now shows only the HTTP status.
* `bcb_data()`, `nbp_fx_rates()`, `srb_data()`, and the other BCB, NBP, and SRb functions now show the HTTP status when the API answers with an error that has no body, instead of failing to parse the error body.
* `bcb_data()`, `srb_data()`, and the other BCB and SRb functions now show only the message of a JSON error, such as a start date after the end date or the SRb rate limit, instead of the raw JSON.
* `bcb_top5()` no longer fails for periods before March 2010, where some forecasts have no mean or median. These are now `NA`.
* `bcra_data()`, `bcra_series()`, `bcra_fx_rates()`, and `bcra_currencies()` now support Banco Central de la República Argentina (BCRA) data.
* `bde_data()` with `lang = "es"` no longer fails when bbk is installed in a C locale, as is common in containers. The Spanish metadata names with accented letters were not translated there.
* `cnb_fx_averages()`, `cnb_fx_forwards()`, `cnb_omo()`, and `cnb_skd()` return the average exchange rates, forward points, open market operations, and short-term bond prices from the CNB API.
* `cnb_fx_rates()` and the other CNB API functions now show the HTTP status when the CNB answers with an error that isn't JSON, such as a gateway error page, instead of failing to parse the error body.
* `nyfed_rates()`, `nyfed_repo()`, and `nyfed_soma()` now support Federal Reserve Bank of New York (NY Fed) data: its reference rates such as SOFR and EFFR, repo and reverse repo operations, and System Open Market Account holdings.
* `sarb_data()`, `sarb_indicators()`, and `sarb_rates()` now support South African Reserve Bank (SARB) data (#61).
* `sarb_indicators()` gains `type = "rate_changes"` for the latest change in the policy rate and the prime lending rate.
* `sarb_releases()` and `sarb_release_data()` return the data sets of the SARB monthly release of selected data and their latest values.
* `srb_data()` without `end_date` now sends one request instead of two, which halves its use of the Riksbank rate limit.
* `srb_data()`, `srb_calendar()`, `srb_cross_rates()`, `srb_series()`, and `srb_swestr()` gain an `api_key` argument, which defaults to the `RIKSBANK_KEY` environment variable. A free key from the Riksbank API portal raises the rate limit of the SWEA and SWESTR APIs from 5 to 200 calls per minute. Without a key, the functions work as before.
* `srb_forecasts()` returns the forecasts and outcomes of each Riksbank policy round from the Sveriges Riksbank monetary policy data API, and `srb_series()` gains `type = "forecasts"` to list their series.
* `srb_swestr()` returns the Swedish krona Short Term Rate (SWESTR), its compounded averages, and its index from the Sveriges Riksbank SWESTR API.

# bbk 0.14.0

* Date arguments such as `start_date` and `end_date` now reject impossible dates like `"2024-02-30"` with an informative error that names the argument, instead of failing inside `as.Date()`.
* Progress bars for slow paginated requests can now be turned off with `options(bbk.progress = FALSE)`.
* `bbk_data()`, `bde_data()`, `bde_latest()`, `bdp_data()`, `bdp_series()`, `bis_data()`, `boc_data()`, `boe_data()`, `boj_data()`, `cnb_data()`, `cnb_indicators()`, `ecb_data()`, and `onb_data()` now reject `NA` and zero-length series keys with an informative error instead of sending a malformed request.
* `bbk_data()`, `bdp_data()`, `bis_data()`, and `ecb_data()` now convert a `POSIXlt` `updated_after` outside UTC to the correct time. It was previously read as if it were already in UTC.
* `bdp_data()` no longer adds rows with a missing `value` for dates on which a series has no observation. They appeared when the series in a request covered different date ranges, including with `last_n`.
* `boc_data()` with `group_name` and `boc_metadata()` work again after the Valet API added a nested `metadata` field and renamed `groupDetails` to `groupDetail`.
* `boc_metadata()` now works for groups with a single series. It previously dropped the `series_name` column and added a stray `group_groupSeries` column.
* `boi_data()` now parses the dates of weekly series, which the BoI labels with a calendar date rather than an ISO week. They were previously `NA`.
* `boj_data()` and `boj_metadata()` now report the HTTP status when the BoJ returns an error that isn't JSON, such as an HTML maintenance page, instead of failing to parse it.
* `cnb_fx_other_rates()` now rejects a `year_month` with a month outside `01` to `12` instead of sending an invalid request.
* `cnb_fx_rates()` with `year` now returns the `currency` and `country` columns in the requested `lang`, like a query by `date`. The yearly CNB endpoint omits the names, so they are looked up from the first and last fixings of the year.
* `nbb_data()`, `nbb_dimension()`, and `nbb_metadata()` now support National Bank of Belgium (NBB) data.
* `onb_data()` now returns `date` as a `Date` and `freq` as a name such as `"monthly"`, like the other `*_data()` functions. They were previously the raw OeNB labels, such as `"2005-B1"` and `"H"`. Periods use their first day, so `"2005-B2"` becomes `2005-07-01`.
* `onb_frequency()` now requires `key`, which the OeNB API needs, instead of failing with an HTTP 500 error.
* `onb_hierarchy()` now checks that `lang` is a two-letter code.
* `onb_metadata()`, `onb_hierarchy()`, and `onb_toc()` now include the OeNB error message, such as an unknown `key` or `lang`, instead of only "HTTP 200 OK". The API serves these errors as `text/xml`, which was not recognized.
* `snb_data()` and the other SNB functions now report the HTTP status when an error response is empty or isn't JSON, instead of failing to parse it.

# bbk 0.13.0

## Breaking changes

* `bbk_data()`, `bbk_series()`, `bis_data()`, `boi_data()`, `boj_data()`, `ecb_data()`, `nob_data()`, and `snb_data()` now return `date` as a `Date` at every frequency. Annual observations use January 1, except BoJ fiscal years, which use April 1. Weekly, quarterly, and semiannual observations use the first day of the period rather than raw labels such as `"2024-Q1"`. This fixes corrupted dates in results that mix annual and subannual series.

## New features

* `boi_data()`, `boi_dimension()`, and `boi_metadata()` now support Bank of Israel (BoI) data.

## Bug fixes

* `banxico_data()` and `banxico_metadata()` now enforce the API's 20-series limit.
* `banxico_data()` and `banxico_metadata()` now include the full error messages returned by the Banxico API.
* `bbk_data()` can now combine series with different attributes.
* `bbk_data()` now keeps untranslated attribute values when English translations are unavailable, so `unit` is no longer missing.
* `bbk_data()`, `bis_data()`, and `ecb_data()` no longer treat observation attributes as series metadata.
* `bbk_metadata()`, `bis_metadata()`, `boi_metadata()`, and `nob_metadata()` now keep entries without a name in the requested language and set their names to `NA`.
* `bbk_metadata()`, `bis_metadata()`, `boi_metadata()`, `ecb_metadata()`, and `nob_metadata()` no longer return names nested inside codelists and concept schemes as separate rows.
* `bbk_series()` now keeps leading observations when a series has a shorter metadata header.
* `bbk_series()` now preserves commas in metadata fields.
* `bbk_series()` now returns a numeric `value` column and omits observations flagged as "Nothing exists".
* `bcb_fx_rates()` now requires three-character currency codes.
* `bde_data()` now supports `lang = "es"`.
* `bde_latest()` now reports unknown series keys instead of an internal error.
* `bdp_data()` now detects weekly, biweekly, and semiannual frequencies. It returns `NA` when there are too few observations to infer a frequency instead of assuming `"annual"`.
* `bdp_data()` now returns correct values for requests covering more than one series, which previously landed on the wrong `key` and, for sparse responses, the wrong dates.
* `bdp_data()` now fetches every page of a result instead of only the first 10 series.
* `bis_data()` now uses `TITLE_TS` when a series has no `TITLE`.
* `boc_data()` now returns an empty table when the requested window has no observations, such as on a weekend.
* `boc_fx_rates()` now returns an empty table when the requested window has no rates.
* `boe_data()` now works outside English locales.
* `boj_data()` now dates fiscal half-year periods to April and October rather than treating them as calendar half-years.
* `cnb_czeonia()` now returns an integer `volume` column when no data are available.
* `cnb_fx_other_rates()` now requires either `year_month` or `year`. Omitting both previously returned an empty table rather than the documented latest month.
* `ecb_fx_rates("latest")` now works outside English locales.
* `nbp_fx_rates()` and `nbp_gold()` now reject `end_date` without `start_date` instead of ignoring it and returning the latest quotation.
* `nob_data()` now requests generic SDMX data and builds series keys from dimensions only. Dataflows with extra series attributes such as `SEC` therefore return valid keys.
* `nob_data()` now keeps dates and values aligned when observations have no value.
* `nob_data()` now supports dataflows without a `FREQ` dimension.
* `onb_data()` and `onb_frequency()` can now combine series with different attributes.
* `onb_metadata()` no longer fails for series whose metadata lists a single release.
* `onb_toc()` now matches each description to the correct element.
* `srb_data()` no longer makes a second request when only `end_date` is supplied.
* `srb_series("groups")` now flattens nested groups without error.

# bbk 0.12.0

* `bcb_data()`, `bcb_currencies()`, `bcb_fx_rates()`, `bcb_expectations()`, `bcb_inflation()`, `bcb_selic()`, and `bcb_top5()` add support for Banco Central do Brasil (BCB) data, covering SGS series, currency lists and exchange rates, and Focus survey market expectations.
* `banxico_data()` and `banxico_metadata()` add support for the Banco de México (Banxico) SIE API, using an API key from `BANXICO_KEY`.
* `nbp_fx_rates()` and `nbp_gold()` now build the request path with the correct dates instead of integer day counts when `start_date`/`end_date` are supplied.

# bbk 0.11.0

## New features

* `bdf_dimension()` returns the dimension structure for a given Banque de France dataset.
* `cnb_czeonia()` returns the CZEONIA overnight reference rate from the Czech National Bank (CNB).
* `cnb_data()`, `cnb_indicators()`, `cnb_dimension()`, `cnb_tree()`, and `cnb_snapshots()` add support for the Czech National Bank (CNB) ARAD database, using an API key from `CNB_ARAD_KEY`.
* `cnb_fx_other_rates()` returns the Czech National Bank (CNB) monthly exchange rates for other (less commonly traded) currencies.
* `cnb_fx_rates()` and `cnb_pribor()` add support for Czech National Bank (CNB) exchange rate fixings and PRIBOR reference rates.
* `snb_metadata()` returns cube-level metadata (title, frequency, source, publication date) from the SNB data portal.
* `snb_toc()` returns the publication topic tree from the SNB data portal.

## Bug fixes

* Data requests no longer abort when a series uses an unsupported frequency code; the code is kept and the date is returned unparsed.
* `bbk_data()` now returns the correct observations per series when querying multiple keys.
* `bdp_data()` now keeps missing observations as `NA` instead of returning an empty result.
* `bis_data()` and `ecb_data()` now keep dates and values aligned when a series has observations without a value.
* `boc_data()` now applies `start_date` and `end_date` when fetching a group, which were previously ignored.
* `boj_data()` no longer errors when a series omits both the English and Japanese translations of its name or unit.
* `onb_data()` no longer errors and returns an empty table when a series has no observations in the requested period.

# bbk 0.10.0

* `bbk_data()`, `bis_data()`, and `bdp_data()` gained an `updated_after` argument for incremental retrieval of revised observations, matching the existing parameter on `ecb_data()`. All four now accept a `Date`, `POSIXct`, or ISO 8601 string.
* `bis_data()` now requests the SDMX generic data format explicitly, fixing a silent regression where the BIS endpoint started returning structure-specific data and the parser produced zero rows.
* Support for Banco de Portugal (BdP) data.
* Support for Bank of Japan (BoJ) data.
* Support for National Bank of Poland (NBP) exchange rates and gold prices.

# bbk 0.9.0

* Add optional caching of API responses via `options(bbk.cache = TRUE)`. Cached
  responses are stored for 1 day by default and can be customized with
  `options(bbk.cache_max_age = seconds)`. Use `bbk_cache_dir()` to find the cache
  location and `bbk_cache_clear()` to clear it.
* Support for Bank for International Settlements (BIS) data.
* Support for Norges Bank (NoB) data.
* `boc_data()` now returns a `value` column instead of `rate` for consistency with other data functions.
* `bde_latest()` returns the most recently published value for one or more BdE series.
* `bbk_dimension()` returns the dimension structure for a given Bundesbank dataflow.
* `bis_dimension()` returns the dimension structure for a given BIS dataflow.
* `ecb_data()` gains an `updated_after` parameter to retrieve only observations updated after a given timestamp.
* `ecb_dimension()` returns the dimension structure for a given ECB dataflow.
* `nob_dimension()` returns the dimension structure for a given Norges Bank dataflow.
* `snb_dimension()` returns the dimension structure for a given SNB cube.
* `srb_calendar()` returns Swedish banking calendar day information.
* `srb_cross_rates()` computes cross exchange rates between two Riksbank currency series.
* Support for Sveriges Riksbank (SRb) data.

# bbk 0.8.0

* Add missing data in `bbk_series()`.
* Support for exchange rates from the Bank of Canada (BoC).
* Support for Bank of Canada (BoC) data.

# bbk 0.7.0

* Switch to checkmate for input validation.
* Documentation improvements.
* Support for Bank of England (BoE) data.
* Support for Banque de France (BdF) data.
* Support for Banco de España (BdE) data.
* Support for Österreichische Nationalbank (OeNB) data.

# bbk 0.6.0

* Migration to data.table package. Internal data manipulation is now done using
  data.table and all functions return data.table objects.
* Support for Swiss National Bank (SNB) data.

# bbk 0.5.0

* New function `ecb_euro_rates()` to get euro foreign exchange reference rates
  from the European Central Bank (ECB).

# bbk 0.4.0

* Support for European Central Bank (ECB) data.

# bbk 0.3.0

* Prefix in function name has changed from `bb_` to `bbk_`.
* Allow multiple keys in `bbk_data()`.
* Dynamically parse column names in `bbk_data()`.
* Support for `/data/flowRef` endpoint.

# bbk 0.2.0

* Remove missing rows in `bb_series()`.
* Better title and unit parsing for `bb_series()`.

# bbk 0.1.0

* Initial CRAN submission.
