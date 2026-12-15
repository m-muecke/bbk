# Fetch South African Reserve Bank (SARB) rates

Retrieve the latest value of selected interest rates, exchange rates,
and price indices from the South African Reserve Bank web API.

## Usage

``` r
sarb_rates(type = "home")
```

## Source

<https://custom.resbank.co.za/SarbWebApi/swagger/index.html>

## Arguments

- type:

  (`character(1)`)  
  The set of rates to query. One of:

  - `"home"`: the key rates shown on the SARB home page, such as
    inflation, the policy rate, and the main exchange rates.

  - `"market"`: current money market rates, capital market rates,
    exchange rates, and the gold price.

  - `"cpd"`: the interest rates of the Corporation for Public Deposits.

  - `"fx_daily"`: daily exchange rates of the rand and other daily
    interest rates.

  - `"fx_monthly"`: monthly effective exchange rates of the rand and
    other monthly interest rates.

  Default `"home"`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the latest value of each rate. The `key` column holds the series
key that
[`sarb_data()`](https://m-muecke.github.io/bbk/reference/sarb_data.md)
accepts.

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
[`sarb_release_data()`](https://m-muecke.github.io/bbk/reference/sarb_release_data.md),
[`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md),
[`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
[`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
[`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md),
[`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)

## Examples

``` r
# \donttest{
sarb_rates()
#>           date      key   value                               title
#>         <Date>   <char>   <num>                              <char>
#>  1: 2026-11-30 CPI1000F  5.4000                                 CPI
#>  2: 2026-10-31 PPI1000F  8.1238                                 PPI
#>  3: 2026-12-15 MMRD002A  7.2500                    SARB Policy Rate
#>  4: 2026-12-15 MMRD000A 10.7500                  Prime lending rate
#>  5: 2026-12-14 MMRD708A  7.7700 8.00% 2030 (R2030) (closing yields)
#>  6: 2026-12-14 MMRD709A  8.5900  6.25% 2036 (R209) (closing yields)
#>  7: 2026-12-14 MMRD851A  7.2480                               Sabor
#>  8: 2026-12-14 MMRD855A  7.1080                             Zaronia
#>  9: 2026-12-15 EXCX135D 17.5563                  Rand per US Dollar
#> 10: 2026-12-15 EXCZ001D 22.5493              Rand per British Pound
#> 11: 2026-12-15 EXCZ002D 18.8564                       Rand per Euro
#> 12: 2026-12-15 EXCZ120D  0.1085               Rand per Japanese Yen
#> 13: 2026-12-15 EER5504A 95.9401     Nominal effective exchange rate
#>               section
#>                <char>
#>  1:   Inflation rates
#>  2:   Inflation rates
#>  3:    Interest rates
#>  4:    Interest rates
#>  5:    Interest rates
#>  6:    Interest rates
#>  7:    Interest rates
#>  8:    Interest rates
#>  9:    Exchange rates
#> 10:    Exchange rates
#> 11:    Exchange rates
#> 12:    Exchange rates
#> 13: Nominal Effective

sarb_rates("fx_daily")
#>           date      key   value                                       title
#>         <Date>   <char>   <num>                                      <char>
#>  1: 2026-12-15 EXCX135D 17.5563                          Rand per US Dollar
#>  2: 2026-12-15 EXCZ001D 22.5493                      Rand per British Pound
#>  3: 2026-12-15 EXCZ002D 18.8564                               Rand per Euro
#>  4: 2026-12-15 EXCB080D  0.0882                  Australia: Dollar per Rand
#>  5: 2026-12-15 EXCB051D  0.8155                     Botswana: Pula per Rand
#>  6: 2026-12-15 EXCB036D  0.3282                       Brazil: Real per Rand
#>  7: 2026-12-15 EXCB031D  0.0821                     Canada: Dollar per Rand
#>  8: 2026-12-15 EXCB121D  0.3815                        China: Yuan per Rand
#>  9: 2026-12-15 EXCB003D  0.3965                     Denmark: Krone per Rand
#> 10: 2026-12-15 EXCB122D  0.4461                  Hong Kong: Dollar per Rand
#> 11: 2026-12-15 EXCB123D  5.2410                       India: Rupee per Rand
#> 12: 2026-12-15 EXCB094D  0.1904                     Israel: Shekel per Rand
#> 13: 2026-12-15 EXCB120D  9.2155                         Japan: Yen per Rand
#> 14: 2026-12-15 EXCB059D  7.4161                   Kenya: Schilling per Rand
#> 15: 2026-12-15 EXCB063D 98.7685                     Malawi: Kwacha per Rand
#> 16: 2026-12-15 EXCB065D  3.6588                Mozambique: Metical per Rand
#> 17: 2026-12-15 EXCB081D  0.1064                New Zealand: Dollar per Rand
#> 18: 2026-12-15 EXCB013D  0.5721                      Norway: Krone per Rand
#> 19: 2026-12-15 EXCB110D  4.7282                     Russia: Rouble per Rand
#> 20: 2026-12-15 EXCB118D 76.2652                   South Korea: Won per Rand
#> 21: 2026-12-15 EXCB015D  0.6002                      Sweden: Krona per Rand
#> 22: 2026-12-15 EXCB016D  0.0494                 Switzerland: Franc per Rand
#> 23: 2026-12-15 EXCB126D  1.8862                  Taiwan: NT Dollar per Rand
#> 24: 2026-12-15 EXCB115D  1.9335                     Thailand: Baht per Rand
#> 25: 2026-12-15 EXCB071D  1.2363                     Zambia: Kwacha per Rand
#> 26: 2026-12-15 EER5504A 95.9401             Nominal effective exchange rate
#> 27: 2026-12-15 EXCX010D  0.9311              Euro per US dollar Middle rate
#> 28: 2026-12-15 EXCX001D  1.2844    US dollar per pound sterling Middle rate
#> 29: 2026-12-15 EXCX080D  0.6455 US dollar per Australian dollar Middle rate
#> 30: 2026-12-15 EXCX016D  0.8665       Swiss franc per US dollar Middle rate
#> 31: 2026-12-15 MMRD002A  7.2500                            SARB Policy Rate
#> 32: 2026-12-15 MMRD000A 10.7500                          Prime lending rate
#> 33: 2026-12-11 MMRD950A  5.7500                              Interbank rate
#> 34: 2026-12-14 MMRD203A  7.1700      Treasury bills - 91 day (tender rates)
#>           date      key   value                                       title
#>         <Date>   <char>   <num>                                      <char>
#>                                 section
#>                                  <char>
#>  1:             Selected exchange rates
#>  2:             Selected exchange rates
#>  3:             Selected exchange rates
#>  4:             Selected exchange rates
#>  5:             Selected exchange rates
#>  6:             Selected exchange rates
#>  7:             Selected exchange rates
#>  8:             Selected exchange rates
#>  9:             Selected exchange rates
#> 10:             Selected exchange rates
#> 11:             Selected exchange rates
#> 12:             Selected exchange rates
#> 13:             Selected exchange rates
#> 14:             Selected exchange rates
#> 15:             Selected exchange rates
#> 16:             Selected exchange rates
#> 17:             Selected exchange rates
#> 18:             Selected exchange rates
#> 19:             Selected exchange rates
#> 20:             Selected exchange rates
#> 21:             Selected exchange rates
#> 22:             Selected exchange rates
#> 23:             Selected exchange rates
#> 24:             Selected exchange rates
#> 25:             Selected exchange rates
#> 26:             Selected exchange rates
#> 27: Exchange rates for other currencies
#> 28: Exchange rates for other currencies
#> 29: Exchange rates for other currencies
#> 30: Exchange rates for other currencies
#> 31:                Other interest rates
#> 32:                Other interest rates
#> 33:                Other interest rates
#> 34:                Other interest rates
#>                                 section
#>                                  <char>
# }
```
