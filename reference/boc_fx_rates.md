# Fetch Bank of Canada foreign exchange rates

Fetch the latest or historical foreign exchange reference rates from the
Bank of Canada (BoC).

## Usage

``` r
boc_fx_rates(start_date = NULL, end_date = NULL, limit = NULL, skip = NULL)
```

## Source

<https://www.cbsa-asfc.gc.ca/eservices/api/er-tc-api-eng.html>

## Arguments

- start_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  Start date of the data. Default `NULL`.

- end_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  End date of the data. Default `NULL`.

- limit:

  (`integer(1)` \| `NULL`)  
  Maximum number of records to return. Default `NULL` (all records).

- skip:

  (`integer(1)` \| `NULL`)  
  Number of records to skip. Default `NULL` (do not skip any records).

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the exchange rates.

## Details

The recorded rates indicate the number of Canadian dollars required to
buy a single unit of the foreign currency. New rates are released by the
Bank of Canada (BoC) daily at 4:30 pm. The Canada Border Services (CBSA)
retrieves these updates between 4:30 pm and 5 pm ET.

BoC provides 23 foreign exchange rates. All other rates are maintained
by the CBSA.

Exchange rates from the BoC are updated daily in the system while other
exchange rates are updated by the CBSA at set intervals. The updated
rates are available for retrieval between 7 pm and 11:59 pm ET.

As BoC publishes exchange rates every business day, it is recommended
that exchange rate data be retrieved on a daily basis. This retrieval
should occur after 7 pm ET to ensure retrieval of the latest updates.

## Examples

``` r
# \donttest{
# fetch latest exchange rates
boc_fx_rates()
#>      exchange_rate_id     rate exchange_rate_effective_timestamp
#>                 <int>    <num>                            <POSc>
#>   1:          5859297 0.028000                        2026-12-05
#>   2:          5859298 0.144600                        2026-12-05
#>   3:          5859299 0.253300                        2026-12-05
#>   4:          5859300 0.000000                        2026-12-05
#>   5:          5859301 0.000077                        2026-12-05
#>  ---                                                            
#> 151:          5859447 0.012500                        2026-12-05
#> 152:          5859448 0.390970                        2026-12-05
#> 153:          5859449 0.034270                        2026-12-05
#> 154:          5859450 0.000120                        2026-12-05
#> 155:          5859451 0.006020                        2026-12-05
#>      exchange_rate_expiry_timestamp exchange_rate_source from_currency
#>                              <POSc>               <char>        <char>
#>   1:            2026-12-05 23:59:59                  BoC           TRY
#>   2:            2026-12-05 23:59:59                  BoC           NOK
#>   3:            2026-12-05 23:59:59                  BoC           BRL
#>   4:            2026-12-05 23:59:59                 CBSA           SYP
#>   5:            2026-12-05 23:59:59                  BoC           IDR
#>  ---                                                                  
#> 151:            2026-12-05 23:59:59                 CBSA           VUV
#> 152:            2026-12-05 23:59:59                 CBSA           TMT
#> 153:            2026-12-05 23:59:59                 CBSA           UYU
#> 154:            2026-12-05 23:59:59                 CBSA           UZS
#> 155:            2026-12-05 23:59:59                 CBSA           YER
#>      from_currency_csn to_currency to_currency_csn
#>                  <int>      <char>           <int>
#>   1:               199         CAD              36
#>   2:               148         CAD              36
#>   3:                30         CAD              36
#>   4:               188         CAD              36
#>   5:                92         CAD              36
#>  ---                                              
#> 151:               216         CAD              36
#> 152:               195         CAD              36
#> 153:               209         CAD              36
#> 154:               211         CAD              36
#> 155:               225         CAD              36

# fetch historical exchange rates
boc_fx_rates(start_date = "2021-10-22", end_date = "2021-10-23", limit = 10, skip = 2)
#>     exchange_rate_id     rate exchange_rate_effective_timestamp
#>                <int>    <num>                            <POSc>
#>  1:          5546931 0.193100                        2021-10-22
#>  2:          5546932 1.437200                        2021-10-22
#>  3:          5546933 0.158900                        2021-10-22
#>  4:          5546934 0.016500                        2021-10-22
#>  5:          5546935 0.000087                        2021-10-22
#>  6:          5546936 0.010850                        2021-10-22
#>  7:          5546937 0.060900                        2021-10-22
#>  8:          5546938 0.884600                        2021-10-22
#>  9:          5546939 0.147900                        2021-10-22
#> 10:          5546940 0.312500                        2021-10-22
#>     exchange_rate_expiry_timestamp exchange_rate_source from_currency
#>                             <POSc>               <char>        <char>
#>  1:            2021-10-22 23:59:59                  BoC           CNY
#>  2:            2021-10-22 23:59:59                  BoC           EUR
#>  3:            2021-10-22 23:59:59                  BoC           HKD
#>  4:            2021-10-22 23:59:59                  BoC           INR
#>  5:            2021-10-22 23:59:59                  BoC           IDR
#>  6:            2021-10-22 23:59:59                  BoC           JPY
#>  7:            2021-10-22 23:59:59                  BoC           MXN
#>  8:            2021-10-22 23:59:59                  BoC           NZD
#>  9:            2021-10-22 23:59:59                  BoC           NOK
#> 10:            2021-10-22 23:59:59                  BoC           PEN
#>     from_currency_csn to_currency to_currency_csn
#>                 <int>      <char>           <int>
#>  1:                42         CAD              36
#>  2:                66         CAD              36
#>  3:                87         CAD              36
#>  4:                95         CAD              36
#>  5:                92         CAD              36
#>  6:               102         CAD              36
#>  7:               138         CAD              36
#>  8:               150         CAD              36
#>  9:               148         CAD              36
#> 10:               154         CAD              36
# }
```
