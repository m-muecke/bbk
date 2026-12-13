# Fetch Sveriges Riksbank (SRb) forecasts

Retrieve the forecasts and outcomes that the Riksbank publishes with its
monetary policy decisions from the Sveriges Riksbank monetary policy
data API. Each policy round has its own vintage of a series, which holds
the outcomes known at the time and the forecast made from them.

## Usage

``` r
srb_forecasts(series, policy_round = NULL)
```

## Source

<https://developer.api.riksbank.se/>

## Arguments

- series:

  (`character(1)`)  
  The series ID to query (e.g., `"SEQGDPNAYCA"` for GDP growth). See
  `srb_series("forecasts")` for available series.

- policy_round:

  (`character(1)` \| `NULL`)  
  The policy round to query, as the year and the number of the round in
  that year (e.g., `"2024:3"`). If `NULL`, all policy rounds are
  returned. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested data. The `policy_round` and `policy_round_date`
columns identify the vintage, and `forecast` is `TRUE` for observations
after its `cutoff_date`, which are forecasts rather than outcomes. A
`series` or `policy_round` that the Riksbank doesn't know returns no
rows.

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
[`sarb_rates()`](https://m-muecke.github.io/bbk/reference/sarb_rates.md),
[`sarb_release_data()`](https://m-muecke.github.io/bbk/reference/sarb_release_data.md),
[`snb_data()`](https://m-muecke.github.io/bbk/reference/snb_data.md),
[`srb_cross_rates()`](https://m-muecke.github.io/bbk/reference/srb_cross_rates.md),
[`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md),
[`srb_swestr()`](https://m-muecke.github.io/bbk/reference/srb_swestr.md)

## Examples

``` r
# \donttest{
# GDP growth forecast of one policy round
srb_forecasts("SEQGDPNAYCA", policy_round = "2024:3")
#>            date         key value policy_round policy_round_date cutoff_date
#>          <Date>      <char> <num>       <char>            <Date>      <Date>
#>   1: 1994-03-31 SEQGDPNAYCA  3.23       2024:3        2024-09-25  2024-06-30
#>   2: 1994-06-30 SEQGDPNAYCA  3.51       2024:3        2024-09-25  2024-06-30
#>   3: 1994-09-30 SEQGDPNAYCA  3.35       2024:3        2024-09-25  2024-06-30
#>   4: 1994-12-31 SEQGDPNAYCA  5.32       2024:3        2024-09-25  2024-06-30
#>   5: 1995-03-31 SEQGDPNAYCA  5.31       2024:3        2024-09-25  2024-06-30
#>  ---                                                                        
#> 131: 2026-09-30 SEQGDPNAYCA  2.18       2024:3        2024-09-25  2024-06-30
#> 132: 2026-12-31 SEQGDPNAYCA  2.05       2024:3        2024-09-25  2024-06-30
#> 133: 2027-03-31 SEQGDPNAYCA  1.95       2024:3        2024-09-25  2024-06-30
#> 134: 2027-06-30 SEQGDPNAYCA  1.87       2024:3        2024-09-25  2024-06-30
#> 135: 2027-09-30 SEQGDPNAYCA  1.74       2024:3        2024-09-25  2024-06-30
#>      forecast  title                     unit
#>        <lgcl> <char>                   <char>
#>   1:    FALSE    GDP Annual percentage change
#>   2:    FALSE    GDP Annual percentage change
#>   3:    FALSE    GDP Annual percentage change
#>   4:    FALSE    GDP Annual percentage change
#>   5:    FALSE    GDP Annual percentage change
#>  ---                                         
#> 131:     TRUE    GDP Annual percentage change
#> 132:     TRUE    GDP Annual percentage change
#> 133:     TRUE    GDP Annual percentage change
#> 134:     TRUE    GDP Annual percentage change
#> 135:     TRUE    GDP Annual percentage change

# policy rate forecasts of all policy rounds
srb_forecasts("SEQRATENAYNA")
#>             date          key value policy_round policy_round_date cutoff_date
#>           <Date>       <char> <num>       <char>            <Date>      <Date>
#>    1: 1990-03-31 SEQRATENAYNA 12.69       2015:1        2015-02-12  2014-12-31
#>    2: 1990-06-30 SEQRATENAYNA 12.33       2015:1        2015-02-12  2014-12-31
#>    3: 1990-09-30 SEQRATENAYNA 12.02       2015:1        2015-02-12  2014-12-31
#>    4: 1990-12-31 SEQRATENAYNA 14.23       2015:1        2015-02-12  2014-12-31
#>    5: 1991-03-31 SEQRATENAYNA 12.49       2015:1        2015-02-12  2014-12-31
#>   ---                                                                         
#> 8052: 2028-09-30 SEQRATENAYNA  2.41       2026:3        2026-09-24  2026-06-30
#> 8053: 2028-12-31 SEQRATENAYNA  2.40       2026:3        2026-09-24  2026-06-30
#> 8054: 2029-03-31 SEQRATENAYNA  2.38       2026:3        2026-09-24  2026-06-30
#> 8055: 2029-06-30 SEQRATENAYNA  2.37       2026:3        2026-09-24  2026-06-30
#> 8056: 2029-09-30 SEQRATENAYNA  2.35       2026:3        2026-09-24  2026-06-30
#>       forecast       title     unit
#>         <lgcl>      <char>   <char>
#>    1:    FALSE Policy Rate Per cent
#>    2:    FALSE Policy Rate Per cent
#>    3:    FALSE Policy Rate Per cent
#>    4:    FALSE Policy Rate Per cent
#>    5:    FALSE Policy Rate Per cent
#>   ---                              
#> 8052:     TRUE Policy Rate Per cent
#> 8053:     TRUE Policy Rate Per cent
#> 8054:     TRUE Policy Rate Per cent
#> 8055:     TRUE Policy Rate Per cent
#> 8056:     TRUE Policy Rate Per cent
# }
```
