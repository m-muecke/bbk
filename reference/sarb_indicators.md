# Fetch South African Reserve Bank (SARB) economic indicators

Retrieve the latest values of the economic and financial indicators for
South Africa from the South African Reserve Bank web API. Most are
published under the Special Data Dissemination Standard (SDDS) of the
International Monetary Fund.

## Usage

``` r
sarb_indicators(type = "real")
```

## Source

<https://custom.resbank.co.za/SarbWebApi/swagger/index.html>

## Arguments

- type:

  (`character(1)`)  
  The set of indicators to query. One of `"real"` for the real sector,
  `"fiscal"`, `"financial"`, `"external"`, `"population"`,
  `"business_cycles"`, `"other"` for indicators outside the SDDS, or
  `"rate_changes"` for the latest change in the policy rate and the
  prime lending rate. Default `"real"`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the latest values of each indicator, usually the two most recent
periods. The `key` column holds the series key that
[`sarb_data()`](https://m-muecke.github.io/bbk/reference/sarb_data.md)
accepts, which for `"rate_changes"` returns the full history of changes.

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
sarb_indicators()
#>            date      key    value                             title
#>          <Date>   <char>    <num>                            <char>
#>   1: 2026-06-30 NRI6631L 232997.8 Agriculture, forestry and fishing
#>   2: 2026-09-30 NRI6631L 199560.0 Agriculture, forestry and fishing
#>   3: 2026-06-30 NRI6632L 637469.3              Mining and quarrying
#>   4: 2026-09-30 NRI6632L 525469.3              Mining and quarrying
#>   5: 2026-06-30 NRI6634L 926815.3                     Manufacturing
#>  ---                                                               
#> 122: 2026-12-31 CPI7001F      4.3                    One year ahead
#> 123: 2026-09-30 CPI7002F      3.8                   Two years ahead
#> 124: 2026-12-31 CPI7002F      3.8                   Two years ahead
#> 125: 2026-09-30 CPI7003F      4.0                  Five years ahead
#> 126: 2026-12-31 CPI7003F      4.0                  Five years ahead
#>                                                                                 section
#>                                                                                  <char>
#>   1: GDP at current prices, by production approach (seasonally adjusted and annualised)
#>   2: GDP at current prices, by production approach (seasonally adjusted and annualised)
#>   3: GDP at current prices, by production approach (seasonally adjusted and annualised)
#>   4: GDP at current prices, by production approach (seasonally adjusted and annualised)
#>   5: GDP at current prices, by production approach (seasonally adjusted and annualised)
#>  ---                                                                                   
#> 122:                                 Inflation Expectations (all surveyed participants)
#> 123:                                 Inflation Expectations (all surveyed participants)
#> 124:                                 Inflation Expectations (all surveyed participants)
#> 125:                                 Inflation Expectations (all surveyed participants)
#> 126:                                 Inflation Expectations (all surveyed participants)
#>           unit source
#>         <char> <char>
#>   1: R Million   SARB
#>   2: R Million   SARB
#>   3: R Million   SARB
#>   4: R Million   SARB
#>   5: R Million   SARB
#>  ---                 
#> 122:  Per cent    BER
#> 123:  Per cent    BER
#> 124:  Per cent    BER
#> 125:  Per cent    BER
#> 126:  Per cent    BER

sarb_indicators("external")
#>            date      key       value
#>          <Date>   <char>       <num>
#>   1: 2026-06-30 KBP5007K -21344.3939
#>   2: 2026-09-30 KBP5007K -29346.4832
#>   3: 2026-06-30 KBP5000K 511922.6230
#>   4: 2026-09-30 KBP5000K 514997.0309
#>   5: 2026-06-30 KBP5003K 521766.4246
#>  ---                                
#> 100: 2026-11-30 BOP5329M     16.9673
#> 101: 2026-10-31 BOP5396M     99.8378
#> 102: 2026-11-30 BOP5396M     97.8919
#> 103: 2026-10-31 BOP5806M  74513.0000
#> 104: 2026-11-30 BOP5806M  72645.0000
#>                                                        title
#>                                                       <char>
#>   1:                                   Current account (nsa)
#>   2:                                   Current account (nsa)
#>   3:                                    Goods: exports (nsa)
#>   4:                                    Goods: exports (nsa)
#>   5:                                    Goods: imports (nsa)
#>  ---                                                        
#> 100: Monthly exchange rate of the rand against the US dollar
#> 101:                         Nominal effective exchange rate
#> 102:                         Nominal effective exchange rate
#> 103:                                 Official Reserve Assets
#> 104:                                 Official Reserve Assets
#>                      section         unit source
#>                       <char>       <char> <char>
#>   1:     Balance of Payments    R Million   SARB
#>   2:     Balance of Payments    R Million   SARB
#>   3:     Balance of Payments    R Million   SARB
#>   4:     Balance of Payments    R Million   SARB
#>   5:     Balance of Payments    R Million   SARB
#>  ---                                            
#> 100:          Exchange rates  Rand per US   SARB
#> 101:          Exchange rates   2022 = 100   SARB
#> 102:          Exchange rates   2022 = 100   SARB
#> 103: Official Reserve Assets US $ Million   SARB
#> 104: Official Reserve Assets US $ Million   SARB

# latest change in the policy rate and the prime lending rate
sarb_indicators("rate_changes")
#>          date      key value                                     title
#>        <Date>   <char> <num>                                    <char>
#> 1: 2026-09-25 MRDPRIME 10.75 Dates of change in the prime lending rate
#> 2: 2026-09-25 MRDREPOR  7.25   Dates of change in the SARB policy rate
#>                              section   unit source
#>                               <char> <char> <char>
#> 1: Historical dates of rates changes   <NA>   <NA>
#> 2: Historical dates of rates changes   <NA>   <NA>
# }
```
