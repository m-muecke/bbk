# Fetch the Deutsche Bundesbank (BBk) series

Retrieve a single series by its key via the Bundesbank SDMX Web Service.

## Usage

``` r
bbk_series(key)
```

## Source

<https://api.statistiken.bundesbank.de/>

## Arguments

- key:

  ([`character()`](https://rdrr.io/r/base/character.html) \| `NULL`)  
  The series keys to query.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested data.

## See also

[`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md) for
an endpoint with more options.

Other data:
[`banxico_data()`](https://m-muecke.github.io/bbk/reference/banxico_data.md),
[`bbk_data()`](https://m-muecke.github.io/bbk/reference/bbk_data.md),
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
bbk_series("BBEX3.M.DKK.EUR.BB.AC.A01")
#>            date                       key  value    freq
#>          <Date>                    <char>  <num>  <char>
#>   1: 1999-01-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4359 monthly
#>   2: 1999-02-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4344 monthly
#>   3: 1999-03-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4317 monthly
#>   4: 1999-04-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4323 monthly
#>   5: 1999-05-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4318 monthly
#>  ---                                                    
#> 331: 2026-07-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4752 monthly
#> 332: 2026-08-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4751 monthly
#> 333: 2026-09-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4755 monthly
#> 334: 2026-10-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4735 monthly
#> 335: 2026-11-01 BBEX3.M.DKK.EUR.BB.AC.A01 7.4736 monthly
#>                                                                                           title
#>                                                                                          <char>
#>   1: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#>   2: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#>   3: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#>   4: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#>   5: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#>  ---                                                                                           
#> 331: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#> 332: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#> 333: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#> 334: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#> 335: Euro foreign exchange reference rate of the ECB / EUR 1 = DKK ... / Denmark / End of month
#>      category   unit unit_mult         last_update
#>        <char> <char>    <char>              <char>
#>   1:     WEDE    DKK       One 2026-11-30 16:00:43
#>   2:     WEDE    DKK       One 2026-11-30 16:00:43
#>   3:     WEDE    DKK       One 2026-11-30 16:00:43
#>   4:     WEDE    DKK       One 2026-11-30 16:00:43
#>   5:     WEDE    DKK       One 2026-11-30 16:00:43
#>  ---                                              
#> 331:     WEDE    DKK       One 2026-11-30 16:00:43
#> 332:     WEDE    DKK       One 2026-11-30 16:00:43
#> 333:     WEDE    DKK       One 2026-11-30 16:00:43
#> 334:     WEDE    DKK       One 2026-11-30 16:00:43
#> 335:     WEDE    DKK       One 2026-11-30 16:00:43
#>                                                                                                                                                   comment
#>                                                                                                                                                    <char>
#>   1: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#>   2: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#>   3: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#>   4: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#>   5: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#>  ---                                                                                                                                                     
#> 331: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#> 332: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#> 333: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#> 334: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#> 335: The ECB publishes daily euro foreign exchange reference rates, which are calculated on the basis of the concertation between central banks at 14.15.
#>                            source
#>                            <char>
#>   1: European Central Bank (ECB).
#>   2: European Central Bank (ECB).
#>   3: European Central Bank (ECB).
#>   4: European Central Bank (ECB).
#>   5: European Central Bank (ECB).
#>  ---                             
#> 331: European Central Bank (ECB).
#> 332: European Central Bank (ECB).
#> 333: European Central Bank (ECB).
#> 334: European Central Bank (ECB).
#> 335: European Central Bank (ECB).
bbk_series("BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B")
#>            date                                 key value      freq
#>          <Date>                              <char> <num>    <char>
#>   1: 1999-01-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   4.4 quarterly
#>   2: 1999-04-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   4.4 quarterly
#>   3: 1999-07-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   4.4 quarterly
#>   4: 1999-10-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   4.4 quarterly
#>   5: 2000-01-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   4.4 quarterly
#>  ---                                                               
#> 106: 2025-04-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   4.3 quarterly
#> 107: 2025-07-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   4.3 quarterly
#> 108: 2025-10-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   3.9 quarterly
#> 109: 2026-01-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   3.7 quarterly
#> 110: 2026-04-01 BBAF3.Q.F41.S121.DE.S1.W0.LE.N._X.B   3.7 quarterly
#>                                                                                       title
#>                                                                                      <char>
#>   1: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#>   2: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#>   3: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#>   4: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#>   5: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#>  ---                                                                                       
#> 106: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#> 107: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#> 108: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#> 109: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#> 110: Short-term loans Creditor: Central bank (Germany) / Debtor: All sectors (World) Stocks
#>      category   unit unit_mult         last_update comment source
#>        <char> <char>    <char>              <char>  <char> <char>
#>   1:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#>   2:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#>   3:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#>   4:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#>   5:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#>  ---                                                             
#> 106:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#> 107:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#> 108:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#> 109:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
#> 110:     FIF2   Euro  Billions 2026-10-20 13:57:37    <NA>   <NA>
bbk_series("BBBK11.D.TTA000")
#>             date             key  value   freq
#>           <Date>          <char>  <num> <char>
#>    1: 1998-12-22 BBBK11.D.TTA000 -13688  daily
#>    2: 1999-01-01 BBBK11.D.TTA000  29312  daily
#>    3: 1999-01-08 BBBK11.D.TTA000  27475  daily
#>    4: 1999-01-15 BBBK11.D.TTA000  27475  daily
#>    5: 1999-01-22 BBBK11.D.TTA000  27475  daily
#>   ---                                         
#> 1456: 2026-11-13 BBBK11.D.TTA000 397205  daily
#> 1457: 2026-11-20 BBBK11.D.TTA000 397205  daily
#> 1458: 2026-11-27 BBBK11.D.TTA000 397205  daily
#> 1459: 2026-12-04 BBBK11.D.TTA000 397205  daily
#> 1460: 2026-12-11 BBBK11.D.TTA000 397205  daily
#>                                                              title category
#>                                                             <char>   <char>
#>    1: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#>    2: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#>    3: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#>    4: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#>    5: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#>   ---                                                                      
#> 1456: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#> 1457: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#> 1458: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#> 1459: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#> 1460: Gold and gold receivables / unadjusted / Deutsche Bundesbank   BABA11
#>         unit unit_mult         last_update comment source
#>       <char>    <char>              <char>  <char> <char>
#>    1:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#>    2:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#>    3:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#>    4:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#>    5:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#>   ---                                                    
#> 1456:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#> 1457:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#> 1458:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#> 1459:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
#> 1460:   EURO  Millions 2026-12-16 12:15:41    <NA>   <NA>
# }
```
