# Fetch Czech National Bank (CNB) average exchange rates

Retrieve the monthly, cumulative, or quarterly averages of the central
bank exchange rate fixing from the CNB API.

## Usage

``` r
cnb_fx_averages(type = "monthly", currency = NULL, year = NULL)
```

## Source

<https://api.cnb.cz/cnbapi/swagger-ui.html>

## Arguments

- type:

  (`character(1)`)  
  The averages to query. One of `"monthly"`, `"cumulative"` for the
  averages from January up to each month of the year, or `"quarterly"`.
  Default `"monthly"`.

- currency:

  (`character(1)` \| `NULL`)  
  ISO 4217 currency code (e.g. `"EUR"`), returning the averages of that
  currency for all years. Mutually exclusive with `year`. Default
  `NULL`.

- year:

  (`integer(1)` \| `NULL`)  
  A calendar year, returning the averages of all currencies in that
  year. Mutually exclusive with `currency`. If both are `NULL`, the
  current year is returned. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested averages. The `rate` is the average amount of Czech
koruna per `amount` units of the foreign currency over the `period`. The
`date` is the first day of the month or quarter, or of the last month of
a cumulative period.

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
# monthly averages of all currencies in a given year
cnb_fx_averages(year = 2024L)
#>            date period currency_code amount   rate
#>          <Date> <char>        <char>  <int>  <num>
#>   1: 2024-01-01    JAN           AUD      1 15.052
#>   2: 2024-02-01    FEB           AUD      1 15.262
#>   3: 2024-03-01    MAR           AUD      1 15.248
#>   4: 2024-04-01    APR           AUD      1 15.348
#>   5: 2024-05-01    MAY           AUD      1 15.204
#>  ---                                              
#> 368: 2024-08-01    AUG           ZAR      1  1.268
#> 369: 2024-09-01    SEP           ZAR      1  1.283
#> 370: 2024-10-01    OCT           ZAR      1  1.320
#> 371: 2024-11-01    NOV           ZAR      1  1.328
#> 372: 2024-12-01    DEC           ZAR      1  1.320

# quarterly averages of the euro
cnb_fx_averages("quarterly", currency = "EUR")
#>            date     period currency_code amount   rate
#>          <Date>     <char>        <char>  <int>  <num>
#>   1: 1999-01-01 JAN_TO_MAR           EUR      1 37.156
#>   2: 1999-04-01 APR_TO_JUN           EUR      1 37.607
#>   3: 1999-07-01 JUL_TO_SEP           EUR      1 36.428
#>   4: 1999-10-01 OCT_TO_DEC           EUR      1 36.340
#>   5: 2000-01-01 JAN_TO_MAR           EUR      1 35.771
#>  ---                                                  
#> 107: 2025-07-01 JUL_TO_SEP           EUR      1 24.498
#> 108: 2025-10-01 OCT_TO_DEC           EUR      1 24.273
#> 109: 2026-01-01 JAN_TO_MAR           EUR      1 24.328
#> 110: 2026-04-01 APR_TO_JUN           EUR      1 24.298
#> 111: 2026-07-01 JUL_TO_SEP           EUR      1 24.227
# }
```
