# Fetch South African Reserve Bank (SARB) data

Retrieve time series data from the South African Reserve Bank web API.

## Usage

``` r
sarb_data(key, start_date = NULL, end_date = NULL)
```

## Source

<https://custom.resbank.co.za/SarbWebApi/swagger/index.html>

## Arguments

- key:

  ([`character()`](https://rdrr.io/r/base/character.html))  
  The series keys to query. See
  [`sarb_rates()`](https://m-muecke.github.io/bbk/reference/sarb_rates.md)
  and
  [`sarb_indicators()`](https://m-muecke.github.io/bbk/reference/sarb_indicators.md)
  for available keys.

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
with the requested data. Observations below daily frequency are dated at
the end of their period. A `key` that the SARB doesn't know returns no
rows, because the API doesn't report it as an error.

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
# fetch the SARB policy rate
sarb_data("MMRD002A", start_date = "2024-01-01")
#>            date      key value            title
#>          <Date>   <char> <num>           <char>
#>   1: 2024-01-02 MMRD002A  8.25 SARB Policy Rate
#>   2: 2024-01-03 MMRD002A  8.25 SARB Policy Rate
#>   3: 2024-01-04 MMRD002A  8.25 SARB Policy Rate
#>   4: 2024-01-05 MMRD002A  8.25 SARB Policy Rate
#>   5: 2024-01-08 MMRD002A  8.25 SARB Policy Rate
#>  ---                                           
#> 738: 2026-12-11 MMRD002A  7.25 SARB Policy Rate
#> 739: 2026-12-14 MMRD002A  7.25 SARB Policy Rate
#> 740: 2026-12-15 MMRD002A  7.25 SARB Policy Rate
#> 741: 2026-12-17 MMRD002A  7.25 SARB Policy Rate
#> 742: 2026-12-18 MMRD002A  7.25 SARB Policy Rate
#>                                                                                                                      description
#>                                                                                                                           <char>
#>   1: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#>   2: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#>   3: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#>   4: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#>   5: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#>  ---                                                                                                                            
#> 738: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#> 739: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#> 740: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#> 741: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.
#> 742: The SARB Policy Rate (SPR) is the interest rate set by the Monetary Policy Committee (MPC) to achieve the inflation target.

# fetch the rand per US dollar and per euro exchange rates
sarb_data(c("EXCX135D", "EXCZ002D"), start_date = "2024-01-01", end_date = "2024-01-31")
#>           date      key   value              title
#>         <Date>   <char>   <num>             <char>
#>  1: 2024-01-02 EXCX135D 18.3500 Rand per US Dollar
#>  2: 2024-01-03 EXCX135D 18.5803 Rand per US Dollar
#>  3: 2024-01-04 EXCX135D 18.6562 Rand per US Dollar
#>  4: 2024-01-05 EXCX135D 18.7906 Rand per US Dollar
#>  5: 2024-01-08 EXCX135D 18.8003 Rand per US Dollar
#>  6: 2024-01-09 EXCX135D 18.6387 Rand per US Dollar
#>  7: 2024-01-10 EXCX135D 18.6495 Rand per US Dollar
#>  8: 2024-01-11 EXCX135D 18.6279 Rand per US Dollar
#>  9: 2024-01-12 EXCX135D 18.5818 Rand per US Dollar
#> 10: 2024-01-15 EXCX135D 18.6730 Rand per US Dollar
#> 11: 2024-01-16 EXCX135D 18.8547 Rand per US Dollar
#> 12: 2024-01-17 EXCX135D 19.0093 Rand per US Dollar
#> 13: 2024-01-18 EXCX135D 19.0050 Rand per US Dollar
#> 14: 2024-01-19 EXCX135D 18.9904 Rand per US Dollar
#> 15: 2024-01-22 EXCX135D 19.1444 Rand per US Dollar
#> 16: 2024-01-23 EXCX135D 19.0983 Rand per US Dollar
#> 17: 2024-01-24 EXCX135D 18.8663 Rand per US Dollar
#> 18: 2024-01-25 EXCX135D 18.8946 Rand per US Dollar
#> 19: 2024-01-26 EXCX135D 18.9156 Rand per US Dollar
#> 20: 2024-01-29 EXCX135D 18.7665 Rand per US Dollar
#> 21: 2024-01-30 EXCX135D 18.8637 Rand per US Dollar
#> 22: 2024-01-31 EXCX135D 18.7063 Rand per US Dollar
#> 23: 2024-01-02 EXCZ002D 20.2400      Rand per Euro
#> 24: 2024-01-03 EXCZ002D 20.3529      Rand per Euro
#> 25: 2024-01-04 EXCZ002D 20.4117      Rand per Euro
#> 26: 2024-01-05 EXCZ002D 20.5081      Rand per Euro
#> 27: 2024-01-08 EXCZ002D 20.5544      Rand per Euro
#> 28: 2024-01-09 EXCZ002D 20.4066      Rand per Euro
#> 29: 2024-01-10 EXCZ002D 20.4007      Rand per Euro
#> 30: 2024-01-11 EXCZ002D 20.4525      Rand per Euro
#> 31: 2024-01-12 EXCZ002D 20.3973      Rand per Euro
#> 32: 2024-01-15 EXCZ002D 20.4618      Rand per Euro
#> 33: 2024-01-16 EXCZ002D 20.5724      Rand per Euro
#> 34: 2024-01-17 EXCZ002D 20.6822      Rand per Euro
#> 35: 2024-01-18 EXCZ002D 20.6756      Rand per Euro
#> 36: 2024-01-19 EXCZ002D 20.6483      Rand per Euro
#> 37: 2024-01-22 EXCZ002D 20.8655      Rand per Euro
#> 38: 2024-01-23 EXCZ002D 20.8267      Rand per Euro
#> 39: 2024-01-24 EXCZ002D 20.4983      Rand per Euro
#> 40: 2024-01-25 EXCZ002D 20.5781      Rand per Euro
#> 41: 2024-01-26 EXCZ002D 20.4837      Rand per Euro
#> 42: 2024-01-29 EXCZ002D 20.3429      Rand per Euro
#> 43: 2024-01-30 EXCZ002D 20.4125      Rand per Euro
#> 44: 2024-01-31 EXCZ002D 20.2412      Rand per Euro
#>           date      key   value              title
#>         <Date>   <char>   <num>             <char>
#>                                                                                                                              description
#>                                                                                                                                   <char>
#>  1: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  2: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  3: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  4: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  5: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  6: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  7: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  8: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>  9: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 10: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 11: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 12: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 13: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 14: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 15: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 16: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 17: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 18: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 19: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 20: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 21: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 22: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 23: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 24: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 25: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 26: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 27: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 28: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 29: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 30: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 31: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 32: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 33: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 34: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 35: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 36: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 37: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 38: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 39: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 40: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 41: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 42: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 43: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#> 44: Weighted average of the banks' daily rates at approximately 10:30 am. Weights are based on the banks' foreign exchange transactions.
#>                                                                                                                              description
#>                                                                                                                                   <char>
# }
```
