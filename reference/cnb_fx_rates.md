# Fetch Czech National Bank (CNB) exchange rates

Retrieve the central bank exchange rate fixing (Czech koruna against
foreign currencies) from the CNB API.

## Usage

``` r
cnb_fx_rates(date = NULL, year = NULL, lang = "EN")
```

## Source

<https://api.cnb.cz/cnbapi/swagger-ui.html>

## Arguments

- date:

  (`character(1)` \| `Date(1)` \| `NULL`)  
  The date to query, returning rates for all currencies on that day. If
  `NULL`, the latest available fixing is returned. Mutually exclusive
  with `year`. Default `NULL`.

- year:

  (`integer(1)` \| `NULL`)  
  A calendar year, returning rates for all currencies on every working
  day of that year. Mutually exclusive with `date`. Default `NULL`.

- lang:

  (`character(1)`)  
  Language for the country and currency names, either `"EN"` or `"CZ"`.
  With `year`, the names are taken from the first and last fixings of
  that year. Default `"EN"`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested exchange rates. The `rate` is the amount of Czech
koruna per `amount` units of the foreign currency.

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
[`cnb_fx_forwards()`](https://m-muecke.github.io/bbk/reference/cnb_fx_forwards.md),
[`cnb_fx_other_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_other_rates.md),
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
# latest fixing for all currencies
cnb_fx_rates()
#>           date currency_code   currency        country amount   rate
#>         <Date>        <char>     <char>         <char>  <int>  <num>
#>  1: 2026-12-11           AUD     dollar      Australia      1 14.793
#>  2: 2026-12-11           BRL       real         Brazil      1  3.948
#>  3: 2026-12-11           CAD     dollar         Canada      1 15.779
#>  4: 2026-12-11           CNY   renminbi          China      1  3.390
#>  5: 2026-12-11           DKK      krone        Denmark      1  3.277
#>  6: 2026-12-11           EUR       euro            EMU      1 24.495
#>  7: 2026-12-11           HKD     dollar       Hongkong      1  2.891
#>  8: 2026-12-11           HUF     forint        Hungary    100  6.651
#>  9: 2026-12-11           ISK      krona        Iceland    100 17.906
#> 10: 2026-12-11           XDR        SDR            IMF      1 30.292
#> 11: 2026-12-11           INR      rupee          India    100 24.503
#> 12: 2026-12-11           IDR     rupiah      Indonesia   1000  1.231
#> 13: 2026-12-11           ILS new shekel         Israel      1  6.814
#> 14: 2026-12-11           JPY        yen          Japan    100 14.048
#> 15: 2026-12-11           MYR    ringgit       Malaysia      1  5.427
#> 16: 2026-12-11           MXN       peso         Mexico      1  1.138
#> 17: 2026-12-11           NZD     dollar    New Zealand      1 12.206
#> 18: 2026-12-11           NOK      krone         Norway      1  2.282
#> 19: 2026-12-11           PHP       peso    Philippines    100 35.364
#> 20: 2026-12-11           PLN      zloty         Poland      1  5.483
#> 21: 2026-12-11           RON        leu        Romania      1  4.578
#> 22: 2026-12-11           SGD     dollar      Singapore      1 17.470
#> 23: 2026-12-11           ZAR       rand   South Africa      1  1.296
#> 24: 2026-12-11           KRW        won    South Korea    100  1.709
#> 25: 2026-12-11           SEK      krona         Sweden      1  2.172
#> 26: 2026-12-11           CHF      franc    Switzerland      1 26.344
#> 27: 2026-12-11           THB       baht       Thailand    100 66.695
#> 28: 2026-12-11           TRY       lira         Turkey    100 44.226
#> 29: 2026-12-11           GBP      pound United Kingdom      1 29.336
#> 30: 2026-12-11           USD     dollar            USA      1 22.647
#>           date currency_code   currency        country amount   rate
#>         <Date>        <char>     <char>         <char>  <int>  <num>

# all fixings for a given year
cnb_fx_rates(year = 2024L)
#>             date currency_code currency      country amount   rate
#>           <Date>        <char>   <char>       <char>  <int>  <num>
#>    1: 2024-01-02           AUD   dollar    Australia      1 15.278
#>    2: 2024-01-02           BGN      lev     Bulgaria      1 12.621
#>    3: 2024-01-02           BRL     real       Brazil      1  4.609
#>    4: 2024-01-02           CAD   dollar       Canada      1 16.938
#>    5: 2024-01-02           CHF    franc  Switzerland      1 26.524
#>   ---                                                             
#> 7808: 2024-12-31           THB     baht     Thailand    100 70.618
#> 7809: 2024-12-31           TRY     lira       Turkey    100 68.539
#> 7810: 2024-12-31           USD   dollar          USA      1 24.237
#> 7811: 2024-12-31           XDR      SDR          IMF      1 31.609
#> 7812: 2024-12-31           ZAR     rand South Africa      1  1.284
# }
```
