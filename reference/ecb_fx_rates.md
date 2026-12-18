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
#>  1: 2026-12-17      USD     1.07110
#>  2: 2026-12-17      JPY   172.65000
#>  3: 2026-12-17      CZK    24.49500
#>  4: 2026-12-17      DKK     7.47580
#>  5: 2026-12-17      GBP     0.83848
#>  6: 2026-12-17      HUF   365.68000
#>  7: 2026-12-17      PLN     4.45650
#>  8: 2026-12-17      RON     5.34920
#>  9: 2026-12-17      SEK    11.33550
#> 10: 2026-12-17      CHF     0.93020
#> 11: 2026-12-17      ISK   136.40000
#> 12: 2026-12-17      NOK    10.76000
#> 13: 2026-12-17      TRY    54.95520
#> 14: 2026-12-17      AUD     1.66310
#> 15: 2026-12-17      BRL     6.12740
#> 16: 2026-12-17      CAD     1.54650
#> 17: 2026-12-17      CNY     7.18180
#> 18: 2026-12-17      HKD     8.39040
#> 19: 2026-12-17      IDR 19759.17000
#> 20: 2026-12-17      ILS     3.60330
#> 21: 2026-12-17      INR    98.86400
#> 22: 2026-12-17      KRW  1440.18000
#> 23: 2026-12-17      MXN    21.26840
#> 24: 2026-12-17      MYR     4.47990
#> 25: 2026-12-17      NZD     2.00710
#> 26: 2026-12-17      PHP    68.70900
#> 27: 2026-12-17      SGD     1.39420
#> 28: 2026-12-17      THB    36.45500
#> 29: 2026-12-17      ZAR    18.93610
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
