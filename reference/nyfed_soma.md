# Fetch Federal Reserve Bank of New York (NY Fed) SOMA holdings

Retrieve the securities that the Federal Reserve holds in its System
Open Market Account (SOMA) from the Markets Data API of the Federal
Reserve Bank of New York. The holdings are published weekly as of each
Wednesday.

## Usage

``` r
nyfed_soma(type = "summary", date = NULL)
```

## Source

<https://markets.newyorkfed.org/static/docs/markets-api.html>

## Arguments

- type:

  (`character(1)`)  
  The holdings to query. One of:

  - `"summary"`: the total holdings by security type on every weekly
    date.

  - `"treasury"`: the individual Treasury securities held on `date`.

  - `"agency"`: the individual agency debt and agency mortgage-backed
    securities held on `date`.

  Default `"summary"`.

- date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  The weekly date of the holdings for `"treasury"` and `"agency"`. A
  date without a release returns no rows. If `NULL`, the latest release
  is returned. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested holdings in US dollars.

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
# weekly totals by security type
nyfed_soma()
#>             date          mbs       cmbs         tips         frn
#>           <Date>        <num>      <num>        <num>       <num>
#>    1: 2003-07-09 0.000000e+00          0  12814483000          NA
#>    2: 2003-07-16 0.000000e+00          0  12814483000          NA
#>    3: 2003-07-23 0.000000e+00          0  12814483000          NA
#>    4: 2003-07-30 0.000000e+00          0  12814483000          NA
#>    5: 2003-08-06 0.000000e+00          0  12814483000          NA
#>   ---                                                            
#> 1219: 2026-11-10 1.876204e+12 7318049754 277655585900 22873047100
#> 1220: 2026-11-18 1.876153e+12 7311561325 277655585900 22873047100
#> 1221: 2026-11-25 1.862286e+12 7304269411 277655585900 22873047100
#> 1222: 2026-12-02 1.862286e+12 7304269411 279614125800 22873047100
#> 1223: 2026-12-09 1.862286e+12 7304269411 279614125800 22873047100
#>       tips_inflation_compensation   notesbonds        bills  agencies
#>                             <num>        <num>        <num>     <num>
#>    1:                   928695000 3.988528e+11 239304992000 1.000e+07
#>    2:                   928695000 3.988528e+11 239549686000 1.000e+07
#>    3:                  1468195000 3.988528e+11 239691886000 1.000e+07
#>    4:                   928695000 3.988528e+11 239725686000 1.000e+07
#>    5:                  1465167000 3.988528e+11 239891686000 1.000e+07
#>   ---                                                                
#> 1219:                107553674104 3.597865e+12 580659926700 2.347e+09
#> 1220:                108078446229 3.597865e+12 580659926700 2.347e+09
#> 1221:                108678170173 3.597865e+12 585926926700 2.347e+09
#> 1222:                109038006338 3.595906e+12 589438926700 2.347e+09
#> 1223:                109186431364 3.595906e+12 594705926700 2.347e+09
#>              total
#>              <num>
#>    1: 6.509823e+11
#>    2: 6.512270e+11
#>    3: 6.513692e+11
#>    4: 6.514030e+11
#>    5: 6.515690e+11
#>   ---             
#> 1219: 6.364922e+12
#> 1220: 6.364865e+12
#> 1221: 6.356258e+12
#> 1222: 6.359770e+12
#> 1223: 6.365037e+12

# Treasury securities held in the latest release
nyfed_soma("treasury")
#>            date     cusip maturity_date issuer spread coupon   par_value
#>          <Date>    <char>        <Date> <char>  <num>  <num>       <num>
#>   1: 2026-12-09 912797VG9    2026-12-10            NA     NA 20471557900
#>   2: 2026-12-09 912797WF0    2026-12-15            NA     NA 26631561700
#>   3: 2026-12-09 912797VH7    2026-12-17            NA     NA 20893066000
#>   4: 2026-12-09 912797WG8    2026-12-22            NA     NA 22184491600
#>   5: 2026-12-09 912797TC1    2026-12-24            NA     NA 27676347100
#>  ---                                                                    
#> 431: 2026-12-09 912810TE8    2052-02-15            NA  0.125  2943369000
#> 432: 2026-12-09 912810TP3    2053-02-15            NA  1.500  2885998100
#> 433: 2026-12-09 912810TY4    2054-02-15            NA  2.125   389372100
#> 434: 2026-12-09 912810UH9    2055-02-15            NA  2.375   907113000
#> 435: 2026-12-09 912810US5    2056-02-15            NA  2.375  1028445800
#>      inflation_compensation percent_outstanding change_from_prior_week
#>                       <num>               <num>                  <num>
#>   1:                     NA          0.07196360                      0
#>   2:                     NA          0.08532913                      0
#>   3:                     NA          0.07207659                      0
#>   4:                     NA          0.07092217                      0
#>   5:                     NA          0.08152525                      0
#>  ---                                                                  
#> 431:              620991992          0.15037914                      0
#> 432:              386925765          0.15200713                      0
#> 433:               38318108          0.02251580                      0
#> 434:               61973960          0.05065976                      0
#> 435:               41312668          0.05704589                      0
#>      change_from_prior_year security_type
#>                       <num>        <char>
#>   1:                     NA         Bills
#>   2:                     NA         Bills
#>   3:                     NA         Bills
#>   4:                     NA         Bills
#>   5:                     NA         Bills
#>  ---                                     
#> 431:                      0          TIPS
#> 432:                      0          TIPS
#> 433:                      0          TIPS
#> 434:                      0          TIPS
#> 435:             1028445800          TIPS
# }
```
