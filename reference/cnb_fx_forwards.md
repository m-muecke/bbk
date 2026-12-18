# Fetch Czech National Bank (CNB) forward exchange rates

Retrieve the forward points of the Czech koruna against the euro and the
US dollar from the CNB API.

## Usage

``` r
cnb_fx_forwards(date = NULL, year = NULL)
```

## Source

<https://api.cnb.cz/cnbapi/swagger-ui.html>

## Arguments

- date:

  (`character(1)` \| `Date(1)` \| `NULL`)  
  The date to query. If `NULL`, the latest available rates are returned.
  Mutually exclusive with `year`. Default `NULL`.

- year:

  (`integer(1)` \| `NULL`)  
  A calendar year, returning rates for every working day of that year.
  Mutually exclusive with `date`. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested forward points. The `currency_pair` column holds the
pair (e.g. `"EUR_TO_CZK"`) and `maturity` the maturity of the forward
(e.g. `"THREE_MONTH"`).

## See also

Other data:
[`banxico_data()`](https://m-muecke.github.io/bbk/reference/banxico_data.md),
[`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
[`bbk_series()`](https://m-muecke.github.io/bbk/reference/bbk_series.md),
[`bcb_data()`](https://m-muecke.github.io/bbk/reference/bcb_data.md),
[`bcb_expectations()`](https://m-muecke.github.io/bbk/reference/bcb_expectations.md),
[`bcb_fx_rates()`](https://m-muecke.github.io/bbk/reference/bcb_fx_rates.md),
[`bcb_inflation()`](https://m-muecke.github.io/bbk/reference/bcb_inflation.md),
[`bcb_selic()`](https://m-muecke.github.io/bbk/reference/bcb_selic.md),
[`bcb_top5()`](https://m-muecke.github.io/bbk/reference/bcb_top5.md),
[`bcra_data()`](https://m-muecke.github.io/bbk/reference/bcra_data.md),
[`bcra_fx_rates()`](https://m-muecke.github.io/bbk/reference/bcra_fx_rates.md),
[`bde_data()`](https://m-muecke.github.io/bbk/reference/bde_data.md),
[`bde_latest()`](https://m-muecke.github.io/bbk/reference/bde_latest.md),
[`bdf_codelist()`](https://m-muecke.github.io/bbk/reference/bdf_codelist.md),
[`bdf_data()`](https://m-muecke.github.io/bbk/reference/bdf_data.md),
[`bdf_dataset()`](https://m-muecke.github.io/bbk/reference/bdf_dataset.md),
[`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md),
[`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
[`boc_data()`](https://m-muecke.github.io/bbk/reference/boc_data.md),
[`boe_data()`](https://m-muecke.github.io/bbk/reference/boe_data.md),
[`boi_data()`](https://m-muecke.github.io/bbk/reference/boi_data.md),
[`boj_data()`](https://m-muecke.github.io/bbk/reference/boj_data.md),
[`cnb_czeonia()`](https://m-muecke.github.io/bbk/reference/cnb_czeonia.md),
[`cnb_data()`](https://m-muecke.github.io/bbk/reference/cnb_data.md),
[`cnb_fx_averages()`](https://m-muecke.github.io/bbk/reference/cnb_fx_averages.md),
[`cnb_fx_other_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_other_rates.md),
[`cnb_fx_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_rates.md),
[`cnb_omo()`](https://m-muecke.github.io/bbk/reference/cnb_omo.md),
[`cnb_pribor()`](https://m-muecke.github.io/bbk/reference/cnb_pribor.md),
[`cnb_skd()`](https://m-muecke.github.io/bbk/reference/cnb_skd.md),
[`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md),
[`nbb_data()`](https://m-muecke.github.io/bbk/reference/nbb_data.md),
[`nbp_fx_rates()`](https://m-muecke.github.io/bbk/reference/nbp_fx_rates.md),
[`nbp_gold()`](https://m-muecke.github.io/bbk/reference/nbp_gold.md),
[`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md),
[`nyfed_rates()`](https://m-muecke.github.io/bbk/reference/nyfed_rates.md),
[`nyfed_repo()`](https://m-muecke.github.io/bbk/reference/nyfed_repo.md),
[`nyfed_soma()`](https://m-muecke.github.io/bbk/reference/nyfed_soma.md),
[`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md),
[`sarb_data()`](https://m-muecke.github.io/bbk/reference/sarb_data.md),
[`sarb_indicators()`](https://m-muecke.github.io/bbk/reference/sarb_indicators.md),
[`sarb_rates()`](https://m-muecke.github.io/bbk/reference/sarb_rates.md),
[`sarb_release_data()`](https://m-muecke.github.io/bbk/reference/sarb_release_data.md),
[`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md),
[`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
[`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
[`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md),
[`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)

## Examples

``` r
# \donttest{
# latest forward points
cnb_fx_forwards()
#>          date currency_pair    maturity forward_points
#>        <Date>        <char>      <char>          <num>
#> 1: 2026-12-17    EUR_TO_CZK THREE_MONTH          66.50
#> 2: 2026-12-17    EUR_TO_CZK   SIX_MONTH         110.95
#> 3: 2026-12-17    USD_TO_CZK THREE_MONTH         -40.75
#> 4: 2026-12-17    USD_TO_CZK   SIX_MONTH         -86.00

# all forward points for a given year
cnb_fx_forwards(year = 2024L)
#>             date currency_pair    maturity forward_points
#>           <Date>        <char>      <char>          <num>
#>    1: 2024-01-02    EUR_TO_CZK THREE_MONTH         147.58
#>    2: 2024-01-02    EUR_TO_CZK   SIX_MONTH         258.32
#>    3: 2024-01-02    USD_TO_CZK THREE_MONTH          50.65
#>    4: 2024-01-02    USD_TO_CZK   SIX_MONTH          62.20
#>    5: 2024-01-03    EUR_TO_CZK THREE_MONTH         148.80
#>   ---                                                    
#> 1004: 2024-12-30    USD_TO_CZK   SIX_MONTH         -97.00
#> 1005: 2024-12-31    EUR_TO_CZK THREE_MONTH          66.27
#> 1006: 2024-12-31    EUR_TO_CZK   SIX_MONTH         107.48
#> 1007: 2024-12-31    USD_TO_CZK THREE_MONTH         -38.88
#> 1008: 2024-12-31    USD_TO_CZK   SIX_MONTH         -92.60
# }
```
