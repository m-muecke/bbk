# Fetch Czech National Bank (CNB) ARAD indicators

Retrieve the available indicators and their attributes from the CNB ARAD
database. Use this to discover indicator identifiers for
[`cnb_data()`](https://m-muecke.github.io/bbk/reference/cnb_data.md).

## Usage

``` r
cnb_indicators(
  indicator_id = NULL,
  set_id = NULL,
  base_id = NULL,
  selection_id = NULL,
  lang = "en",
  api_key = cnb_arad_key()
)
```

## Source

<https://www.cnb.cz/docs/arad20/dokumentace/arad_rest_api_cs.pdf>

## Arguments

- indicator_id:

  ([`character()`](https://rdrr.io/r/base/character.html) \| `NULL`)  
  One or more indicator identifiers to retrieve (e.g. `"SMV5M603"`).
  Exactly one of `indicator_id`, `set_id`, `base_id`, or `selection_id`
  must be provided.

- set_id:

  (`character(1)` \| `NULL`)  
  A set ("sestava") identifier, returning all of its indicators.

- base_id:

  (`character(1)` \| `NULL`)  
  A base identifier, returning all of its indicators.

- selection_id:

  (`character(1)` \| `NULL`)  
  The identifier of a named selection ("My selections") created in your
  ARAD account.

- lang:

  (`character(1)`)  
  Language for the textual attributes, either `"en"` or `"cs"`. Default
  `"en"`.

- api_key:

  (`character(1)`)  
  API key to use for the request. Defaults to the value returned by
  `cnb_arad_key()`, which reads from the `CNB_ARAD_KEY` environment
  variable.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with one row per indicator and columns including `indicator_id`,
`indicator_name`, `frequency_code`, `frequency_name`, `unit_mult_code`,
`unit_mult_name`, and `unit`.

## See also

Other metadata:
[`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md),
[`bbk_dimension()`](https://m-muecke.github.io/bbk/reference/bbk_dimension.md),
[`bbk_metadata()`](https://m-muecke.github.io/bbk/reference/bbk_metadata.md),
[`bcb_currencies()`](https://m-muecke.github.io/bbk/reference/bcb_currencies.md),
[`bcra_currencies()`](https://m-muecke.github.io/bbk/reference/bcra_currencies.md),
[`bcra_series()`](https://m-muecke.github.io/bbk/reference/bcra_series.md),
[`bdf_dimension()`](https://m-muecke.github.io/bbk/reference/bdf_dimension.md),
[`bdp_dataset()`](https://m-muecke.github.io/bbk/reference/bdp_dataset.md),
[`bdp_dimension()`](https://m-muecke.github.io/bbk/reference/bdp_dimension.md),
[`bdp_domain()`](https://m-muecke.github.io/bbk/reference/bdp_domain.md),
[`bdp_series()`](https://m-muecke.github.io/bbk/reference/bdp_series.md),
[`bis_dimension()`](https://m-muecke.github.io/bbk/reference/bis_dimension.md),
[`bis_metadata()`](https://m-muecke.github.io/bbk/reference/bis_metadata.md),
[`boi_dimension()`](https://m-muecke.github.io/bbk/reference/boi_dimension.md),
[`boi_metadata()`](https://m-muecke.github.io/bbk/reference/boi_metadata.md),
[`boj_metadata()`](https://m-muecke.github.io/bbk/reference/boj_metadata.md),
[`cnb_dimension()`](https://m-muecke.github.io/bbk/reference/cnb_dimension.md),
[`cnb_snapshots()`](https://m-muecke.github.io/bbk/reference/cnb_snapshots.md),
[`cnb_tree()`](https://m-muecke.github.io/bbk/reference/cnb_tree.md),
[`ecb_dimension()`](https://m-muecke.github.io/bbk/reference/ecb_dimension.md),
[`ecb_metadata()`](https://m-muecke.github.io/bbk/reference/ecb_metadata.md),
[`nbb_dimension()`](https://m-muecke.github.io/bbk/reference/nbb_dimension.md),
[`nbb_metadata()`](https://m-muecke.github.io/bbk/reference/nbb_metadata.md),
[`nob_dimension()`](https://m-muecke.github.io/bbk/reference/nob_dimension.md),
[`nob_metadata()`](https://m-muecke.github.io/bbk/reference/nob_metadata.md),
[`onb_dimension()`](https://m-muecke.github.io/bbk/reference/onb_dimension.md),
[`onb_frequency()`](https://m-muecke.github.io/bbk/reference/onb_frequency.md),
[`onb_hierarchy()`](https://m-muecke.github.io/bbk/reference/onb_hierarchy.md),
[`onb_metadata()`](https://m-muecke.github.io/bbk/reference/onb_metadata.md),
[`onb_toc()`](https://m-muecke.github.io/bbk/reference/onb_toc.md),
[`sarb_releases()`](https://m-muecke.github.io/bbk/reference/sarb_releases.md),
[`snb_dimension()`](https://m-muecke.github.io/bbk/reference/snb_dimension.md),
[`snb_metadata()`](https://m-muecke.github.io/bbk/reference/snb_metadata.md),
[`snb_toc()`](https://m-muecke.github.io/bbk/reference/snb_toc.md),
[`srb_calendar()`](https://m-muecke.github.io/bbk/reference/srb_calendar.md),
[`srb_series()`](https://m-muecke.github.io/bbk/reference/srb_series.md)

## Examples

``` r
if (FALSE) { # \dontrun{
cnb_indicators(set_id = "1058")
} # }
```
