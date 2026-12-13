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
#>      exchange_rate_id    rate exchange_rate_effective_timestamp
#>                 <int>   <num>                            <POSc>
#>   1:          5860748 0.21510                        2026-12-14
#>   2:          5860749 0.14420                        2026-12-14
#>   3:          5860750 0.34710                        2026-12-14
#>   4:          5860751 0.34440                        2026-12-14
#>   5:          5860752 1.00000                        2026-12-14
#>  ---                                                           
#> 151:          5860898 0.20581                        2026-12-14
#> 152:          5860899 0.00053                        2026-12-14
#> 153:          5860900 0.00235                        2026-12-14
#> 154:          5860901 0.03792                        2026-12-14
#> 155:          5860902 0.06646                        2026-12-14
#>      exchange_rate_expiry_timestamp exchange_rate_source from_currency
#>                              <POSc>               <char>        <char>
#>   1:            2026-12-14 23:59:59                  BoC           CNY
#>   2:            2026-12-14 23:59:59                  BoC           NOK
#>   3:            2026-12-14 23:59:59                  BoC           PLN
#>   4:            2026-12-14 23:59:59                  BoC           MYR
#>   5:            2026-12-14 23:59:59                 CBSA           CAD
#>  ---                                                                  
#> 151:            2026-12-14 23:59:59                 CBSA           TTD
#> 152:            2026-12-14 23:59:59                 CBSA           TZS
#> 153:            2026-12-14 23:59:59                 CBSA           SDG
#> 154:            2026-12-14 23:59:59                 CBSA           SRD
#> 155:            2026-12-14 23:59:59                 CBSA           ZMW
#>      from_currency_csn to_currency to_currency_csn
#>                  <int>      <char>           <int>
#>   1:                42         CAD              36
#>   2:               148         CAD              36
#>   3:               159         CAD              36
#>   4:               140         CAD              36
#>   5:                36         CAD              36
#>  ---                                              
#> 151:               200         CAD              36
#> 152:               202         CAD              36
#> 153:               173         CAD              36
#> 154:               183         CAD              36
#> 155:               229         CAD              36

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
