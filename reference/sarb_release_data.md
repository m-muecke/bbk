# Fetch South African Reserve Bank (SARB) release data

Retrieve the latest values of a data set in the monthly release of
selected data from the South African Reserve Bank web API.

## Usage

``` r
sarb_release_data(type)
```

## Source

<https://custom.resbank.co.za/SarbWebApi/swagger/index.html>

## Arguments

- type:

  (`character(1)`)  
  The code of the data set to query (e.g., `"MRDMA"` for money and
  banking). See
  [`sarb_releases()`](https://m-muecke.github.io/bbk/reference/sarb_releases.md)
  for the available data sets.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the latest values of each series, usually the four most recent
periods. The `key` column holds the series key that
[`sarb_data()`](https://m-muecke.github.io/bbk/reference/sarb_data.md)
accepts. A `type` that the SARB doesn't know returns no rows, because
the API doesn't report it as an error.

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
[`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md),
[`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
[`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
[`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md),
[`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)

## Examples

``` r
# \donttest{
# money and banking
sarb_release_data("MRDMA")
#>            date      key     value                        title
#>          <Date>   <char>     <num>                       <char>
#>   1: 2026-07-31 MON0009H 136902.00       -> Government deposits
#>   2: 2026-08-31 MON0009H -38002.00       -> Government deposits
#>   3: 2026-09-30 MON0009H -16448.00       -> Government deposits
#>   4: 2026-10-31 MON0009H   6866.00       -> Government deposits
#>   5: 2026-07-31 MON0023H  -7699.00 Claims on the private sector
#>  ---                                                           
#> 128: 2026-10-31 MON0200P      7.08                           M2
#> 129: 2026-07-31 MON0300P      8.57                           M3
#> 130: 2026-08-31 MON0300P      8.89                           M3
#> 131: 2026-09-30 MON0300P      7.93                           M3
#> 132: 2026-10-31 MON0300P      7.29                           M3
#>                               section
#>                                <char>
#>   1:     Counterparts of change in M3
#>   2:     Counterparts of change in M3
#>   3:     Counterparts of change in M3
#>   4:     Counterparts of change in M3
#>   5:     Counterparts of change in M3
#>  ---                                 
#> 128: Percentage change over 12 months
#> 129: Percentage change over 12 months
#> 130: Percentage change over 12 months
#> 131: Percentage change over 12 months
#> 132: Percentage change over 12 months
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      description
#>                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           <char>
#>   1:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 Government deposit with the monetary sector
#>   2:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 Government deposit with the monetary sector
#>   3:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 Government deposit with the monetary sector
#>   4:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 Government deposit with the monetary sector
#>   5: Domestic private sector-all monetary institutions. Domestic credit extended by monetary financial institutions  is disaggregated into: (i) Credit extended to the domestic private sector  (Claims on the domestic private sector) which is further subdivided into investments, bills discounted, instalment sale credit, leasing finance, mortgage advances and other loans and advances; and (ii) Net credit extended to the government sector (comprising the central government, provincial governments and social security funds); that is, credit extended less government deposits.
#>  ---                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 128:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
#> 129:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   M3 <br/> 12-Term % change
#> 130:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   M3 <br/> 12-Term % change
#> 131:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   M3 <br/> 12-Term % change
#> 132:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   M3 <br/> 12-Term % change
# }
```
