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
#>  1: 2026-12-18      USD     1.07040
#>  2: 2026-12-18      JPY   172.87000
#>  3: 2026-12-18      CZK    24.50000
#>  4: 2026-12-18      DKK     7.47560
#>  5: 2026-12-18      GBP     0.83648
#>  6: 2026-12-18      HUF   365.70000
#>  7: 2026-12-18      PLN     4.43830
#>  8: 2026-12-18      RON     5.34970
#>  9: 2026-12-18      SEK    11.28300
#> 10: 2026-12-18      CHF     0.92930
#> 11: 2026-12-18      ISK   136.40000
#> 12: 2026-12-18      NOK    10.70000
#> 13: 2026-12-18      TRY    55.03720
#> 14: 2026-12-18      AUD     1.65480
#> 15: 2026-12-18      BRL     6.07520
#> 16: 2026-12-18      CAD     1.54530
#> 17: 2026-12-18      CNY     7.17570
#> 18: 2026-12-18      HKD     8.38680
#> 19: 2026-12-18      IDR 19717.36000
#> 20: 2026-12-18      ILS     3.55080
#> 21: 2026-12-18      INR    98.81300
#> 22: 2026-12-18      KRW  1439.74000
#> 23: 2026-12-18      MXN    21.39590
#> 24: 2026-12-18      MYR     4.48070
#> 25: 2026-12-18      NZD     1.99890
#> 26: 2026-12-18      PHP    68.66000
#> 27: 2026-12-18      SGD     1.39330
#> 28: 2026-12-18      THB    36.60800
#> 29: 2026-12-18      ZAR    18.96760
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
