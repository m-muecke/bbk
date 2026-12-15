# Fetch Banco Central de la República Argentina (BCRA) series

Retrieve the series available from the monetary statistics API of the
Banco Central de la República Argentina.

## Usage

``` r
bcra_series()
```

## Source

<https://www.bcra.gob.ar/en/central-bank-api-catalog/>

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with one row per series. The `key` column holds the series ID that
[`bcra_data()`](https://m-muecke.github.io/bbk/reference/bcra_data.md)
accepts. Titles, categories, and units are in Spanish.

## See also

Other metadata:
[`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md),
[`bbk_dimension()`](https://m-muecke.github.io/bbk/reference/bbk_dimension.md),
[`bbk_metadata()`](https://m-muecke.github.io/bbk/reference/bbk_metadata.md),
[`bcb_currencies()`](https://m-muecke.github.io/bbk/reference/bcb_currencies.md),
[`bcra_currencies()`](https://m-muecke.github.io/bbk/reference/bcra_currencies.md),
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
bcra_series()
#> iterating ■■■■■■■■■■■■■■■■                  50% | ETA:  2s
#> iterating ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■  100% | ETA:  0s
#>         key
#>       <int>
#>    1:     1
#>    2:     4
#>    3:     5
#>    4:     7
#>    5:     8
#>   ---      
#> 4033:  4056
#> 4034:  4057
#> 4035:  4058
#> 4036:  4059
#> 4037:  4060
#>                                                                                                                                    title
#>                                                                                                                                   <char>
#>    1:                                                                                                           Reservas internacionales
#>    2:                                                                                       Tipo de cambio minorista (promedio vendedor)
#>    3:                                                                                             Tipo de cambio mayorista de referencia
#>    4:                                                                                          Tasa de interés BADLAR de bancos privados
#>    5:                                                                                           Tasa de interés TM20 de bancos privados 
#>   ---                                                                                                                                   
#> 4033:                       Tasa de interés de adelantos en cuenta corriente otorgados a PyMEs a tasa fija distinta de cero, con acuerdo
#> 4034:                               Tasa de interés de adelantos en cuenta corriente otorgados a personas jurídicas no PyMEs a tasa fija
#> 4035:              Tasa de interés de adelantos en cuenta corriente otorgados a personas jurídicas no PyMEs a tasa fija distinta de cero
#> 4036: Tasa de interés de adelantos en cuenta corriente otorgados a personas jurídicas no PyMEs a tasa fija distinta de cero, sin acuerdo
#> 4037: Tasa de interés de adelantos en cuenta corriente otorgados a personas jurídicas no PyMEs a tasa fija distinta de cero, con acuerdo
#>                            category            type    freq
#>                              <char>          <char>  <char>
#>    1:         Principales Variables          Saldos   daily
#>    2:         Principales Variables  Tipo de cambio   daily
#>    3:         Principales Variables  Tipo de cambio   daily
#>    4:         Principales Variables Tasa de interés   daily
#>    5:         Principales Variables Tasa de interés   daily
#>   ---                                                      
#> 4033: Tasas de interés de préstamos Tasa de interés monthly
#> 4034: Tasas de interés de préstamos Tasa de interés monthly
#> 4035: Tasas de interés de préstamos Tasa de interés monthly
#> 4036: Tasas de interés de préstamos Tasa de interés monthly
#> 4037: Tasas de interés de préstamos Tasa de interés monthly
#>                                            unit currency first_date  last_date
#>                                          <char>   <char>     <Date>     <Date>
#>    1:                        En millones de USD       ME 1996-01-03 2026-12-10
#>    2: Pesos argentinos por dólar estadounidense       ML 2010-06-01 2026-12-14
#>    3: Pesos argentinos por dólar estadounidense       ML 2002-03-04 2026-12-14
#>    4:               En porcentaje nominal anual       ML 1999-01-04 2026-12-11
#>    5:               En porcentaje nominal anual       ML 2017-01-02 2026-12-11
#>   ---                                                                         
#> 4033:               En porcentaje nominal anual       ME 2010-07-31       <NA>
#> 4034:               En porcentaje nominal anual       ME 2010-07-31 2026-11-30
#> 4035:               En porcentaje nominal anual       ME 2010-07-31 2026-11-30
#> 4036:               En porcentaje nominal anual       ME 2010-07-31 2026-11-30
#> 4037:               En porcentaje nominal anual       ME 2010-07-31       <NA>
#>       last_value
#>            <num>
#>    1: 49601.0000
#>    2:  1654.5100
#>    3:  1629.4082
#>    4:    22.8750
#>    5:    23.4375
#>   ---           
#> 4033:         NA
#> 4034:     5.2800
#> 4035:    13.5100
#> 4036:    13.5100
#> 4037:         NA
# }
```
