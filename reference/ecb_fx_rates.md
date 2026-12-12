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
#>  1: 2026-12-11      USD     1.08200
#>  2: 2026-12-11      JPY   174.42000
#>  3: 2026-12-11      CZK    24.49500
#>  4: 2026-12-11      DKK     7.47510
#>  5: 2026-12-11      GBP     0.83505
#>  6: 2026-12-11      HUF   368.43000
#>  7: 2026-12-11      PLN     4.46750
#>  8: 2026-12-11      RON     5.34910
#>  9: 2026-12-11      SEK    11.27850
#> 10: 2026-12-11      CHF     0.92970
#> 11: 2026-12-11      ISK   136.80000
#> 12: 2026-12-11      NOK    10.72600
#> 13: 2026-12-11      TRY    55.40640
#> 14: 2026-12-11      AUD     1.65610
#> 15: 2026-12-11      BRL     6.20780
#> 16: 2026-12-11      CAD     1.55240
#> 17: 2026-12-11      CNY     7.22840
#> 18: 2026-12-11      HKD     8.47510
#> 19: 2026-12-11      IDR 19898.95000
#> 20: 2026-12-11      ILS     3.59350
#> 21: 2026-12-11      INR   100.00400
#> 22: 2026-12-11      KRW  1434.19000
#> 23: 2026-12-11      MXN    21.54230
#> 24: 2026-12-11      MYR     4.51520
#> 25: 2026-12-11      NZD     2.00650
#> 26: 2026-12-11      PHP    69.29200
#> 27: 2026-12-11      SGD     1.40240
#> 28: 2026-12-11      THB    36.74500
#> 29: 2026-12-11      ZAR    18.90580
#>           date currency        rate
#>         <Date>   <char>       <num>
# }
```
