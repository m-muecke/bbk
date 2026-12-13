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
#>  1: 2026-12-11      ARS                            PESO    0.000000
#>  2: 2026-12-11      AUD                 DOLAR AUSTRALIA 1062.596700
#>  3: 2026-12-11      AWG    FLORIN (ANTILLAS HOLANDESAS)  910.055866
#>  4: 2026-12-11      BOB                      BOLIVIANOS  135.750000
#>  5: 2026-12-11      BRL                            REAL  283.704000
#>  6: 2026-12-11      CAD                 DOLAR CANADIEN. 1132.744594
#>  7: 2026-12-11      CHF                    FRANCO SUIZO 1888.476698
#>  8: 2026-12-11      CLP                    PESO CHILENO    1.592002
#>  9: 2026-12-11      CNH     YUAN CNH RENMINBI OFF SHORE  243.658011
#> 10: 2026-12-11      CNY               YUAN CNY RENMINBI  243.800230
#> 11: 2026-12-11      COP                     COLOMBIANOS    0.466627
#> 12: 2026-12-11      CZK                  CORONAS CHECAS   71.711569
#> 13: 2026-12-11      DKK                 CORONAS DANESAS  234.797273
#> 14: 2026-12-11      EUR                            EURO 1755.084600
#> 15: 2026-12-11      GBP                 LIBRA ESTERLINA 2102.061600
#> 16: 2026-12-11      HKD                 DOLAR HONG KONG  208.038006
#> 17: 2026-12-11      ILS                   LIBRA ISRAELI  491.180461
#> 18: 2026-12-11      INR                   RUPIA (INDIA)   17.624148
#> 19: 2026-12-11      JPY                            YENS   10.093562
#> 20: 2026-12-11      MXP                   PESO MEXICANO   81.975463
#> 21: 2026-12-11      NIO            CORDOBA NICARAGUENSE   44.213200
#> 22: 2026-12-11      NOK                 CORONAS NORUEGA  163.270624
#> 23: 2026-12-11      NZD               DOLAR NEOZELANDES  876.239100
#> 24: 2026-12-11      PEN                           SOLES  470.333478
#> 25: 2026-12-11      PYG                       GUARANIES    0.257925
#> 26: 2026-12-11      REF       DOLAR REFERENCIA COM 3500 1629.139300
#> 27: 2026-12-11      RSD                    DINAR SERBIA   14.908858
#> 28: 2026-12-11      RUB                           RUSIA   19.683826
#> 29: 2026-12-11      SEK                  CORONAS SUECAS  155.730182
#> 30: 2026-12-11      SGD               DOLAR DE SINGAPUR 1255.491329
#> 31: 2026-12-11      TRY                      LIRA TURCA   31.812492
#> 32: 2026-12-11      USD                  DOLAR E.E.U.U. 1629.000000
#> 33: 2026-12-11      UYU                   PESO URUGUAYO   39.224657
#> 34: 2026-12-11      VEB                       BOLIVARES    1.745603
#> 35: 2026-12-11      VND DONG VIETNAM (C/1.000 UNIDADES)   62.466447
#> 36: 2026-12-11      XAG               PLATA - ONZA TROY    0.000000
#> 37: 2026-12-11      XAU               ORO FINO (1 ONZA)    0.000000
#> 38: 2026-12-11      XDR                             DEG 2175.448050
#> 39: 2026-12-11      ZAR                        RAND SUD   93.302175
#>           date currency                            name        rate
#>         <Date>   <char>                          <char>       <num>
#>         usd_rate
#>            <num>
#>  1: 6.140000e-04
#>  2: 6.523000e-01
#>  3: 5.586590e-01
#>  4: 8.333300e-02
#>  5: 1.741580e-01
#>  6: 6.953620e-01
#>  7: 1.159286e+00
#>  8: 9.770000e-04
#>  9: 1.495750e-01
#> 10: 1.496630e-01
#> 11: 2.860000e-04
#> 12: 4.402200e-02
#> 13: 1.441360e-01
#> 14: 1.077400e+00
#> 15: 1.290400e+00
#> 16: 1.277090e-01
#> 17: 3.015230e-01
#> 18: 1.081900e-02
#> 19: 6.196000e-03
#> 20: 5.032300e-02
#> 21: 2.714100e-02
#> 22: 1.002280e-01
#> 23: 5.379000e-01
#> 24: 2.887250e-01
#> 25: 1.580000e-04
#> 26: 0.000000e+00
#> 27: 9.152000e-03
#> 28: 1.208300e-02
#> 29: 9.559900e-02
#> 30: 7.707130e-01
#> 31: 1.952900e-02
#> 32: 0.000000e+00
#> 33: 2.407900e-02
#> 34: 1.071580e-03
#> 35: 3.834600e-02
#> 36: 4.358520e+01
#> 37: 3.722650e+03
#> 38: 1.335450e+00
#> 39: 5.727600e-02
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
