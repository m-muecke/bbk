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
#>  1: 2026-12-21      USD     1.07070
#>  2: 2026-12-21      JPY   173.05000
#>  3: 2026-12-21      CZK    24.49100
#>  4: 2026-12-21      DKK     7.47570
#>  5: 2026-12-21      GBP     0.83743
#>  6: 2026-12-21      HUF   365.40000
#>  7: 2026-12-21      PLN     4.42530
#>  8: 2026-12-21      RON     5.34880
#>  9: 2026-12-21      SEK    11.24650
#> 10: 2026-12-21      CHF     0.92770
#> 11: 2026-12-21      ISK   136.30000
#> 12: 2026-12-21      NOK    10.65350
#> 13: 2026-12-21      TRY    55.07480
#> 14: 2026-12-21      AUD     1.65170
#> 15: 2026-12-21      BRL     6.07680
#> 16: 2026-12-21      CAD     1.54310
#> 17: 2026-12-21      CNY     7.17820
#> 18: 2026-12-21      HKD     8.38400
#> 19: 2026-12-21      IDR 19679.73000
#> 20: 2026-12-21      ILS     3.56010
#> 21: 2026-12-21      INR    98.90600
#> 22: 2026-12-21      KRW  1427.52000
#> 23: 2026-12-21      MXN    21.38990
#> 24: 2026-12-21      MYR     4.48300
#> 25: 2026-12-21      NZD     1.99530
#> 26: 2026-12-21      PHP    68.82400
#> 27: 2026-12-21      SGD     1.39340
#> 28: 2026-12-21      THB    36.58600
#> 29: 2026-12-21      ZAR    18.98170
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
