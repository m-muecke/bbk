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
[`cnb_fx_other_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_other_rates.md),
[`cnb_fx_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_rates.md),
[`cnb_pribor()`](https://m-muecke.github.io/bbk/reference/cnb_pribor.md),
[`nbb_data()`](https://m-muecke.github.io/bbk/reference/nbb_data.md),
[`nbp_fx_rates()`](https://m-muecke.github.io/bbk/reference/nbp_fx_rates.md),
[`nbp_gold()`](https://m-muecke.github.io/bbk/reference/nbp_gold.md),
[`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md),
[`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md),
[`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md),
[`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
[`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md)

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
#> 7209: 2026-11-30 D.USD.EUR.SP00.A 1.0894  daily
#> 7210: 2026-12-01 D.USD.EUR.SP00.A 1.0907  daily
#> 7211: 2026-12-02 D.USD.EUR.SP00.A 1.0856  daily
#> 7212: 2026-12-03 D.USD.EUR.SP00.A 1.0827  daily
#> 7213: 2026-12-04 D.USD.EUR.SP00.A 1.0801  daily
#>                                            title
#>                                           <char>
#>    1: US dollar/Euro ECB reference exchange rate
#>    2: US dollar/Euro ECB reference exchange rate
#>    3: US dollar/Euro ECB reference exchange rate
#>    4: US dollar/Euro ECB reference exchange rate
#>    5: US dollar/Euro ECB reference exchange rate
#>   ---                                           
#> 7209: US dollar/Euro ECB reference exchange rate
#> 7210: US dollar/Euro ECB reference exchange rate
#> 7211: US dollar/Euro ECB reference exchange rate
#> 7212: US dollar/Euro ECB reference exchange rate
#> 7213: US dollar/Euro ECB reference exchange rate
#>                                                         description currency
#>                                                              <char>   <char>
#>    1: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    2: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    3: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    4: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>    5: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>   ---                                                                       
#> 7209: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7210: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7211: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7212: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#> 7213: ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)      USD
#>       currency_denom exr_type exr_suffix time_format unit_mult collection
#>               <char>   <char>     <char>      <char>    <char>     <char>
#>    1:            EUR     SP00          A         P1D         0          A
#>    2:            EUR     SP00          A         P1D         0          A
#>    3:            EUR     SP00          A         P1D         0          A
#>    4:            EUR     SP00          A         P1D         0          A
#>    5:            EUR     SP00          A         P1D         0          A
#>   ---                                                                    
#> 7209:            EUR     SP00          A         P1D         0          A
#> 7210:            EUR     SP00          A         P1D         0          A
#> 7211:            EUR     SP00          A         P1D         0          A
#> 7212:            EUR     SP00          A         P1D         0          A
#> 7213:            EUR     SP00          A         P1D         0          A
#>       source_agency unit_index_base decimals   unit
#>              <char>          <char>   <char> <char>
#>    1:           4F0        99Q1=100        4    USD
#>    2:           4F0        99Q1=100        4    USD
#>    3:           4F0        99Q1=100        4    USD
#>    4:           4F0        99Q1=100        4    USD
#>    5:           4F0        99Q1=100        4    USD
#>   ---                                              
#> 7209:           4F0        99Q1=100        4    USD
#> 7210:           4F0        99Q1=100        4    USD
#> 7211:           4F0        99Q1=100        4    USD
#> 7212:           4F0        99Q1=100        4    USD
#> 7213:           4F0        99Q1=100        4    USD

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
#> 14422: 2026-11-30 D.USD.EUR.SP00.A   1.0894  daily
#> 14423: 2026-12-01 D.USD.EUR.SP00.A   1.0907  daily
#> 14424: 2026-12-02 D.USD.EUR.SP00.A   1.0856  daily
#> 14425: 2026-12-03 D.USD.EUR.SP00.A   1.0827  daily
#> 14426: 2026-12-04 D.USD.EUR.SP00.A   1.0801  daily
#>                                                title
#>                                               <char>
#>     1: Japanese yen/Euro ECB reference exchange rate
#>     2: Japanese yen/Euro ECB reference exchange rate
#>     3: Japanese yen/Euro ECB reference exchange rate
#>     4: Japanese yen/Euro ECB reference exchange rate
#>     5: Japanese yen/Euro ECB reference exchange rate
#>    ---                                              
#> 14422:    US dollar/Euro ECB reference exchange rate
#> 14423:    US dollar/Euro ECB reference exchange rate
#> 14424:    US dollar/Euro ECB reference exchange rate
#> 14425:    US dollar/Euro ECB reference exchange rate
#> 14426:    US dollar/Euro ECB reference exchange rate
#>                                                             description
#>                                                                  <char>
#>     1: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     2: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     3: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     4: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>     5: ECB reference exchange rate, Japanese yen/Euro, 2.15 pm (C.E.T.)
#>    ---                                                                 
#> 14422:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14423:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14424:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14425:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#> 14426:    ECB reference exchange rate, US dollar/Euro, 2.15 pm (C.E.T.)
#>        currency currency_denom exr_type exr_suffix source_agency
#>          <char>         <char>   <char>     <char>        <char>
#>     1:      JPY            EUR     SP00          A           4F0
#>     2:      JPY            EUR     SP00          A           4F0
#>     3:      JPY            EUR     SP00          A           4F0
#>     4:      JPY            EUR     SP00          A           4F0
#>     5:      JPY            EUR     SP00          A           4F0
#>    ---                                                          
#> 14422:      USD            EUR     SP00          A           4F0
#> 14423:      USD            EUR     SP00          A           4F0
#> 14424:      USD            EUR     SP00          A           4F0
#> 14425:      USD            EUR     SP00          A           4F0
#> 14426:      USD            EUR     SP00          A           4F0
#>        unit_index_base   unit unit_mult time_format collection decimals
#>                 <char> <char>    <char>      <char>     <char>   <char>
#>     1:        99Q1=100    JPY         0         P1D          A        2
#>     2:        99Q1=100    JPY         0         P1D          A        2
#>     3:        99Q1=100    JPY         0         P1D          A        2
#>     4:        99Q1=100    JPY         0         P1D          A        2
#>     5:        99Q1=100    JPY         0         P1D          A        2
#>    ---                                                                 
#> 14422:        99Q1=100    USD         0         P1D          A        4
#> 14423:        99Q1=100    USD         0         P1D          A        4
#> 14424:        99Q1=100    USD         0         P1D          A        4
#> 14425:        99Q1=100    USD         0         P1D          A        4
#> 14426:        99Q1=100    USD         0         P1D          A        4
# }
```
