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
#> 7226: 2026-12-23 D.USD.EUR.SP00.A 1.0678  daily
#> 7227: 2026-12-24 D.USD.EUR.SP00.A 1.0695  daily
#> 7228: 2026-12-28 D.USD.EUR.SP00.A 1.0677  daily
#> 7229: 2026-12-29 D.USD.EUR.SP00.A 1.0662  daily
#> 7230: 2026-12-30 D.USD.EUR.SP00.A 1.0597  daily
#>                                            title
#>                                           <char>
#>    1: US dollar/Euro ECB reference exchange rate
#>    2: US dollar/Euro ECB reference exchange rate
#>    3: US dollar/Euro ECB reference exchange rate
#>    4: US dollar/Euro ECB reference exchange rate
#>    5: US dollar/Euro ECB reference exchange rate
#>   ---                                           
#> 7226: US dollar/Euro ECB reference exchange rate
#> 7227: US dollar/Euro ECB reference exchange rate
#> 7228: US dollar/Euro ECB reference exchange rate
#> 7229: US dollar/Euro ECB reference exchange rate
#> 7230: US dollar/Euro ECB reference exchange rate
#>                                                         description currency
#>                                                              <char>   <char>
#>    1: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    2: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    3: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    4: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    5: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>   ---                                                                       
#> 7226: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7227: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7228: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7229: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7230: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>       currency_denom exr_type exr_suffix   unit unit_index_base source_agency
#>               <char>   <char>     <char> <char>          <char>        <char>
#>    1:            EUR     SP00          A    USD        99Q1=100           4F0
#>    2:            EUR     SP00          A    USD        99Q1=100           4F0
#>    3:            EUR     SP00          A    USD        99Q1=100           4F0
#>    4:            EUR     SP00          A    USD        99Q1=100           4F0
#>    5:            EUR     SP00          A    USD        99Q1=100           4F0
#>   ---                                                                        
#> 7226:            EUR     SP00          A    USD        99Q1=100           4F0
#> 7227:            EUR     SP00          A    USD        99Q1=100           4F0
#> 7228:            EUR     SP00          A    USD        99Q1=100           4F0
#> 7229:            EUR     SP00          A    USD        99Q1=100           4F0
#> 7230:            EUR     SP00          A    USD        99Q1=100           4F0
#>       collection time_format decimals unit_mult
#>           <char>      <char>   <char>    <char>
#>    1:          A         P1D        4         0
#>    2:          A         P1D        4         0
#>    3:          A         P1D        4         0
#>    4:          A         P1D        4         0
#>    5:          A         P1D        4         0
#>   ---                                          
#> 7226:          A         P1D        4         0
#> 7227:          A         P1D        4         0
#> 7228:          A         P1D        4         0
#> 7229:          A         P1D        4         0
#> 7230:          A         P1D        4         0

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
#> 14456: 2026-12-23 D.USD.EUR.SP00.A   1.0678  daily
#> 14457: 2026-12-24 D.USD.EUR.SP00.A   1.0695  daily
#> 14458: 2026-12-28 D.USD.EUR.SP00.A   1.0677  daily
#> 14459: 2026-12-29 D.USD.EUR.SP00.A   1.0662  daily
#> 14460: 2026-12-30 D.USD.EUR.SP00.A   1.0597  daily
#>                                                title
#>                                               <char>
#>     1: Japanese yen/Euro ECB reference exchange rate
#>     2: Japanese yen/Euro ECB reference exchange rate
#>     3: Japanese yen/Euro ECB reference exchange rate
#>     4: Japanese yen/Euro ECB reference exchange rate
#>     5: Japanese yen/Euro ECB reference exchange rate
#>    ---                                              
#> 14456:    US dollar/Euro ECB reference exchange rate
#> 14457:    US dollar/Euro ECB reference exchange rate
#> 14458:    US dollar/Euro ECB reference exchange rate
#> 14459:    US dollar/Euro ECB reference exchange rate
#> 14460:    US dollar/Euro ECB reference exchange rate
#>                                                             description
#>                                                                  <char>
#>     1: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     2: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     3: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     4: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     5: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>    ---                                                                 
#> 14456:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14457:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14458:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14459:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14460:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#>        currency currency_denom exr_type exr_suffix unit_index_base unit_mult
#>          <char>         <char>   <char>     <char>          <char>    <char>
#>     1:      JPY            EUR     SP00          A        99Q1=100         0
#>     2:      JPY            EUR     SP00          A        99Q1=100         0
#>     3:      JPY            EUR     SP00          A        99Q1=100         0
#>     4:      JPY            EUR     SP00          A        99Q1=100         0
#>     5:      JPY            EUR     SP00          A        99Q1=100         0
#>    ---                                                                      
#> 14456:      USD            EUR     SP00          A        99Q1=100         0
#> 14457:      USD            EUR     SP00          A        99Q1=100         0
#> 14458:      USD            EUR     SP00          A        99Q1=100         0
#> 14459:      USD            EUR     SP00          A        99Q1=100         0
#> 14460:      USD            EUR     SP00          A        99Q1=100         0
#>        time_format   unit collection decimals source_agency
#>             <char> <char>     <char>   <char>        <char>
#>     1:         P1D    JPY          A        2           4F0
#>     2:         P1D    JPY          A        2           4F0
#>     3:         P1D    JPY          A        2           4F0
#>     4:         P1D    JPY          A        2           4F0
#>     5:         P1D    JPY          A        2           4F0
#>    ---                                                     
#> 14456:         P1D    USD          A        4           4F0
#> 14457:         P1D    USD          A        4           4F0
#> 14458:         P1D    USD          A        4           4F0
#> 14459:         P1D    USD          A        4           4F0
#> 14460:         P1D    USD          A        4           4F0
# }
```
