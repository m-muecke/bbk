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
#>  1: 2026-12-04      USD     1.08010
#>  2: 2026-12-04      JPY   173.95000
#>  3: 2026-12-04      CZK    24.39800
#>  4: 2026-12-04      DKK     7.47310
#>  5: 2026-12-04      GBP     0.83413
#>  6: 2026-12-04      HUF   369.65000
#>  7: 2026-12-04      PLN     4.44900
#>  8: 2026-12-04      RON     5.34960
#>  9: 2026-12-04      SEK    11.23600
#> 10: 2026-12-04      CHF     0.92230
#> 11: 2026-12-04      ISK   137.00000
#> 12: 2026-12-04      NOK    10.74850
#> 13: 2026-12-04      TRY    55.08200
#> 14: 2026-12-04      AUD     1.64440
#> 15: 2026-12-04      BRL     6.16040
#> 16: 2026-12-04      CAD     1.54120
#> 17: 2026-12-04      CNY     7.20490
#> 18: 2026-12-04      HKD     8.46130
#> 19: 2026-12-04      IDR 19880.54000
#> 20: 2026-12-04      ILS     3.54880
#> 21: 2026-12-04      INR   100.42700
#> 22: 2026-12-04      KRW  1425.57000
#> 23: 2026-12-04      MXN    21.39020
#> 24: 2026-12-04      MYR     4.52350
#> 25: 2026-12-04      NZD     2.01170
#> 26: 2026-12-04      PHP    69.21300
#> 27: 2026-12-04      SGD     1.40020
#> 28: 2026-12-04      THB    36.78300
#> 29: 2026-12-04      ZAR    18.88900
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
