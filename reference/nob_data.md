# Fetch Norges Bank (NoB) data

Retrieve time series data from the Norges Bank SDMX Web Service.

## Usage

``` r
nob_data(
  flow,
  key = NULL,
  start_period = NULL,
  end_period = NULL,
  first_n = NULL,
  last_n = NULL
)
```

## Source

<https://www.norges-bank.no/en/topics/Statistics/open-data/>

## Arguments

- flow:

  (`character(1)`)  
  The dataflow to query. See
  [`nob_metadata()`](https://m-muecke.github.io/bbk/reference/nob_metadata.md)
  for available dataflows.

- key:

  (`character(1)` \| `NULL`)  
  The series key to query using dot-separated dimension values (e.g.,
  `"B.USD.NOK.SP"`). Use `+` for multiple values in one dimension (e.g.,
  `"B.USD+EUR.NOK.SP"`). If `NULL`, all data for the flow is returned.
  Default `NULL`.

- start_period:

  (`character(1)` \| `integer(1)` \| `NULL`)  
  Start date of the data (e.g., `"2024-01-01"` or `2024`). If `NULL`, no
  start date restriction is applied. Default `NULL`.

- end_period:

  (`character(1)` \| `integer(1)` \| `NULL`)  
  End date of the data, in the same format as start_period. If `NULL`,
  no end date restriction is applied. Default `NULL`.

- first_n:

  (`numeric(1)` \| `NULL`)  
  Number of observations to retrieve from the start of the series. If
  `NULL`, no restriction is applied. Default `NULL`.

- last_n:

  (`numeric(1)` \| `NULL`)  
  Number of observations to retrieve from the end of the series. If
  `NULL`, no restriction is applied. Default `NULL`.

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
# fetch USD/NOK exchange rate
nob_data("EXR", "B.USD.NOK.SP", last_n = 5L)
#>          date          key   value   freq base_cur quote_cur  tenor
#>        <Date>       <char>   <num> <char>   <char>    <char> <char>
#> 1: 2026-12-14 B.USD.NOK.SP 10.0144  daily      USD       NOK     SP
#> 2: 2026-12-15 B.USD.NOK.SP 10.1044  daily      USD       NOK     SP
#> 3: 2026-12-16 B.USD.NOK.SP 10.1238  daily      USD       NOK     SP
#> 4: 2026-12-17 B.USD.NOK.SP 10.0457  daily      USD       NOK     SP
#> 5: 2026-12-18 B.USD.NOK.SP  9.9963  daily      USD       NOK     SP

# fetch multiple exchange rates
nob_data("EXR", "B.USD+EUR+GBP.NOK.SP", start_period = "2024-01-01")
#>             date          key   value   freq base_cur quote_cur  tenor
#>           <Date>       <char>   <num> <char>   <char>    <char> <char>
#>    1: 2024-01-02 B.USD.NOK.SP 10.2971  daily      USD       NOK     SP
#>    2: 2024-01-03 B.USD.NOK.SP 10.3672  daily      USD       NOK     SP
#>    3: 2024-01-04 B.USD.NOK.SP 10.3027  daily      USD       NOK     SP
#>    4: 2024-01-05 B.USD.NOK.SP 10.3553  daily      USD       NOK     SP
#>    5: 2024-01-08 B.USD.NOK.SP 10.3800  daily      USD       NOK     SP
#>   ---                                                                 
#> 2237: 2026-12-14 B.EUR.NOK.SP 10.7695  daily      EUR       NOK     SP
#> 2238: 2026-12-15 B.EUR.NOK.SP 10.8450  daily      EUR       NOK     SP
#> 2239: 2026-12-16 B.EUR.NOK.SP 10.8365  daily      EUR       NOK     SP
#> 2240: 2026-12-17 B.EUR.NOK.SP 10.7600  daily      EUR       NOK     SP
#> 2241: 2026-12-18 B.EUR.NOK.SP 10.7000  daily      EUR       NOK     SP

# fetch policy rate
nob_data("IR", last_n = 5L)
#>           date         key value    freq instrument_type  tenor unit_measure
#>         <Date>      <char> <num>  <char>          <char> <char>       <char>
#>  1: 2021-01-01 A.KPRA.SD.R  0.08  annual            KPRA     SD            R
#>  2: 2022-01-01 A.KPRA.SD.R  1.33  annual            KPRA     SD            R
#>  3: 2023-01-01 A.KPRA.SD.R  3.54  annual            KPRA     SD            R
#>  4: 2024-01-01 A.KPRA.SD.R  4.50  annual            KPRA     SD            R
#>  5: 2025-01-01 A.KPRA.SD.R  4.29  annual            KPRA     SD            R
#>  6: 2026-12-11 B.KPRA.OL.R  5.50   daily            KPRA     OL            R
#>  7: 2026-12-14 B.KPRA.OL.R  5.50   daily            KPRA     OL            R
#>  8: 2026-12-15 B.KPRA.OL.R  5.50   daily            KPRA     OL            R
#>  9: 2026-12-16 B.KPRA.OL.R  5.50   daily            KPRA     OL            R
#> 10: 2026-12-17 B.KPRA.OL.R  5.50   daily            KPRA     OL            R
#> 11: 2026-12-11 B.KPRA.SD.R  4.50   daily            KPRA     SD            R
#> 12: 2026-12-14 B.KPRA.SD.R  4.50   daily            KPRA     SD            R
#> 13: 2026-12-15 B.KPRA.SD.R  4.50   daily            KPRA     SD            R
#> 14: 2026-12-16 B.KPRA.SD.R  4.50   daily            KPRA     SD            R
#> 15: 2026-12-17 B.KPRA.SD.R  4.50   daily            KPRA     SD            R
#> 16: 2026-12-11 B.KPRA.RR.R  3.50   daily            KPRA     RR            R
#> 17: 2026-12-14 B.KPRA.RR.R  3.50   daily            KPRA     RR            R
#> 18: 2026-12-15 B.KPRA.RR.R  3.50   daily            KPRA     RR            R
#> 19: 2026-12-16 B.KPRA.RR.R  3.50   daily            KPRA     RR            R
#> 20: 2026-12-17 B.KPRA.RR.R  3.50   daily            KPRA     RR            R
#> 21: 2026-07-01 M.KPRA.OL.R  5.25 monthly            KPRA     OL            R
#> 22: 2026-08-01 M.KPRA.OL.R  5.25 monthly            KPRA     OL            R
#> 23: 2026-09-01 M.KPRA.OL.R  5.30 monthly            KPRA     OL            R
#> 24: 2026-10-01 M.KPRA.OL.R  5.50 monthly            KPRA     OL            R
#> 25: 2026-11-01 M.KPRA.OL.R  5.50 monthly            KPRA     OL            R
#> 26: 2021-01-01 A.KPRA.OL.R  1.08  annual            KPRA     OL            R
#> 27: 2022-01-01 A.KPRA.OL.R  2.33  annual            KPRA     OL            R
#> 28: 2023-01-01 A.KPRA.OL.R  4.54  annual            KPRA     OL            R
#> 29: 2024-01-01 A.KPRA.OL.R  5.50  annual            KPRA     OL            R
#> 30: 2025-01-01 A.KPRA.OL.R  5.29  annual            KPRA     OL            R
#> 31: 2026-07-01 M.KPRA.RR.R  3.25 monthly            KPRA     RR            R
#> 32: 2026-08-01 M.KPRA.RR.R  3.25 monthly            KPRA     RR            R
#> 33: 2026-09-01 M.KPRA.RR.R  3.30 monthly            KPRA     RR            R
#> 34: 2026-10-01 M.KPRA.RR.R  3.50 monthly            KPRA     RR            R
#> 35: 2026-11-01 M.KPRA.RR.R  3.50 monthly            KPRA     RR            R
#> 36: 2021-01-01 A.KPRA.RR.R -0.92  annual            KPRA     RR            R
#> 37: 2022-01-01 A.KPRA.RR.R  0.33  annual            KPRA     RR            R
#> 38: 2023-01-01 A.KPRA.RR.R  2.54  annual            KPRA     RR            R
#> 39: 2024-01-01 A.KPRA.RR.R  3.50  annual            KPRA     RR            R
#> 40: 2025-01-01 A.KPRA.RR.R  3.29  annual            KPRA     RR            R
#> 41: 2026-07-01 M.KPRA.SD.R  4.25 monthly            KPRA     SD            R
#> 42: 2026-08-01 M.KPRA.SD.R  4.25 monthly            KPRA     SD            R
#> 43: 2026-09-01 M.KPRA.SD.R  4.30 monthly            KPRA     SD            R
#> 44: 2026-10-01 M.KPRA.SD.R  4.50 monthly            KPRA     SD            R
#> 45: 2026-11-01 M.KPRA.SD.R  4.50 monthly            KPRA     SD            R
#>           date         key value    freq instrument_type  tenor unit_measure
#>         <Date>      <char> <num>  <char>          <char> <char>       <char>
# }
```
