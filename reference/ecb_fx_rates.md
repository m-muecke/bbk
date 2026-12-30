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
#>  1: 2026-12-30      USD     1.05970
#>  2: 2026-12-30      JPY   172.23000
#>  3: 2026-12-30      CZK    24.48900
#>  4: 2026-12-30      DKK     7.47580
#>  5: 2026-12-30      GBP     0.83448
#>  6: 2026-12-30      HUF   363.48000
#>  7: 2026-12-30      PLN     4.43950
#>  8: 2026-12-30      RON     5.34970
#>  9: 2026-12-30      SEK    11.23250
#> 10: 2026-12-30      CHF     0.92100
#> 11: 2026-12-30      ISK   135.20000
#> 12: 2026-12-30      NOK    10.62250
#> 13: 2026-12-30      TRY    54.78890
#> 14: 2026-12-30      AUD     1.63700
#> 15: 2026-12-30      BRL     6.01040
#> 16: 2026-12-30      CAD     1.53030
#> 17: 2026-12-30      CNY     7.05980
#> 18: 2026-12-30      HKD     8.30970
#> 19: 2026-12-30      IDR 19604.82000
#> 20: 2026-12-30      ILS     3.52110
#> 21: 2026-12-30      INR    99.27250
#> 22: 2026-12-30      KRW  1413.00000
#> 23: 2026-12-30      MXN    21.11840
#> 24: 2026-12-30      MYR     4.41630
#> 25: 2026-12-30      NZD     1.98090
#> 26: 2026-12-30      PHP    68.17500
#> 27: 2026-12-30      SGD     1.38000
#> 28: 2026-12-30      THB    36.03500
#> 29: 2026-12-30      ZAR    19.01090
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
