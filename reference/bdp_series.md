# Fetch Banco de Portugal (BdP) series metadata

Retrieve metadata for one or more series from the BPstat API. This is
useful to discover the `domain_id` and `dataset_id` needed for
[`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md).

## Usage

``` r
bdp_series(series_ids, lang = "en")
```

## Source

<https://bpstat.bportugal.pt/data/docs>

## Arguments

- series_ids:

  ([`integer()`](https://rdrr.io/r/base/integer.html))  
  One or more series IDs to look up.

- lang:

  (`character(1)`)  
  Language for labels, either `"en"` or `"pt"`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with series metadata including `domain_id` and `dataset_id`.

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
[`bis_dimension()`](https://m-muecke.github.io/bbk/reference/bis_dimension.md),
[`bis_metadata()`](https://m-muecke.github.io/bbk/reference/bis_metadata.md),
[`boi_dimension()`](https://m-muecke.github.io/bbk/reference/boi_dimension.md),
[`boi_metadata()`](https://m-muecke.github.io/bbk/reference/boi_metadata.md),
[`boj_metadata()`](https://m-muecke.github.io/bbk/reference/boj_metadata.md),
[`cnb_dimension()`](https://m-muecke.github.io/bbk/reference/cnb_dimension.md),
[`cnb_indicators()`](https://m-muecke.github.io/bbk/reference/cnb_indicators.md),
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
# \donttest{
bdp_series(12518356L)
#>          id                                          label
#>       <int>                                         <char>
#> 1: 12518356 GDP at market prices (current prices) - annual
#>                     short_label
#>                          <char>
#> 1: GDPmp PT A Current Prices M€
#>                                                                                               description
#>                                                                                                    <char>
#> 1: Gross domestic product (GDP) at market prices - annual values, at current prices, in millions of euros
#>                          dataset_id domain_id      obs_updated_at
#>                              <char>     <int>              <POSc>
#> 1: ce3e4e50cda325537eff729ef64037cd        54 2026-11-16 17:00:00
# }
```
