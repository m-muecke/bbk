# Fetch Swiss National Bank (SNB) data

Retrieve time series data from the SNB data portal.

## Usage

``` r
snb_data(key, start_date = NULL, end_date = NULL, lang = "en")
```

## Source

<https://data.snb.ch/en>

## Arguments

- key:

  (`character(1)`)  
  The series key to query.

- start_date:

  (`character(1)` \| `Date(1)` \| `NULL`)  
  Start date of the data.

- end_date:

  (`character(1)` \| `Date(1)` \| `NULL`)  
  End date of the data.

- lang:

  (`character(1)`)  
  Language to query, either `"en"` or `"de"`. Default `"en"`.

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
[`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
[`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
[`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md),
[`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)

## Examples

``` r
# \donttest{
snb_data("rendopar")
#>              date                  key   value   freq duration  scale overview
#>            <Date>               <char>   <num> <char>   <char> <char>   <char>
#>     1: 1988-01-04 EPB@SNB.rendopar{b0} 4.38600  daily      P1D   <NA>       B0
#>     2: 1988-01-11 EPB@SNB.rendopar{b0} 4.41300  daily      P1D   <NA>       B0
#>     3: 1988-01-18 EPB@SNB.rendopar{b0} 4.53000  daily      P1D   <NA>       B0
#>     4: 1988-01-25 EPB@SNB.rendopar{b0} 4.39100  daily      P1D   <NA>       B0
#>     5: 1988-01-29 EPB@SNB.rendopar{b0} 4.46200  daily      P1D   <NA>       B0
#>    ---                                                                        
#> 45200: 2025-07-25 EPB@SNB.rendopar{t2} 7.82040  daily      P1D   <NA>       T2
#> 45201: 2025-07-28 EPB@SNB.rendopar{t2} 6.86801  daily      P1D   <NA>       T2
#> 45202: 2025-07-29 EPB@SNB.rendopar{t2} 7.73035  daily      P1D   <NA>       T2
#> 45203: 2025-07-30 EPB@SNB.rendopar{t2} 7.76348  daily      P1D   <NA>       T2
#> 45204: 2025-07-31 EPB@SNB.rendopar{t2} 8.23272  daily      P1D   <NA>       T2

# or filter for date range
snb_data("rendopar", "2020-01-01", "2020-12-31")
#>             date                  key       value   freq duration  scale
#>           <Date>               <char>       <num> <char>   <char> <char>
#>    1: 2020-01-03 EPB@SNB.rendopar{b0} -0.05609740  daily      P1D   <NA>
#>    2: 2020-01-06 EPB@SNB.rendopar{b0} -0.07934420  daily      P1D   <NA>
#>    3: 2020-01-07 EPB@SNB.rendopar{b0} -0.08029920  daily      P1D   <NA>
#>    4: 2020-01-08 EPB@SNB.rendopar{b0} -0.06849460  daily      P1D   <NA>
#>    5: 2020-01-09 EPB@SNB.rendopar{b0} -0.00365518  daily      P1D   <NA>
#>   ---                                                                   
#> 1508: 2020-12-22 EPB@SNB.rendopar{t2}  0.82619600  daily      P1D   <NA>
#> 1509: 2020-12-23 EPB@SNB.rendopar{t2}  0.70066400  daily      P1D   <NA>
#> 1510: 2020-12-28 EPB@SNB.rendopar{t2}  0.82467200  daily      P1D   <NA>
#> 1511: 2020-12-29 EPB@SNB.rendopar{t2}  0.84958800  daily      P1D   <NA>
#> 1512: 2020-12-30 EPB@SNB.rendopar{t2}  0.88701000  daily      P1D   <NA>
#>       overview
#>         <char>
#>    1:       B0
#>    2:       B0
#>    3:       B0
#>    4:       B0
#>    5:       B0
#>   ---         
#> 1508:       T2
#> 1509:       T2
#> 1510:       T2
#> 1511:       T2
#> 1512:       T2
# }
```
