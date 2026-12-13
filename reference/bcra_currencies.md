# Fetch Banco Central de la República Argentina (BCRA) currencies

Retrieve the list of currencies available from the exchange rate
statistics API of the Banco Central de la República Argentina.

## Usage

``` r
bcra_currencies()
```

## Source

<https://www.bcra.gob.ar/en/central-bank-api-catalog/>

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with columns `code` and `name`. Names are in Spanish.

## See also

Other metadata:
[`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md),
[`bbk_dimension()`](https://m-muecke.github.io/bbk/reference/bbk_dimension.md),
[`bbk_metadata()`](https://m-muecke.github.io/bbk/reference/bbk_metadata.md),
[`bcb_currencies()`](https://m-muecke.github.io/bbk/reference/bcb_currencies.md),
[`bcra_series()`](https://m-muecke.github.io/bbk/reference/bcra_series.md),
[`bdf_dimension()`](https://m-muecke.github.io/bbk/reference/bdf_dimension.md),
[`bdp_dataset()`](https://m-muecke.github.io/bbk/reference/bdp_dataset.md),
[`bdp_dimension()`](https://m-muecke.github.io/bbk/reference/bdp_dimension.md),
[`bdp_domain()`](https://m-muecke.github.io/bbk/reference/bdp_domain.md),
[`bdp_series()`](https://m-muecke.github.io/bbk/reference/bdp_series.md),
[`bis_dimension()`](https://m-muecke.github.io/bbk/reference/bis_dimension.md),
[`bis_metadata()`](https://m-muecke.github.io/bbk/reference/bis_metadata.md),
[`boi_dimension()`](https://m-muecke.github.io/bbk/reference/boi_dimension.md),
[`boi_metadata()`](https://m-muecke.github.io/bbk/reference/boi_metadata.md),
[`boj_metadata()`](https://m-muecke.github.io/bbk/reference/boj_metadata.md),
[`cnb_dimension()`](https://m-muecke.github.io/bbk/reference/cnb_dimension.md),
[`cnb_indicators()`](https://m-muecke.github.io/bbk/reference/cnb_indicators.md),
[`cnb_snapshots()`](https://m-muecke.github.io/bbk/reference/cnb_snapshots.md),
[`cnb_tree()`](https://m-muecke.github.io/bbk/reference/cnb_tree.md),
[`ecb_dimension()`](https://m-muecke.github.io/bbk/reference/ecb_dimension.md),
[`ecb_metadata()`](https://m-muecke.github.io/bbk/reference/ecb_metadata.md),
[`nbb_dimension()`](https://m-muecke.github.io/bbk/reference/nbb_dimension.md),
[`nbb_metadata()`](https://m-muecke.github.io/bbk/reference/nbb_metadata.md),
[`nob_dimension()`](https://m-muecke.github.io/bbk/reference/nob_dimension.md),
[`nob_metadata()`](https://m-muecke.github.io/bbk/reference/nob_metadata.md),
[`onb_dimension()`](https://m-muecke.github.io/bbk/reference/onb_dimension.md),
[`onb_frequency()`](https://m-muecke.github.io/bbk/reference/onb_frequency.md),
[`onb_hierarchy()`](https://m-muecke.github.io/bbk/reference/onb_hierarchy.md),
[`onb_metadata()`](https://m-muecke.github.io/bbk/reference/onb_metadata.md),
[`onb_toc()`](https://m-muecke.github.io/bbk/reference/onb_toc.md),
[`sarb_releases()`](https://m-muecke.github.io/bbk/reference/sarb_releases.md),
[`snb_dimension()`](https://m-muecke.github.io/bbk/reference/snb_dimension.md),
[`snb_metadata()`](https://m-muecke.github.io/bbk/reference/snb_metadata.md),
[`snb_toc()`](https://m-muecke.github.io/bbk/reference/snb_toc.md),
[`srb_calendar()`](https://m-muecke.github.io/bbk/reference/srb_calendar.md),
[`srb_series()`](https://m-muecke.github.io/bbk/reference/srb_series.md)

## Examples

``` r
# \donttest{
bcra_currencies()
#>       code                            name
#>     <char>                          <char>
#>  1:    ARS                            PESO
#>  2:    ATS             CHELINES AUSTRIACOS
#>  3:    AUD                 DOLAR AUSTRALIA
#>  4:    AWG    FLORIN (ANTILLAS HOLANDESAS)
#>  5:    BOB                      BOLIVIANOS
#>  6:    BRL                            REAL
#>  7:    CAD                 DOLAR CANADIEN.
#>  8:    CHF                    FRANCO SUIZO
#>  9:    CLP                    PESO CHILENO
#> 10:    CNH     YUAN CNH RENMINBI OFF SHORE
#> 11:    CNY               YUAN CNY RENMINBI
#> 12:    COP                     COLOMBIANOS
#> 13:    CZK                  CORONAS CHECAS
#> 14:    DEM                    MARCO ALEMAN
#> 15:    DKK                 CORONAS DANESAS
#> 16:    ESP                          PESETA
#> 17:    EUR                            EURO
#> 18:    GBP                 LIBRA ESTERLINA
#> 19:    HKD                 DOLAR HONG KONG
#> 20:    ILS                   LIBRA ISRAELI
#> 21:    INR                   RUPIA (INDIA)
#> 22:    ITL                   LIRA ITALIANA
#> 23:    JPY                            YENS
#> 24:    MXP                   PESO MEXICANO
#> 25:    NIO            CORDOBA NICARAGUENSE
#> 26:    NIO                        CORDOBAS
#> 27:    NOK                 CORONAS NORUEGA
#> 28:    NZD               DOLAR NEOZELANDES
#> 29:    PEN                           SOLES
#> 30:    PYG                       GUARANIES
#> 31:    REF       DOLAR REFERENCIA COM 3500
#> 32:    RSD                    DINAR SERBIA
#> 33:    RUB                           RUSIA
#> 34:    SEK                  CORONAS SUECAS
#> 35:    SGD               DOLAR DE SINGAPUR
#> 36:    TRY                      LIRA TURCA
#> 37:    USD                  DOLAR E.E.U.U.
#> 38:    UYU                   PESO URUGUAYO
#> 39:    VEB                       BOLIVARES
#> 40:    VND DONG VIETNAM (c/1.000 unidades)
#> 41:    XAG               PLATA - ONZA TROY
#> 42:    XAU               ORO FINO (1 ONZA)
#> 43:    XDR                             DEG
#> 44:    ZAR                        RAND SUD
#>       code                            name
#>     <char>                          <char>
# }
```
