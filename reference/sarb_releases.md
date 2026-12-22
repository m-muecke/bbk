# Fetch South African Reserve Bank (SARB) releases

Retrieve the data sets of the monthly release of selected data from the
South African Reserve Bank web API, such as money and banking,
international economic data, and credit aggregates.

## Usage

``` r
sarb_releases()
```

## Source

<https://custom.resbank.co.za/SarbWebApi/swagger/index.html>

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with one row per data set. The `type` column holds the code that
[`sarb_release_data()`](https://m-muecke.github.io/bbk/reference/sarb_release_data.md)
accepts, `date` the latest period covered, and `updated` the date of the
latest release.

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
[`snb_dimension()`](https://m-muecke.github.io/bbk/reference/snb_dimension.md),
[`snb_metadata()`](https://m-muecke.github.io/bbk/reference/snb_metadata.md),
[`snb_toc()`](https://m-muecke.github.io/bbk/reference/snb_toc.md),
[`srb_calendar()`](https://m-muecke.github.io/bbk/reference/srb_calendar.md),
[`srb_series()`](https://m-muecke.github.io/bbk/reference/srb_series.md)

## Examples

``` r
# \donttest{
sarb_releases()
#>       type                                     title       date    updated
#>     <char>                                    <char>     <Date>     <Date>
#>  1:  MRDMA                         Money and banking 2026-10-31 2026-12-07
#>  2:  MRDBM                    Banks and mutual banks 2026-10-31 2026-11-30
#>  3:  MRDIE               International economic data 2026-10-31 2026-12-07
#>  4:  MRDFG               National government finance 2026-10-31 2026-11-30
#>  5:  MRDCM                            Capital market 2026-10-31 2026-11-28
#>  6:  MRDEI Economic indicators (seasonally adjusted) 2026-12-31 2026-12-22
#>  7:  MRGMA                  Money and banking graphs 2026-10-31 2026-12-15
#>  8:  MRGIE        International economic data graphs 2026-10-31 2026-12-03
#>  9:  MRGCM                     Capital market graphs 2026-10-31 2026-11-28
#> 10:  MRGFG        National government finance graphs 2026-10-31 2026-11-30
#> 11:  MRGEI                Economic indicators graphs 2026-12-31 2026-12-22
#> 12: CDACSQ                 Credit detail (Quarterly) 2026-09-30 2026-10-29
#> 13: CDACSM                   Credit detail (Monthly) 2026-10-31 2026-11-30
#> 14:  CDASA     Seasonally adjusted credit aggregates 2026-10-31 2026-11-30
#> 15:  CDADS                            Deposit detail 2026-10-31 2026-11-30
#> 16:  CDACA                            Securitisation 2026-10-31 2026-11-30
#> 17: CDACM3               Counterparts of M3 (levels) 2026-10-31 2026-11-30
# }
```
