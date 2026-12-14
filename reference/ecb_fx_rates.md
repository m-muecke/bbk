# Fetch Euro foreign exchange reference rates

Fetch the latest or historical Euro foreign exchange reference rates
from the European Central Bank (ECB).

## Usage

``` r
ecb_fx_rates(x = "latest")

ecb_euro_rates(x = "latest")
```

## Source

<https://www.ecb.europa.eu/stats/policy_and_exchange_rates/euro_reference_exchange_rates/html/index.en.html>

## Arguments

- x:

  (`character(1)`)  
  One of `"latest"` or `"history"`. Default `"latest"`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the exchange rates.

## Details

Note you can achieve the same by calling the
[`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md)
function with the right parameters for each currency.

The reference rates are usually updated at around 16:00 CET every
working day, except on [TARGET closing
days](https://www.ecb.europa.eu/ecb/contacts/working-hours/html/index.en.html).

They are based on the daily concertation procedure between central banks
across Europe, which normally takes place around 14:10 CET. The
reference rates are published for information purposes only. Using the
rates for transaction purposes is strongly discouraged.

## Examples

``` r
# \donttest{
ecb_fx_rates()
#>           date currency        rate
#>         <Date>   <char>       <num>
#>  1: 2026-12-14      USD     1.07540
#>  2: 2026-12-14      JPY   174.07000
#>  3: 2026-12-14      CZK    24.51500
#>  4: 2026-12-14      DKK     7.47540
#>  5: 2026-12-14      GBP     0.83538
#>  6: 2026-12-14      HUF   368.15000
#>  7: 2026-12-14      PLN     4.46630
#>  8: 2026-12-14      RON     5.34870
#>  9: 2026-12-14      SEK    11.29150
#> 10: 2026-12-14      CHF     0.93060
#> 11: 2026-12-14      ISK   136.80000
#> 12: 2026-12-14      NOK    10.76950
#> 13: 2026-12-14      TRY    55.09440
#> 14: 2026-12-14      AUD     1.65830
#> 15: 2026-12-14      BRL     6.20020
#> 16: 2026-12-14      CAD     1.55070
#> 17: 2026-12-14      CNY     7.19660
#> 18: 2026-12-14      HKD     8.42360
#> 19: 2026-12-14      IDR 19806.18000
#> 20: 2026-12-14      ILS     3.57260
#> 21: 2026-12-14      INR    99.14500
#> 22: 2026-12-14      KRW  1425.31000
#> 23: 2026-12-14      MXN    21.43520
#> 24: 2026-12-14      MYR     4.48870
#> 25: 2026-12-14      NZD     2.00430
#> 26: 2026-12-14      PHP    68.94700
#> 27: 2026-12-14      SGD     1.39680
#> 28: 2026-12-14      THB    36.62800
#> 29: 2026-12-14      ZAR    18.89830
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
