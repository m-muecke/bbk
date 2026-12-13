# Fetch Banco Central de la República Argentina (BCRA) data

Retrieve time series data from the monetary statistics API of the Banco
Central de la República Argentina.

## Usage

``` r
bcra_data(key, start_date = NULL, end_date = NULL)
```

## Source

<https://www.bcra.gob.ar/en/central-bank-api-catalog/>

## Arguments

- key:

  ([`integer()`](https://rdrr.io/r/base/integer.html))  
  The series IDs to query (e.g., `1` for the international reserves).
  See
  [`bcra_series()`](https://m-muecke.github.io/bbk/reference/bcra_series.md)
  for the available series.

- start_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  Start date of the data (e.g., `"2024-01-01"`). If `NULL`, all
  available data is returned. Default `NULL`.

- end_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  End date of the data, in the same format as `start_date`. If `NULL`,
  data up to the latest available date is returned. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested data.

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
[`cnb_fx_forwards()`](https://m-muecke.github.io/bbk/reference/cnb_fx_forwards.md),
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
# fetch the international reserves
bcra_data(1, start_date = "2024-01-01", end_date = "2024-01-31")
#>           date   key value
#>         <Date> <int> <num>
#>  1: 2024-01-02     1 23470
#>  2: 2024-01-03     1 23677
#>  3: 2024-01-04     1 23835
#>  4: 2024-01-05     1 24119
#>  5: 2024-01-08     1 23233
#>  6: 2024-01-09     1 23286
#>  7: 2024-01-10     1 23411
#>  8: 2024-01-11     1 23571
#>  9: 2024-01-12     1 23980
#> 10: 2024-01-15     1 24001
#> 11: 2024-01-16     1 23972
#> 12: 2024-01-17     1 24167
#> 13: 2024-01-18     1 24300
#> 14: 2024-01-19     1 24427
#> 15: 2024-01-22     1 24488
#> 16: 2024-01-23     1 24675
#> 17: 2024-01-24     1 24848
#> 18: 2024-01-25     1 24859
#> 19: 2024-01-26     1 25007
#> 20: 2024-01-29     1 25158
#> 21: 2024-01-30     1 25105
#> 22: 2024-01-31     1 27642
#>           date   key value
#>         <Date> <int> <num>

# fetch the reserves and the retail exchange rate
bcra_data(c(1, 4), start_date = "2024-01-01", end_date = "2024-01-31")
#>           date   key    value
#>         <Date> <int>    <num>
#>  1: 2024-01-02     1 23470.00
#>  2: 2024-01-03     1 23677.00
#>  3: 2024-01-04     1 23835.00
#>  4: 2024-01-05     1 24119.00
#>  5: 2024-01-08     1 23233.00
#>  6: 2024-01-09     1 23286.00
#>  7: 2024-01-10     1 23411.00
#>  8: 2024-01-11     1 23571.00
#>  9: 2024-01-12     1 23980.00
#> 10: 2024-01-15     1 24001.00
#> 11: 2024-01-16     1 23972.00
#> 12: 2024-01-17     1 24167.00
#> 13: 2024-01-18     1 24300.00
#> 14: 2024-01-19     1 24427.00
#> 15: 2024-01-22     1 24488.00
#> 16: 2024-01-23     1 24675.00
#> 17: 2024-01-24     1 24848.00
#> 18: 2024-01-25     1 24859.00
#> 19: 2024-01-26     1 25007.00
#> 20: 2024-01-29     1 25158.00
#> 21: 2024-01-30     1 25105.00
#> 22: 2024-01-31     1 27642.00
#> 23: 2024-01-02     4   851.25
#> 24: 2024-01-03     4   852.69
#> 25: 2024-01-04     4   853.15
#> 26: 2024-01-05     4   852.99
#> 27: 2024-01-08     4   857.62
#> 28: 2024-01-09     4   859.00
#> 29: 2024-01-10     4   857.87
#> 30: 2024-01-11     4   860.49
#> 31: 2024-01-12     4   860.65
#> 32: 2024-01-15     4   863.62
#> 33: 2024-01-16     4   864.65
#> 34: 2024-01-17     4   865.65
#> 35: 2024-01-18     4   866.51
#> 36: 2024-01-19     4   868.80
#> 37: 2024-01-22     4   868.15
#> 38: 2024-01-23     4   869.92
#> 39: 2024-01-24     4   870.63
#> 40: 2024-01-25     4   870.05
#> 41: 2024-01-26     4   871.96
#> 42: 2024-01-29     4   873.50
#> 43: 2024-01-30     4   875.12
#> 44: 2024-01-31     4   872.89
#>           date   key    value
#>         <Date> <int>    <num>
# }
```
