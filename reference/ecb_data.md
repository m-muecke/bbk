# Fetch European Central Bank (ECB) data

Retrieve time series data from the ECB SDMX Web Service.

## Usage

``` r
ecb_data(
  flow,
  key = NULL,
  start_period = NULL,
  end_period = NULL,
  first_n = NULL,
  last_n = NULL,
  updated_after = NULL
)
```

## Source

<https://data.ecb.europa.eu/help/api/data>

## Arguments

- flow:

  (`character(1)`)  
  Flow to query.

- key:

  ([`character()`](https://rdrr.io/r/base/character.html) \| `NULL`)  
  The series keys to query.

- start_period:

  (`character(1)` \| `integer(1)` \| `NULL`)  
  Start date of the data. Supported formats:

  - YYYY for annual data (e.g., `2019`)

  - YYYY-S\[1-2\] for semi-annual data (e.g., `"2019-S1"`)

  - YYYY-Q\[1-4\] for quarterly data (e.g., `"2019-Q1"`)

  - YYYY-MM for monthly data (e.g., `"2019-01"`)

  - YYYY-W\[01-53\] for weekly data (e.g., `"2019-W01"`)

  - YYYY-MM-DD for daily and business data (e.g., `"2019-01-01"`)

  If `NULL`, no start date restriction is applied (data retrieved from
  the earliest available date). Default `NULL`.

- end_period:

  (`character(1)` \| `integer(1)` \| `NULL`)  
  End date of the data, in the same format as start_period. If `NULL`,
  no end date restriction is applied (data retrieved up to the most
  recent available date). Default `NULL`.

- first_n:

  (`numeric(1)` \| `NULL`)  
  Number of observations to retrieve from the start of the series. If
  `NULL`, no restriction is applied. Default `NULL`.

- last_n:

  (`numeric(1)` \| `NULL`)  
  Number of observations to retrieve from the end of the series. If
  `NULL`, no restriction is applied. Default `NULL`.

- updated_after:

  (`character(1)` \| `Date(1)` \| `POSIXct(1)` \| `NULL`)  
  Retrieve only observations updated after the given timestamp (e.g.,
  `"2024-06-01T00:00:00"`). Useful for incremental retrieval. If `NULL`,
  no restriction is applied. Default `NULL`.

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
# fetch US dollar/Euro exchange rate
ecb_data("EXR", "D.USD.EUR.SP00.A")
#>             date              key  value   freq
#>           <Date>           <char>  <num> <char>
#>    1: 1999-01-04 D.USD.EUR.SP00.A 1.1789  daily
#>    2: 1999-01-05 D.USD.EUR.SP00.A 1.1790  daily
#>    3: 1999-01-06 D.USD.EUR.SP00.A 1.1743  daily
#>    4: 1999-01-07 D.USD.EUR.SP00.A 1.1632  daily
#>    5: 1999-01-08 D.USD.EUR.SP00.A 1.1659  daily
#>   ---                                          
#> 7214: 2026-12-07 D.USD.EUR.SP00.A 1.0865  daily
#> 7215: 2026-12-08 D.USD.EUR.SP00.A 1.0846  daily
#> 7216: 2026-12-09 D.USD.EUR.SP00.A 1.0880  daily
#> 7217: 2026-12-10 D.USD.EUR.SP00.A 1.0855  daily
#> 7218: 2026-12-11 D.USD.EUR.SP00.A 1.0820  daily
#>                                            title
#>                                           <char>
#>    1: US dollar/Euro ECB reference exchange rate
#>    2: US dollar/Euro ECB reference exchange rate
#>    3: US dollar/Euro ECB reference exchange rate
#>    4: US dollar/Euro ECB reference exchange rate
#>    5: US dollar/Euro ECB reference exchange rate
#>   ---                                           
#> 7214: US dollar/Euro ECB reference exchange rate
#> 7215: US dollar/Euro ECB reference exchange rate
#> 7216: US dollar/Euro ECB reference exchange rate
#> 7217: US dollar/Euro ECB reference exchange rate
#> 7218: US dollar/Euro ECB reference exchange rate
#>                                                         description currency
#>                                                              <char>   <char>
#>    1: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    2: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    3: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    4: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    5: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>   ---                                                                       
#> 7214: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7215: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7216: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7217: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7218: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>       currency_denom exr_type exr_suffix source_agency time_format collection
#>               <char>   <char>     <char>        <char>      <char>     <char>
#>    1:            EUR     SP00          A           4F0         P1D          A
#>    2:            EUR     SP00          A           4F0         P1D          A
#>    3:            EUR     SP00          A           4F0         P1D          A
#>    4:            EUR     SP00          A           4F0         P1D          A
#>    5:            EUR     SP00          A           4F0         P1D          A
#>   ---                                                                        
#> 7214:            EUR     SP00          A           4F0         P1D          A
#> 7215:            EUR     SP00          A           4F0         P1D          A
#> 7216:            EUR     SP00          A           4F0         P1D          A
#> 7217:            EUR     SP00          A           4F0         P1D          A
#> 7218:            EUR     SP00          A           4F0         P1D          A
#>       unit_index_base unit_mult decimals   unit
#>                <char>    <char>   <char> <char>
#>    1:        99Q1=100         0        4    USD
#>    2:        99Q1=100         0        4    USD
#>    3:        99Q1=100         0        4    USD
#>    4:        99Q1=100         0        4    USD
#>    5:        99Q1=100         0        4    USD
#>   ---                                          
#> 7214:        99Q1=100         0        4    USD
#> 7215:        99Q1=100         0        4    USD
#> 7216:        99Q1=100         0        4    USD
#> 7217:        99Q1=100         0        4    USD
#> 7218:        99Q1=100         0        4    USD

# fetch data for multiple keys
ecb_data("EXR", c("D.USD", "JPY.EUR.SP00.A"))
#>              date              key    value   freq
#>            <Date>           <char>    <num> <char>
#>     1: 1999-01-04 D.JPY.EUR.SP00.A 133.7300  daily
#>     2: 1999-01-05 D.JPY.EUR.SP00.A 130.9600  daily
#>     3: 1999-01-06 D.JPY.EUR.SP00.A 131.4200  daily
#>     4: 1999-01-07 D.JPY.EUR.SP00.A 129.4300  daily
#>     5: 1999-01-08 D.JPY.EUR.SP00.A 130.0900  daily
#>    ---                                            
#> 14432: 2026-12-07 D.USD.EUR.SP00.A   1.0865  daily
#> 14433: 2026-12-08 D.USD.EUR.SP00.A   1.0846  daily
#> 14434: 2026-12-09 D.USD.EUR.SP00.A   1.0880  daily
#> 14435: 2026-12-10 D.USD.EUR.SP00.A   1.0855  daily
#> 14436: 2026-12-11 D.USD.EUR.SP00.A   1.0820  daily
#>                                                title
#>                                               <char>
#>     1: Japanese yen/Euro ECB reference exchange rate
#>     2: Japanese yen/Euro ECB reference exchange rate
#>     3: Japanese yen/Euro ECB reference exchange rate
#>     4: Japanese yen/Euro ECB reference exchange rate
#>     5: Japanese yen/Euro ECB reference exchange rate
#>    ---                                              
#> 14432:    US dollar/Euro ECB reference exchange rate
#> 14433:    US dollar/Euro ECB reference exchange rate
#> 14434:    US dollar/Euro ECB reference exchange rate
#> 14435:    US dollar/Euro ECB reference exchange rate
#> 14436:    US dollar/Euro ECB reference exchange rate
#>                                                             description
#>                                                                  <char>
#>     1: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     2: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     3: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     4: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     5: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>    ---                                                                 
#> 14432:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14433:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14434:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14435:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14436:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#>        currency currency_denom exr_type exr_suffix time_format decimals
#>          <char>         <char>   <char>     <char>      <char>   <char>
#>     1:      JPY            EUR     SP00          A         P1D        2
#>     2:      JPY            EUR     SP00          A         P1D        2
#>     3:      JPY            EUR     SP00          A         P1D        2
#>     4:      JPY            EUR     SP00          A         P1D        2
#>     5:      JPY            EUR     SP00          A         P1D        2
#>    ---                                                                 
#> 14432:      USD            EUR     SP00          A         P1D        4
#> 14433:      USD            EUR     SP00          A         P1D        4
#> 14434:      USD            EUR     SP00          A         P1D        4
#> 14435:      USD            EUR     SP00          A         P1D        4
#> 14436:      USD            EUR     SP00          A         P1D        4
#>        unit_mult unit_index_base collection source_agency   unit
#>           <char>          <char>     <char>        <char> <char>
#>     1:         0        99Q1=100          A           4F0    JPY
#>     2:         0        99Q1=100          A           4F0    JPY
#>     3:         0        99Q1=100          A           4F0    JPY
#>     4:         0        99Q1=100          A           4F0    JPY
#>     5:         0        99Q1=100          A           4F0    JPY
#>    ---                                                          
#> 14432:         0        99Q1=100          A           4F0    USD
#> 14433:         0        99Q1=100          A           4F0    USD
#> 14434:         0        99Q1=100          A           4F0    USD
#> 14435:         0        99Q1=100          A           4F0    USD
#> 14436:         0        99Q1=100          A           4F0    USD
# }
```
