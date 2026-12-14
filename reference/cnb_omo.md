# Fetch Czech National Bank (CNB) open market operations

Retrieve the results of the open market operations of the Czech National
Bank, such as its repo tenders and deposit facility, from the CNB API.

## Usage

``` r
cnb_omo(date = NULL, year = NULL)
```

## Source

<https://api.cnb.cz/cnbapi/swagger-ui.html>

## Arguments

- date:

  (`character(1)` \| `Date(1)` \| `NULL`)  
  The date to query. If `NULL`, the latest available rates are returned.
  Mutually exclusive with `year`. Default `NULL`.

- year:

  (`integer(1)` \| `NULL`)  
  A calendar year, returning rates for every working day of that year.
  Mutually exclusive with `date`. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with one row per operation. The `date` column holds the trade date,
rates are in percent, and volumes in billions of Czech koruna. The
`operation_type` and `liquidity_impact` are in Czech.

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
# latest operations
cnb_omo()
#>          date     operation_type liquidity_impact settlement_date maturity_date
#>        <Date>             <char>           <char>          <Date>        <Date>
#> 1: 2026-12-14 Depozitní facilita          Stažení      2026-12-14    2026-12-15
#> 2: 2026-12-14               Repo          Stažení      2026-12-14    2026-12-28
#> 3: 2026-12-14               Repo          Stažení      2026-12-14    2026-12-28
#> 4: 2026-12-14               Repo           Dodání      2026-12-16    2026-12-30
#>    marginal_rate total_bid_volume total_number_of_bids minimum_bid_rate
#>            <num>            <num>                <int>            <num>
#> 1:           3.0            2.165                    4             3.00
#> 2:           4.0          370.400                   29             3.99
#> 3:           4.0            0.000                    0             0.00
#> 4:           4.1            0.000                    0             0.00
#>    average_bid_rate maximum_bid_rate total_alloted_volume
#>               <num>            <num>                <num>
#> 1:                3                3                2.165
#> 2:                4                4              370.400
#> 3:                0                0                0.000
#> 4:                0                0                0.000
#>    total_number_of_alloted_bids minimum_alloted_rate average_alloted_rate
#>                           <int>                <num>                <num>
#> 1:                            4                 3.00                    3
#> 2:                           29                 3.99                    4
#> 3:                            0                 0.00                    0
#> 4:                            0                 0.00                    0
#>    maximum_alloted_rate allotment_percentage
#>                   <num>                <num>
#> 1:                    3                  100
#> 2:                    4                  100
#> 3:                    0                  100
#> 4:                    0                  100

# all operations for a given year
cnb_omo(year = 2024L)
#>            date     operation_type liquidity_impact settlement_date
#>          <Date>             <char>           <char>          <Date>
#>   1: 2024-01-02 Depozitní facilita          Stažení      2024-01-02
#>   2: 2024-01-02               Repo          Stažení      2024-01-02
#>   3: 2024-01-02               Repo          Stažení      2024-01-02
#>   4: 2024-01-02               Repo           Dodání      2024-01-04
#>   5: 2024-01-02               Repo           Dodání      2024-01-03
#>  ---                                                               
#> 526: 2024-12-30 Depozitní facilita          Stažení      2024-12-30
#> 527: 2024-12-30               Repo           Dodání      2024-12-31
#> 528: 2024-12-30               Repo          Stažení      2024-12-30
#> 529: 2024-12-31 Depozitní facilita          Stažení      2024-12-31
#> 530: 2024-12-31               Repo          Stažení      2024-12-31
#>      maturity_date marginal_rate total_bid_volume total_number_of_bids
#>             <Date>         <num>            <num>                <int>
#>   1:    2024-01-03          5.75          135.661                   15
#>   2:    2024-01-08          6.75          143.100                   17
#>   3:    2024-01-15          6.75          628.000                   33
#>   4:    2024-01-18          6.95            0.000                    0
#>   5:    2024-01-17          6.85            0.000                    0
#>  ---                                                                  
#> 526:    2024-12-31          3.00           83.183                   12
#> 527:    2025-01-15          4.10            0.000                    0
#> 528:    2025-01-13          4.00          542.900                   35
#> 529:    2025-01-02          3.00          149.966                   29
#> 530:    2025-01-15          4.00          329.500                   26
#>      minimum_bid_rate average_bid_rate maximum_bid_rate total_alloted_volume
#>                 <num>            <num>            <num>                <num>
#>   1:             5.75             5.75             5.75              135.661
#>   2:             6.74             6.75             6.75              143.100
#>   3:             6.73             6.75             6.75              501.126
#>   4:             0.00             0.00             0.00                0.000
#>   5:             0.00             0.00             0.00                0.000
#>  ---                                                                        
#> 526:             3.00             3.00             3.00               83.183
#> 527:             0.00             0.00             0.00                0.000
#> 528:             3.98             4.00             4.00              542.900
#> 529:             3.00             3.00             3.00              149.966
#> 530:             3.98             4.00             4.00              329.500
#>      total_number_of_alloted_bids minimum_alloted_rate average_alloted_rate
#>                             <int>                <num>                <num>
#>   1:                           15                 5.75                 5.75
#>   2:                           17                 6.74                 6.75
#>   3:                           33                 6.73                 6.75
#>   4:                            0                 0.00                 0.00
#>   5:                            0                 0.00                 0.00
#>  ---                                                                       
#> 526:                           12                 3.00                 3.00
#> 527:                            0                 0.00                 0.00
#> 528:                           35                 3.98                 4.00
#> 529:                           29                 3.00                 3.00
#> 530:                           26                 3.98                 4.00
#>      maximum_alloted_rate allotment_percentage
#>                     <num>                <num>
#>   1:                 5.75                  100
#>   2:                 6.75                  100
#>   3:                 6.75                   78
#>   4:                 0.00                  100
#>   5:                 0.00                  100
#>  ---                                          
#> 526:                 3.00                  100
#> 527:                 0.00                  100
#> 528:                 4.00                  100
#> 529:                 3.00                  100
#> 530:                 4.00                  100
# }
```
