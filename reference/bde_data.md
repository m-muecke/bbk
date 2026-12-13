# Fetch Banco de España (BdE) data

Retrieve time series data from the BdE statistics API.

## Usage

``` r
bde_data(key, time_range = NULL, lang = "en")
```

## Source

<https://www.bde.es/webbe/en/estadisticas/recursos/api-estadisticas-bde.html>

## Arguments

- key:

  ([`character()`](https://rdrr.io/r/base/character.html))  
  The series keys to query.

- time_range:

  (`character(1)` \| `integer(1)` \| `NULL`)  
  The time range for the data. Can be an annual range (e.g., `2024`) or
  a frequency-based code:

  - Daily frequency (D): `"3M"` (last 3 months), `"12M"`, `"36M"`

  - Monthly frequency (M): `"30M"`, `"60M"`, `"MAX"` (entire series)

  - Quarterly frequency (Q): `"30M"`, `"60M"`, `"MAX"`

  - Annual frequency (A): `"60M"`, `"MAX"`

  If `NULL` (default), returns the smallest range for the series
  frequency (e.g., `"30M"` for monthly series).

- lang:

  (`character(1)`)  
  Language to query, either `"en"` or `"es"`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested data.

## Details

You can search for the series codes in the
[BIEST](https://app.bde.es/bie_www/bie_wwwias/xml/Arranque.html)
application or in the tables published by the Banco de España.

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
[`bcra_fx_rates()`](https://m-muecke.github.io/bbk/reference/bcra_fx_rates.md),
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
bde_data("D_1NBAF472", time_range = "30M")
#>                    date        key value   freq            title
#>                  <POSc>     <char> <num> <char>           <char>
#>  1: 2026-11-01 09:15:00 D_1NBAF472 3.314      M One-year Euribor
#>  2: 2026-10-01 08:15:00 D_1NBAF472 3.239      M One-year Euribor
#>  3: 2026-09-01 08:15:00 D_1NBAF472 3.247      M One-year Euribor
#>  4: 2026-08-01 08:15:00 D_1NBAF472 2.954      M One-year Euribor
#>  5: 2026-07-01 08:15:00 D_1NBAF472 2.855      M One-year Euribor
#>  6: 2026-06-01 08:15:00 D_1NBAF472 2.798      M One-year Euribor
#>  7: 2026-05-01 08:15:00 D_1NBAF472 2.804      M One-year Euribor
#>  8: 2026-04-01 08:15:00 D_1NBAF472 2.747      M One-year Euribor
#>  9: 2026-03-01 09:15:00 D_1NBAF472 2.565      M One-year Euribor
#> 10: 2026-02-01 09:15:00 D_1NBAF472 2.221      M One-year Euribor
#> 11: 2026-01-01 09:15:00 D_1NBAF472 2.245      M One-year Euribor
#> 12: 2025-12-01 09:15:00 D_1NBAF472 2.267      M One-year Euribor
#> 13: 2025-11-01 09:15:00 D_1NBAF472 2.217      M One-year Euribor
#> 14: 2025-10-01 08:15:00 D_1NBAF472 2.187      M One-year Euribor
#> 15: 2025-09-01 08:15:00 D_1NBAF472 2.172      M One-year Euribor
#> 16: 2025-08-01 08:15:00 D_1NBAF472 2.114      M One-year Euribor
#> 17: 2025-07-01 08:15:00 D_1NBAF472 2.079      M One-year Euribor
#> 18: 2025-06-01 08:15:00 D_1NBAF472 2.081      M One-year Euribor
#> 19: 2025-05-01 08:15:00 D_1NBAF472 2.081      M One-year Euribor
#> 20: 2025-04-01 08:15:00 D_1NBAF472 2.143      M One-year Euribor
#> 21: 2025-03-01 09:15:00 D_1NBAF472 2.398      M One-year Euribor
#> 22: 2025-02-01 09:15:00 D_1NBAF472 2.407      M One-year Euribor
#> 23: 2025-01-01 09:15:00 D_1NBAF472 2.525      M One-year Euribor
#> 24: 2024-12-01 09:15:00 D_1NBAF472 2.436      M One-year Euribor
#> 25: 2024-11-01 09:15:00 D_1NBAF472 2.506      M One-year Euribor
#> 26: 2024-10-01 08:15:00 D_1NBAF472 2.691      M One-year Euribor
#> 27: 2024-09-01 08:15:00 D_1NBAF472 2.936      M One-year Euribor
#> 28: 2024-08-01 08:15:00 D_1NBAF472 3.166      M One-year Euribor
#> 29: 2024-07-01 08:15:00 D_1NBAF472 3.526      M One-year Euribor
#> 30: 2024-06-01 08:15:00 D_1NBAF472 3.650      M One-year Euribor
#> 31: 2024-05-01 08:15:00 D_1NBAF472 3.680      M One-year Euribor
#>                    date        key value   freq            title
#>                  <POSc>     <char> <num> <char>           <char>
#>          description decimals symbol          start_date            end_date
#>               <char>    <int> <char>              <POSc>              <POSc>
#>  1: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  2: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  3: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  4: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  5: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  6: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  7: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  8: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>  9: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 10: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 11: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 12: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 13: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 14: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 15: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 16: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 17: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 18: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 19: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 20: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 21: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 22: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 23: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 24: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 25: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 26: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 27: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 28: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 29: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 30: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#> 31: One-year Euribor        3      % 1999-01-01 09:15:00 2026-11-01 09:15:00
#>          description decimals symbol          start_date            end_date
#>               <char>    <int> <char>              <POSc>              <POSc>
#>                                                       long_description   unit
#>                                                                 <char> <char>
#>  1: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  2: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  3: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  4: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  5: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  6: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  7: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  8: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>  9: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 10: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 11: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 12: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 13: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 14: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 15: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 16: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 17: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 18: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 19: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 20: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 21: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 22: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 23: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 24: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 25: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 26: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 27: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 28: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 29: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 30: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#> 31: Interest rates. Mortgage market reference rates. One-year Euribor.   Rate
#>                                                       long_description   unit
#>                                                                 <char> <char>
#>                                                                                                 source
#>                                                                                                 <char>
#>  1: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  2: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  3: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  4: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  5: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  6: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  7: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  8: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>  9: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 10: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 11: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 12: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 13: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 14: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 15: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 16: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 17: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 18: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 19: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 20: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 21: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 22: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 23: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 24: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 25: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 26: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 27: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 28: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 29: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 30: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#> 31: EURIBOR European Banking Federation\nACI Asociación de Mercados Financieros\nBanco Central Europeo
#>                                                                                                 source
#>                                                                                                 <char>
#>                                                                                                                                                                                                                 notes
#>                                                                                                                                                                                                                <char>
#>  1: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  2: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  3: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  4: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  5: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  6: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  7: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  8: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>  9: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 10: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 11: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 12: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 13: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 14: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 15: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 16: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 17: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 18: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 19: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 20: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 21: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 22: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 23: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 24: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 25: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 26: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 27: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 28: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 29: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 30: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#> 31: Interbank deposit bid rates in the euro area, corresponding to 57 of the most active euro area banks.\nUntil December 1998, synthetic interest rates were calculated on the basis of GDP-weighted national rates.
#>                                                                                                                                                                                                                 notes
#>                                                                                                                                                                                                                <char>
#>                                                                                                              related_series_pdf_table
#>                                                                                                                                <char>
#>  1: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  2: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  3: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  4: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  5: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  6: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  7: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  8: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>  9: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 10: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 11: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 12: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 13: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 14: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 15: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 16: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 17: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 18: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 19: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 20: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 21: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 22: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 23: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 24: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 25: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 26: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 27: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 28: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 29: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 30: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#> 31: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1901e.pdf'>Download the pdf table with related series</a>
#>                                                                                                              related_series_pdf_table
#>                                                                                                                                <char>
#>                                                                                                                related_series_excel_file
#>                                                                                                                                   <char>
#>  1: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  2: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  3: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  4: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  5: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  6: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  7: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  8: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>  9: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 10: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 11: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 12: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 13: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 14: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 15: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 16: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 17: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 18: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 19: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 20: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 21: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 22: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 23: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 24: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 25: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 26: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 27: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 28: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 29: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 30: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#> 31: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be1901.xlsx'>Download the Excel file with related series</a>
#>                                                                                                                related_series_excel_file
#>                                                                                                                                   <char>
bde_data(c("DTNPDE2010_P0000P_PS_APU", "DTNSEC2010_S0000P_APU_SUMAMOVIL"), time_range = "MAX")
#>                     date                             key value   freq
#>                   <POSc>                          <char> <num> <char>
#>   1: 2026-04-01 08:15:00        DTNPDE2010_P0000P_PS_APU 101.4      Q
#>   2: 2026-01-01 09:15:00        DTNPDE2010_P0000P_PS_APU 101.4      Q
#>   3: 2025-10-01 08:15:00        DTNPDE2010_P0000P_PS_APU 100.5      Q
#>   4: 2025-07-01 08:15:00        DTNPDE2010_P0000P_PS_APU 103.0      Q
#>   5: 2025-04-01 08:15:00        DTNPDE2010_P0000P_PS_APU 103.2      Q
#>  ---                                                                 
#> 245: 1996-10-01 08:15:00 DTNSEC2010_S0000P_APU_SUMAMOVIL  -5.9      Q
#> 246: 1996-07-01 08:15:00 DTNSEC2010_S0000P_APU_SUMAMOVIL  -6.5      Q
#> 247: 1996-04-01 08:15:00 DTNSEC2010_S0000P_APU_SUMAMOVIL  -6.8      Q
#> 248: 1996-01-01 09:15:00 DTNSEC2010_S0000P_APU_SUMAMOVIL  -6.5      Q
#> 249: 1995-10-01 09:15:00 DTNSEC2010_S0000P_APU_SUMAMOVIL  -6.8      Q
#>                                          title
#>                                         <char>
#>   1: EDP debt. General government. % of GDP mp
#>   2: EDP debt. General government. % of GDP mp
#>   3: EDP debt. General government. % of GDP mp
#>   4: EDP debt. General government. % of GDP mp
#>   5: EDP debt. General government. % of GDP mp
#>  ---                                          
#> 245:            Deficit. Gen. Gov. % of GDP mp
#> 246:            Deficit. Gen. Gov. % of GDP mp
#> 247:            Deficit. Gen. Gov. % of GDP mp
#> 248:            Deficit. Gen. Gov. % of GDP mp
#> 249:            Deficit. Gen. Gov. % of GDP mp
#>                                                                                   description
#>                                                                                        <char>
#>   1:                           General government debt according to the EDP. Ratio over GDPmp
#>   2:                           General government debt according to the EDP. Ratio over GDPmp
#>   3:                           General government debt according to the EDP. Ratio over GDPmp
#>   4:                           General government debt according to the EDP. Ratio over GDPmp
#>   5:                           General government debt according to the EDP. Ratio over GDPmp
#>  ---                                                                                         
#> 245: General government deficit. Ratio over GDPmp. Cumulative figures for the last 4 quarters
#> 246: General government deficit. Ratio over GDPmp. Cumulative figures for the last 4 quarters
#> 247: General government deficit. Ratio over GDPmp. Cumulative figures for the last 4 quarters
#> 248: General government deficit. Ratio over GDPmp. Cumulative figures for the last 4 quarters
#> 249: General government deficit. Ratio over GDPmp. Cumulative figures for the last 4 quarters
#>      decimals symbol          start_date            end_date
#>         <int> <char>              <POSc>              <POSc>
#>   1:        1      % 1995-01-01 09:15:00 2026-04-01 08:15:00
#>   2:        1      % 1995-01-01 09:15:00 2026-04-01 08:15:00
#>   3:        1      % 1995-01-01 09:15:00 2026-04-01 08:15:00
#>   4:        1      % 1995-01-01 09:15:00 2026-04-01 08:15:00
#>   5:        1      % 1995-01-01 09:15:00 2026-04-01 08:15:00
#>  ---                                                        
#> 245:        1      % 1995-10-01 09:15:00 2026-04-01 08:15:00
#> 246:        1      % 1995-10-01 09:15:00 2026-04-01 08:15:00
#> 247:        1      % 1995-10-01 09:15:00 2026-04-01 08:15:00
#> 248:        1      % 1995-10-01 09:15:00 2026-04-01 08:15:00
#> 249:        1      % 1995-10-01 09:15:00 2026-04-01 08:15:00
#>                                                                                           long_description
#>                                                                                                     <char>
#>   1: General Government. Debt according to EDP. EDP debt. General Government. Ratio over cumulated GDP mp.
#>   2: General Government. Debt according to EDP. EDP debt. General Government. Ratio over cumulated GDP mp.
#>   3: General Government. Debt according to EDP. EDP debt. General Government. Ratio over cumulated GDP mp.
#>   4: General Government. Debt according to EDP. EDP debt. General Government. Ratio over cumulated GDP mp.
#>   5: General Government. Debt according to EDP. EDP debt. General Government. Ratio over cumulated GDP mp.
#>  ---                                                                                                      
#> 245:                    General Government. Deficit. Deficit. National total. Ratio over cumulated GDP mp.
#> 246:                    General Government. Deficit. Deficit. National total. Ratio over cumulated GDP mp.
#> 247:                    General Government. Deficit. Deficit. National total. Ratio over cumulated GDP mp.
#> 248:                    General Government. Deficit. Deficit. National total. Ratio over cumulated GDP mp.
#> 249:                    General Government. Deficit. Deficit. National total. Ratio over cumulated GDP mp.
#>        unit
#>      <char>
#>   1:   Rate
#>   2:   Rate
#>   3:   Rate
#>   4:   Rate
#>   5:   Rate
#>  ---       
#> 245:   Rate
#> 246:   Rate
#> 247:   Rate
#> 248:   Rate
#> 249:   Rate
#>                                                                              source
#>                                                                              <char>
#>   1:                                                                           <NA>
#>   2:                                                                           <NA>
#>   3:                                                                           <NA>
#>   4:                                                                           <NA>
#>   5:                                                                           <NA>
#>  ---                                                                               
#> 245: General Comptroller of the State Administration. National Statistics Institute
#> 246: General Comptroller of the State Administration. National Statistics Institute
#> 247: General Comptroller of the State Administration. National Statistics Institute
#> 248: General Comptroller of the State Administration. National Statistics Institute
#> 249: General Comptroller of the State Administration. National Statistics Institute
#>                                                                                                               related_series_pdf_table
#>                                                                                                                                 <char>
#>   1:                                                                                                                              <NA>
#>   2:                                                                                                                              <NA>
#>   3:                                                                                                                              <NA>
#>   4:                                                                                                                              <NA>
#>   5:                                                                                                                              <NA>
#>  ---                                                                                                                                  
#> 245: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1103e.pdf'>Download the pdf table with related series</a>
#> 246: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1103e.pdf'>Download the pdf table with related series</a>
#> 247: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1103e.pdf'>Download the pdf table with related series</a>
#> 248: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1103e.pdf'>Download the pdf table with related series</a>
#> 249: <a href='https://www.bde.es/webbe/en/estadisticas/compartido/datos/pdf/a1103e.pdf'>Download the pdf table with related series</a>
#>                                                                                                                related_series_excel_file
#>                                                                                                                                   <char>
#>   1:                                                                                                                                <NA>
#>   2:                                                                                                                                <NA>
#>   3:                                                                                                                                <NA>
#>   4:                                                                                                                                <NA>
#>   5:                                                                                                                                <NA>
#>  ---                                                                                                                                    
#> 245: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/a1103.xlsx'>Download the Excel file with related series</a>
#> 246: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/a1103.xlsx'>Download the Excel file with related series</a>
#> 247: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/a1103.xlsx'>Download the Excel file with related series</a>
#> 248: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/a1103.xlsx'>Download the Excel file with related series</a>
#> 249: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/a1103.xlsx'>Download the Excel file with related series</a>
bde_data("DEEQ.N.ES.W1.S1.S1.T.B.G._Z._Z._Z.EUR._T._X.N.ALL", time_range = 2024)
#>                   date                                               key  value
#>                 <POSc>                                            <char>  <int>
#> 1: 2024-10-01 08:15:00 DEEQ.N.ES.W1.S1.S1.T.B.G._Z._Z._Z.EUR._T._X.N.ALL  -9428
#> 2: 2024-07-01 08:15:00 DEEQ.N.ES.W1.S1.S1.T.B.G._Z._Z._Z.EUR._T._X.N.ALL -11487
#> 3: 2024-04-01 08:15:00 DEEQ.N.ES.W1.S1.S1.T.B.G._Z._Z._Z.EUR._T._X.N.ALL  -6426
#> 4: 2024-01-01 09:15:00 DEEQ.N.ES.W1.S1.S1.T.B.G._Z._Z._Z.EUR._T._X.N.ALL  -5913
#>      freq     title        description decimals  symbol          start_date
#>    <char>    <char>             <char>    <int>  <char>              <POSc>
#> 1:      Q BP. Goods BP. Goods. Balance        0 M&euro; 1993-01-01 09:15:00
#> 2:      Q BP. Goods BP. Goods. Balance        0 M&euro; 1993-01-01 09:15:00
#> 3:      Q BP. Goods BP. Goods. Balance        0 M&euro; 1993-01-01 09:15:00
#> 4:      Q BP. Goods BP. Goods. Balance        0 M&euro; 1993-01-01 09:15:00
#>               end_date
#>                 <POSc>
#> 1: 2026-04-01 08:15:00
#> 2: 2026-04-01 08:15:00
#> 3: 2026-04-01 08:15:00
#> 4: 2026-04-01 08:15:00
#>                                                 long_description
#>                                                           <char>
#> 1: External statistics. Balance of payments. BP. Goods. Balance.
#> 2: External statistics. Balance of payments. BP. Goods. Balance.
#> 3: External statistics. Balance of payments. BP. Goods. Balance.
#> 4: External statistics. Balance of payments. BP. Goods. Balance.
#>                 unit        source
#>               <char>        <char>
#> 1: Millions of euros Bank of Spain
#> 2: Millions of euros Bank of Spain
#> 3: Millions of euros Bank of Spain
#> 4: Millions of euros Bank of Spain
#>                                                                                                             related_series_pdf_table
#>                                                                                                                               <char>
#> 1: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/pdf/a0206b.pdf'>Download the pdf table with related series</a>
#> 2: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/pdf/a0206b.pdf'>Download the pdf table with related series</a>
#> 3: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/pdf/a0206b.pdf'>Download the pdf table with related series</a>
#> 4: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/pdf/a0206b.pdf'>Download the pdf table with related series</a>
#>                                                                                                               related_series_excel_file
#>                                                                                                                                  <char>
#> 1: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be0206.xlsx'>Download the Excel file with related series</a>
#> 2: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be0206.xlsx'>Download the Excel file with related series</a>
#> 3: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be0206.xlsx'>Download the Excel file with related series</a>
#> 4: <a href='https://www.bde.es/webbe/es/estadisticas/compartido/datos/xlsx/be0206.xlsx'>Download the Excel file with related series</a>
# }
```
