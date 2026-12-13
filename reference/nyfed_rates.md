# Fetch Federal Reserve Bank of New York (NY Fed) reference rates

Retrieve the reference rates that the Federal Reserve Bank of New York
administers from its Markets Data API: the Secured Overnight Financing
Rate (SOFR), the Effective Federal Funds Rate (EFFR), the Overnight Bank
Funding Rate (OBFR), the Tri-Party General Collateral Rate (TGCR), the
Broad General Collateral Rate (BGCR), and the SOFR averages and index
(SOFRAI).

## Usage

``` r
nyfed_rates(rate = NULL, start_date = NULL, end_date = NULL)
```

## Source

<https://markets.newyorkfed.org/static/docs/markets-api.html>

## Arguments

- rate:

  (`character(1)` \| `NULL`)  
  The rate to query. One of `"SOFR"`, `"EFFR"`, `"OBFR"`, `"TGCR"`,
  `"BGCR"`, or `"SOFRAI"`. If `NULL`, all rates are returned. Default
  `NULL`.

- start_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  Start date of the data (e.g., `"2024-01-01"`). If `NULL`, all
  available data is returned. Default `NULL`.

- end_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  End date of the data, in the same format as `start_date`. If `NULL`,
  data up to the latest available date is returned. Default `NULL`.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested rates. The `value` column holds the rate in percent
and `volume` the transaction volume in billions of US dollars. The other
columns depend on the rate, such as the percentiles of the rate
distribution or the federal funds target range. `"SOFRAI"` has no
`value` and instead returns the compounded SOFR averages and the SOFR
index.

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
# fetch all reference rates
nyfed_rates(start_date = "2024-01-01", end_date = "2024-01-31")
#>            date    key value percentile1 percentile25 percentile75 percentile99
#>          <Date> <char> <num>       <num>        <num>        <num>        <num>
#>   1: 2024-01-02   BGCR  5.33        5.28         5.33         5.34         5.51
#>   2: 2024-01-02   EFFR  5.33        5.30         5.32         5.34         5.50
#>   3: 2024-01-02   OBFR  5.32        5.25         5.31         5.33         5.40
#>   4: 2024-01-02   SOFR  5.40        5.30         5.33         5.51         5.56
#>   5: 2024-01-02 SOFRAI    NA          NA           NA           NA           NA
#>  ---                                                                           
#> 122: 2024-01-31   EFFR  5.33        5.30         5.32         5.34         5.50
#> 123: 2024-01-31   OBFR  5.32        5.22         5.31         5.33         5.40
#> 124: 2024-01-31   SOFR  5.32        5.28         5.31         5.40         5.43
#> 125: 2024-01-31 SOFRAI    NA          NA           NA           NA           NA
#> 126: 2024-01-31   TGCR  5.31        5.26         5.31         5.31         5.37
#>      volume average30day average90day average180day    index target_rate_from
#>       <num>        <num>        <num>         <num>    <num>            <num>
#>   1:    664           NA           NA            NA       NA               NA
#>   2:     83           NA           NA            NA       NA             5.25
#>   3:    222           NA           NA            NA       NA               NA
#>   4:   1948           NA           NA            NA       NA               NA
#>   5:     NA      5.34734      5.35808       5.35436 1.115278               NA
#>  ---                                                                         
#> 122:     75           NA           NA            NA       NA             5.25
#> 123:    221           NA           NA            NA       NA               NA
#> 124:   1874           NA           NA            NA       NA               NA
#> 125:     NA      5.33136      5.36089       5.38646 1.120066               NA
#> 126:    679           NA           NA            NA       NA               NA
#>      target_rate_to intra_day_low intra_day_high std_deviation
#>               <num>         <num>          <num>         <num>
#>   1:             NA            NA             NA            NA
#>   2:            5.5            NA             NA            NA
#>   3:             NA            NA             NA            NA
#>   4:             NA            NA             NA            NA
#>   5:             NA            NA             NA            NA
#>  ---                                                          
#> 122:            5.5            NA             NA            NA
#> 123:             NA            NA             NA            NA
#> 124:             NA            NA             NA            NA
#> 125:             NA            NA             NA            NA
#> 126:             NA            NA             NA            NA
#>      revision_indicator footnote_id
#>                  <char>       <int>
#>   1:                             NA
#>   2:                             NA
#>   3:                             NA
#>   4:                             NA
#>   5:                             NA
#>  ---                               
#> 122:                             NA
#> 123:                             NA
#> 124:                             NA
#> 125:                             NA
#> 126:                             NA

# fetch the SOFR
nyfed_rates("SOFR", start_date = "2024-01-01", end_date = "2024-01-31")
#>           date    key value percentile1 percentile25 percentile75 percentile99
#>         <Date> <char> <num>       <num>        <num>        <num>        <num>
#>  1: 2024-01-02   SOFR  5.40        5.30         5.33         5.51         5.56
#>  2: 2024-01-03   SOFR  5.39        5.30         5.33         5.48         5.53
#>  3: 2024-01-04   SOFR  5.32        5.29         5.31         5.40         5.44
#>  4: 2024-01-05   SOFR  5.31        5.28         5.30         5.36         5.40
#>  5: 2024-01-08   SOFR  5.31        5.28         5.30         5.36         5.40
#>  6: 2024-01-09   SOFR  5.31        5.28         5.30         5.36         5.40
#>  7: 2024-01-10   SOFR  5.31        5.28         5.30         5.36         5.40
#>  8: 2024-01-11   SOFR  5.31        5.28         5.30         5.36         5.40
#>  9: 2024-01-12   SOFR  5.31        5.27         5.30         5.36         5.40
#> 10: 2024-01-16   SOFR  5.32        5.28         5.31         5.38         5.42
#> 11: 2024-01-17   SOFR  5.32        5.28         5.31         5.37         5.42
#> 12: 2024-01-18   SOFR  5.31        5.27         5.30         5.34         5.40
#> 13: 2024-01-19   SOFR  5.31        5.26         5.30         5.33         5.37
#> 14: 2024-01-22   SOFR  5.31        5.26         5.30         5.33         5.38
#> 15: 2024-01-23   SOFR  5.31        5.26         5.30         5.34         5.38
#> 16: 2024-01-24   SOFR  5.31        5.26         5.30         5.36         5.40
#> 17: 2024-01-25   SOFR  5.32        5.28         5.31         5.38         5.43
#> 18: 2024-01-26   SOFR  5.32        5.28         5.31         5.37         5.42
#> 19: 2024-01-29   SOFR  5.31        5.27         5.30         5.36         5.40
#> 20: 2024-01-30   SOFR  5.31        5.28         5.30         5.36         5.40
#> 21: 2024-01-31   SOFR  5.32        5.28         5.31         5.40         5.43
#>           date    key value percentile1 percentile25 percentile75 percentile99
#>         <Date> <char> <num>       <num>        <num>        <num>        <num>
#>     volume revision_indicator footnote_id
#>      <num>             <char>       <int>
#>  1:   1948                             NA
#>  2:   1832                             NA
#>  3:   1930                             NA
#>  4:   1674                             NA
#>  5:   1658                             NA
#>  6:   1693                             NA
#>  7:   1660                             NA
#>  8:   1648                             NA
#>  9:   1590                             NA
#> 10:   1854                             NA
#> 11:   1764                             NA
#> 12:   1746                             NA
#> 13:   1688                             NA
#> 14:   1595                             NA
#> 15:   1686                             NA
#> 16:   1596                             NA
#> 17:   1768                             NA
#> 18:   1712                             NA
#> 19:   1598                             NA
#> 20:   1642                             NA
#> 21:   1874                             NA
#>     volume revision_indicator footnote_id
#>      <num>             <char>       <int>
# }
```
