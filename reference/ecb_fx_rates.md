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
#>  1: 2026-12-15      USD     1.07330
#>  2: 2026-12-15      JPY   173.92000
#>  3: 2026-12-15      CZK    24.49400
#>  4: 2026-12-15      DKK     7.47580
#>  5: 2026-12-15      GBP     0.83685
#>  6: 2026-12-15      HUF   368.45000
#>  7: 2026-12-15      PLN     4.46550
#>  8: 2026-12-15      RON     5.34630
#>  9: 2026-12-15      SEK    11.34650
#> 10: 2026-12-15      CHF     0.93210
#> 11: 2026-12-15      ISK   136.60000
#> 12: 2026-12-15      NOK    10.84500
#> 13: 2026-12-15      TRY    55.00710
#> 14: 2026-12-15      AUD     1.66610
#> 15: 2026-12-15      BRL     6.20640
#> 16: 2026-12-15      CAD     1.54900
#> 17: 2026-12-15      CNY     7.18960
#> 18: 2026-12-15      HKD     8.40800
#> 19: 2026-12-15      IDR 19765.89000
#> 20: 2026-12-15      ILS     3.60250
#> 21: 2026-12-15      INR    98.73850
#> 22: 2026-12-15      KRW  1439.89000
#> 23: 2026-12-15      MXN    21.23250
#> 24: 2026-12-15      MYR     4.48640
#> 25: 2026-12-15      NZD     2.00540
#> 26: 2026-12-15      PHP    68.75900
#> 27: 2026-12-15      SGD     1.39630
#> 28: 2026-12-15      THB    36.46000
#> 29: 2026-12-15      ZAR    18.87280
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
