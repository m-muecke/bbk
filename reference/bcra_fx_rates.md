# Fetch Banco Central de la República Argentina (BCRA) exchange rates

Retrieve the official exchange rates of the Argentine peso from the
exchange rate statistics API of the Banco Central de la República
Argentina.

## Usage

``` r
bcra_fx_rates(currency = NULL, start_date = NULL, end_date = NULL)
```

## Source

<https://www.bcra.gob.ar/en/central-bank-api-catalog/>

## Arguments

- currency:

  (`character(1)` \| `NULL`)  
  ISO 4217 currency code (e.g. `"USD"`). If `NULL`, the rates of all
  currencies on `start_date` are returned. See
  [`bcra_currencies()`](https://m-muecke.github.io/bbk/reference/bcra_currencies.md)
  for the available currencies. Default `NULL`.

- start_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  Start date of the data (e.g., `"2024-01-01"`). If both dates are
  `NULL`, the latest rates are returned. Default `NULL`.

- end_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  End date of the data, in the same format as `start_date`. Requires
  `currency`, because the API returns all currencies for a single day
  only. If `NULL` and `start_date` is supplied, data up to the latest
  available date is returned. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested exchange rates. The `rate` column holds the Argentine
pesos per unit of the currency and `usd_rate` the US dollars per unit of
the currency. Currency names are in Spanish.

## See also

Other data:
[`banxico_data()`](https://m-muecke.github.io/bbk/reference/banxico_data.md),
[`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
[`bbk_series()`](https://m-muecke.github.io/bbk/reference/bbk_series.md),
[`bcb_data()`](https://m-muecke.github.io/bbk/reference/bcb_data.md),
[`bcb_expectations()`](https://m-muecke.github.io/bbk/reference/bcb_expectations.md),
[`bcb_fx_rates()`](https://m-muecke.github.io/bbk/reference/bcb_fx_rates.md),
[`bcb_inflation()`](https://m-muecke.github.io/bbk/reference/bcb_inflation.md),
[`bcb_selic()`](https://m-muecke.github.io/bbk/reference/bcb_selic.md),
[`bcb_top5()`](https://m-muecke.github.io/bbk/reference/bcb_top5.md),
[`bcra_data()`](https://m-muecke.github.io/bbk/reference/bcra_data.md),
[`bde_data()`](https://m-muecke.github.io/bbk/reference/bde_data.md),
[`bde_latest()`](https://m-muecke.github.io/bbk/reference/bde_latest.md),
[`bdf_codelist()`](https://m-muecke.github.io/bbk/reference/bdf_codelist.md),
[`bdf_data()`](https://m-muecke.github.io/bbk/reference/bdf_data.md),
[`bdf_dataset()`](https://m-muecke.github.io/bbk/reference/bdf_dataset.md),
[`bdp_data()`](https://m-muecke.github.io/bbk/reference/bdp_data.md),
[`bis_data()`](https://m-muecke.github.io/bbk/reference/bis_data.md),
[`boc_data()`](https://m-muecke.github.io/bbk/reference/boc_data.md),
[`boe_data()`](https://m-muecke.github.io/bbk/reference/boe_data.md),
[`boi_data()`](https://m-muecke.github.io/bbk/reference/boi_data.md),
[`boj_data()`](https://m-muecke.github.io/bbk/reference/boj_data.md),
[`cnb_czeonia()`](https://m-muecke.github.io/bbk/reference/cnb_czeonia.md),
[`cnb_data()`](https://m-muecke.github.io/bbk/reference/cnb_data.md),
[`cnb_fx_averages()`](https://m-muecke.github.io/bbk/reference/cnb_fx_averages.md),
[`cnb_fx_forwards()`](https://m-muecke.github.io/bbk/reference/cnb_fx_forwards.md),
[`cnb_fx_other_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_other_rates.md),
[`cnb_fx_rates()`](https://m-muecke.github.io/bbk/reference/cnb_fx_rates.md),
[`cnb_omo()`](https://m-muecke.github.io/bbk/reference/cnb_omo.md),
[`cnb_pribor()`](https://m-muecke.github.io/bbk/reference/cnb_pribor.md),
[`cnb_skd()`](https://m-muecke.github.io/bbk/reference/cnb_skd.md),
[`ecb_data()`](https://m-muecke.github.io/bbk/reference/ecb_data.md),
[`nbb_data()`](https://m-muecke.github.io/bbk/reference/nbb_data.md),
[`nbp_fx_rates()`](https://m-muecke.github.io/bbk/reference/nbp_fx_rates.md),
[`nbp_gold()`](https://m-muecke.github.io/bbk/reference/nbp_gold.md),
[`nob_data()`](https://m-muecke.github.io/bbk/reference/nob_data.md),
[`nyfed_rates()`](https://m-muecke.github.io/bbk/reference/nyfed_rates.md),
[`nyfed_repo()`](https://m-muecke.github.io/bbk/reference/nyfed_repo.md),
[`nyfed_soma()`](https://m-muecke.github.io/bbk/reference/nyfed_soma.md),
[`onb_data()`](https://m-muecke.github.io/bbk/reference/onb_data.md),
[`sarb_data()`](https://m-muecke.github.io/bbk/reference/sarb_data.md),
[`sarb_indicators()`](https://m-muecke.github.io/bbk/reference/sarb_indicators.md),
[`sarb_rates()`](https://m-muecke.github.io/bbk/reference/sarb_rates.md),
[`sarb_release_data()`](https://m-muecke.github.io/bbk/reference/sarb_release_data.md),
[`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md),
[`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
[`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
[`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md),
[`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)

## Examples

``` r
# \donttest{
# latest rates for all currencies
bcra_fx_rates()
#>           date currency                            name        rate
#>         <Date>   <char>                          <char>       <num>
#>  1: 2026-12-14      ARS                            PESO    0.000000
#>  2: 2026-12-14      AUD                 DOLAR AUSTRALIA 1051.030800
#>  3: 2026-12-14      AWG    FLORIN (ANTILLAS HOLANDESAS)  910.055866
#>  4: 2026-12-14      BOB                      BOLIVIANOS  135.750000
#>  5: 2026-12-14      BRL                            REAL  281.692576
#>  6: 2026-12-14      CAD                 DOLAR CANADIEN. 1128.819902
#>  7: 2026-12-14      CHF                    FRANCO SUIZO 1880.193906
#>  8: 2026-12-14      CLP                    PESO CHILENO    1.577266
#>  9: 2026-12-14      CNH     YUAN CNH RENMINBI OFF SHORE  243.148845
#> 10: 2026-12-14      CNY               YUAN CNY RENMINBI  243.235979
#> 11: 2026-12-14      COP                     COLOMBIANOS    0.464137
#> 12: 2026-12-14      CZK                  CORONAS CHECAS   71.379433
#> 13: 2026-12-14      DKK                 CORONAS DANESAS  234.129094
#> 14: 2026-12-14      EUR                            EURO 1750.197600
#> 15: 2026-12-14      GBP                 LIBRA ESTERLINA 2092.776300
#> 16: 2026-12-14      HKD                 DOLAR HONG KONG  207.929133
#> 17: 2026-12-14      ILS                   LIBRA ISRAELI  486.675430
#> 18: 2026-12-14      INR                   RUPIA (INDIA)   17.670988
#> 19: 2026-12-14      JPY                            YENS   10.072966
#> 20: 2026-12-14      MXP                   PESO MEXICANO   82.135834
#> 21: 2026-12-14      NIO            CORDOBA NICARAGUENSE   44.164055
#> 22: 2026-12-14      NOK                 CORONAS NORUEGA  161.785299
#> 23: 2026-12-14      NZD               DOLAR NEOZELANDES  871.026300
#> 24: 2026-12-14      PEN                           SOLES  468.655600
#> 25: 2026-12-14      PYG                       GUARANIES    0.256410
#> 26: 2026-12-14      REF       DOLAR REFERENCIA COM 3500 1629.408200
#> 27: 2026-12-14      RSD                    DINAR SERBIA   14.858827
#> 28: 2026-12-14      RUB                           RUSIA   19.580786
#> 29: 2026-12-14      SEK                  CORONAS SUECAS  154.385632
#> 30: 2026-12-14      SGD               DOLAR DE SINGAPUR 1253.559061
#> 31: 2026-12-14      TRY                      LIRA TURCA   31.796658
#> 32: 2026-12-14      USD                  DOLAR E.E.U.U. 1629.000000
#> 33: 2026-12-14      UYU                   PESO URUGUAYO   39.146891
#> 34: 2026-12-14      VEB                       BOLIVARES    1.745567
#> 35: 2026-12-14      VND DONG VIETNAM (C/1.000 UNIDADES)   62.523989
#> 36: 2026-12-14      XAG               PLATA - ONZA TROY    0.000000
#> 37: 2026-12-14      XAU               ORO FINO (1 ONZA)    0.000000
#> 38: 2026-12-14      XDR                             DEG 2169.013500
#> 39: 2026-12-14      ZAR                        RAND SUD   92.333330
#>           date currency                            name        rate
#>         <Date>   <char>                          <char>       <num>
#>         usd_rate
#>            <num>
#>  1: 6.140000e-04
#>  2: 6.452000e-01
#>  3: 5.586590e-01
#>  4: 8.333300e-02
#>  5: 1.729240e-01
#>  6: 6.929530e-01
#>  7: 1.154201e+00
#>  8: 9.680000e-04
#>  9: 1.492630e-01
#> 10: 1.493160e-01
#> 11: 2.850000e-04
#> 12: 4.381800e-02
#> 13: 1.437260e-01
#> 14: 1.074400e+00
#> 15: 1.284700e+00
#> 16: 1.276420e-01
#> 17: 2.987570e-01
#> 18: 1.084800e-02
#> 19: 6.184000e-03
#> 20: 5.042100e-02
#> 21: 2.711100e-02
#> 22: 9.931600e-02
#> 23: 5.347000e-01
#> 24: 2.876950e-01
#> 25: 1.570000e-04
#> 26: 0.000000e+00
#> 27: 9.121000e-03
#> 28: 1.202000e-02
#> 29: 9.477300e-02
#> 30: 7.695270e-01
#> 31: 1.951900e-02
#> 32: 0.000000e+00
#> 33: 2.403100e-02
#> 34: 1.071560e-03
#> 35: 3.838200e-02
#> 36: 4.199100e+01
#> 37: 3.662720e+03
#> 38: 1.331500e+00
#> 39: 5.668100e-02
#>         usd_rate
#>            <num>

# US dollar rates for a date range
bcra_fx_rates("USD", start_date = "2024-01-01", end_date = "2024-01-31")
#>           date currency           name  rate usd_rate
#>         <Date>   <char>         <char> <num>    <num>
#>  1: 2024-01-02      USD DOLAR E.E.U.U. 810.7        0
#>  2: 2024-01-03      USD DOLAR E.E.U.U. 811.1        0
#>  3: 2024-01-04      USD DOLAR E.E.U.U. 811.7        0
#>  4: 2024-01-05      USD DOLAR E.E.U.U. 812.2        0
#>  5: 2024-01-08      USD DOLAR E.E.U.U. 813.8        0
#>  6: 2024-01-09      USD DOLAR E.E.U.U. 814.4        0
#>  7: 2024-01-10      USD DOLAR E.E.U.U. 814.9        0
#>  8: 2024-01-11      USD DOLAR E.E.U.U. 815.4        0
#>  9: 2024-01-12      USD DOLAR E.E.U.U. 816.0        0
#> 10: 2024-01-15      USD DOLAR E.E.U.U. 817.6        0
#> 11: 2024-01-16      USD DOLAR E.E.U.U. 818.1        0
#> 12: 2024-01-17      USD DOLAR E.E.U.U. 818.6        0
#> 13: 2024-01-18      USD DOLAR E.E.U.U. 819.2        0
#> 14: 2024-01-19      USD DOLAR E.E.U.U. 819.7        0
#> 15: 2024-01-22      USD DOLAR E.E.U.U. 821.4        0
#> 16: 2024-01-23      USD DOLAR E.E.U.U. 821.9        0
#> 17: 2024-01-24      USD DOLAR E.E.U.U. 822.4        0
#> 18: 2024-01-25      USD DOLAR E.E.U.U. 823.0        0
#> 19: 2024-01-26      USD DOLAR E.E.U.U. 823.5        0
#> 20: 2024-01-29      USD DOLAR E.E.U.U. 825.2        0
#> 21: 2024-01-30      USD DOLAR E.E.U.U. 825.7        0
#> 22: 2024-01-31      USD DOLAR E.E.U.U. 826.4        0
#>           date currency           name  rate usd_rate
#>         <Date>   <char>         <char> <num>    <num>
# }
```
