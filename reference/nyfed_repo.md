# Fetch Federal Reserve Bank of New York (NY Fed) repo operations

Retrieve the results of the repo and reverse repo operations that the
Federal Reserve Bank of New York conducts from its Markets Data API.

## Usage

``` r
nyfed_repo(start_date = NULL, end_date = NULL)
```

## Source

<https://markets.newyorkfed.org/static/docs/markets-api.html>

## Arguments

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
with one row per operation and security type. The `date` column holds
the operation date and `operation_type` distinguishes repo from reverse
repo operations. Amounts are in US dollars and rates in percent. The
`total_amt_submitted` and `total_amt_accepted` columns hold the totals
of the operation across its security types.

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
nyfed_repo(start_date = "2024-01-01", end_date = "2024-01-31")
#>           date operation_id operation_type auction_status settlement_date
#>         <Date>       <char>         <char>         <char>          <Date>
#>  1: 2024-01-02  RP 010224 1   Reverse Repo        Results      2024-01-02
#>  2: 2024-01-02  RP 010224 2           Repo        Results      2024-01-02
#>  3: 2024-01-02  RP 010224 2           Repo        Results      2024-01-02
#>  4: 2024-01-02  RP 010224 2           Repo        Results      2024-01-02
#>  5: 2024-01-03  RP 010324 1   Reverse Repo        Results      2024-01-03
#>  6: 2024-01-03  RP 010324 2           Repo        Results      2024-01-03
#>  7: 2024-01-03  RP 010324 2           Repo        Results      2024-01-03
#>  8: 2024-01-03  RP 010324 2           Repo        Results      2024-01-03
#>  9: 2024-01-04  RP 010424 1   Reverse Repo        Results      2024-01-04
#> 10: 2024-01-04  RP 010424 2           Repo        Results      2024-01-04
#> 11: 2024-01-04  RP 010424 2           Repo        Results      2024-01-04
#> 12: 2024-01-04  RP 010424 2           Repo        Results      2024-01-04
#> 13: 2024-01-05  RP 010524 1   Reverse Repo        Results      2024-01-05
#> 14: 2024-01-05  RP 010524 2           Repo        Results      2024-01-05
#> 15: 2024-01-05  RP 010524 2           Repo        Results      2024-01-05
#> 16: 2024-01-05  RP 010524 2           Repo        Results      2024-01-05
#> 17: 2024-01-08  RP 010824 1   Reverse Repo        Results      2024-01-08
#> 18: 2024-01-08  RP 010824 2           Repo        Results      2024-01-08
#> 19: 2024-01-08  RP 010824 2           Repo        Results      2024-01-08
#> 20: 2024-01-08  RP 010824 2           Repo        Results      2024-01-08
#> 21: 2024-01-09  RP 010924 1   Reverse Repo        Results      2024-01-09
#> 22: 2024-01-09  RP 010924 2           Repo        Results      2024-01-09
#> 23: 2024-01-09  RP 010924 2           Repo        Results      2024-01-09
#> 24: 2024-01-09  RP 010924 2           Repo        Results      2024-01-09
#> 25: 2024-01-10  RP 011024 1   Reverse Repo        Results      2024-01-10
#> 26: 2024-01-10  RP 011024 2           Repo        Results      2024-01-10
#> 27: 2024-01-10  RP 011024 2           Repo        Results      2024-01-10
#> 28: 2024-01-10  RP 011024 2           Repo        Results      2024-01-10
#> 29: 2024-01-11  RP 011124 1   Reverse Repo        Results      2024-01-11
#> 30: 2024-01-11  RP 011124 2           Repo        Results      2024-01-11
#> 31: 2024-01-11  RP 011124 2           Repo        Results      2024-01-11
#> 32: 2024-01-11  RP 011124 2           Repo        Results      2024-01-11
#> 33: 2024-01-12  RP 011224 1   Reverse Repo        Results      2024-01-12
#> 34: 2024-01-12  RP 011224 2           Repo        Results      2024-01-12
#> 35: 2024-01-12  RP 011224 2           Repo        Results      2024-01-12
#> 36: 2024-01-12  RP 011224 2           Repo        Results      2024-01-12
#> 37: 2024-01-16  RP 011624 1   Reverse Repo        Results      2024-01-16
#> 38: 2024-01-16  RP 011624 2           Repo        Results      2024-01-16
#> 39: 2024-01-16  RP 011624 2           Repo        Results      2024-01-16
#> 40: 2024-01-16  RP 011624 2           Repo        Results      2024-01-16
#> 41: 2024-01-17  RP 011724 1   Reverse Repo        Results      2024-01-17
#> 42: 2024-01-17  RP 011724 2           Repo        Results      2024-01-17
#> 43: 2024-01-17  RP 011724 2           Repo        Results      2024-01-17
#> 44: 2024-01-17  RP 011724 2           Repo        Results      2024-01-17
#> 45: 2024-01-18  RP 011824 1   Reverse Repo        Results      2024-01-18
#> 46: 2024-01-18  RP 011824 2           Repo        Results      2024-01-18
#> 47: 2024-01-18  RP 011824 2           Repo        Results      2024-01-18
#> 48: 2024-01-18  RP 011824 2           Repo        Results      2024-01-18
#> 49: 2024-01-19  RP 011924 1   Reverse Repo        Results      2024-01-19
#> 50: 2024-01-19  RP 011924 2           Repo        Results      2024-01-19
#> 51: 2024-01-19  RP 011924 2           Repo        Results      2024-01-19
#> 52: 2024-01-19  RP 011924 2           Repo        Results      2024-01-19
#> 53: 2024-01-22  RP 012224 1   Reverse Repo        Results      2024-01-22
#> 54: 2024-01-22  RP 012224 2           Repo        Results      2024-01-22
#> 55: 2024-01-22  RP 012224 2           Repo        Results      2024-01-22
#> 56: 2024-01-22  RP 012224 2           Repo        Results      2024-01-22
#> 57: 2024-01-23  RP 012324 1   Reverse Repo        Results      2024-01-23
#> 58: 2024-01-23  RP 012324 2           Repo        Results      2024-01-23
#> 59: 2024-01-23  RP 012324 2           Repo        Results      2024-01-23
#> 60: 2024-01-23  RP 012324 2           Repo        Results      2024-01-23
#> 61: 2024-01-24  RP 012424 1   Reverse Repo        Results      2024-01-24
#> 62: 2024-01-24  RP 012424 2           Repo        Results      2024-01-24
#> 63: 2024-01-24  RP 012424 2           Repo        Results      2024-01-24
#> 64: 2024-01-24  RP 012424 2           Repo        Results      2024-01-24
#> 65: 2024-01-25  RP 012524 1   Reverse Repo        Results      2024-01-25
#> 66: 2024-01-25  RP 012524 2           Repo        Results      2024-01-25
#> 67: 2024-01-25  RP 012524 2           Repo        Results      2024-01-25
#> 68: 2024-01-25  RP 012524 2           Repo        Results      2024-01-25
#> 69: 2024-01-26  RP 012624 1   Reverse Repo        Results      2024-01-26
#> 70: 2024-01-26  RP 012624 2           Repo        Results      2024-01-26
#> 71: 2024-01-26  RP 012624 2           Repo        Results      2024-01-26
#> 72: 2024-01-26  RP 012624 2           Repo        Results      2024-01-26
#> 73: 2024-01-29  RP 012924 1   Reverse Repo        Results      2024-01-29
#> 74: 2024-01-29  RP 012924 2           Repo        Results      2024-01-29
#> 75: 2024-01-29  RP 012924 2           Repo        Results      2024-01-29
#> 76: 2024-01-29  RP 012924 2           Repo        Results      2024-01-29
#> 77: 2024-01-30  RP 013024 1   Reverse Repo        Results      2024-01-30
#> 78: 2024-01-30  RP 013024 2           Repo        Results      2024-01-30
#> 79: 2024-01-30  RP 013024 2           Repo        Results      2024-01-30
#> 80: 2024-01-30  RP 013024 2           Repo        Results      2024-01-30
#> 81: 2024-01-31  RP 013124 1   Reverse Repo        Results      2024-01-31
#> 82: 2024-01-31  RP 013124 2           Repo        Results      2024-01-31
#> 83: 2024-01-31  RP 013124 2           Repo        Results      2024-01-31
#> 84: 2024-01-31  RP 013124 2           Repo        Results      2024-01-31
#>           date operation_id operation_type auction_status settlement_date
#>         <Date>       <char>         <char>         <char>          <Date>
#>     maturity_date operation_method settlement_type term_days      term
#>            <Date>           <char>          <char>     <int>    <char>
#>  1:    2024-01-03       Fixed Rate        Same Day         1 Overnight
#>  2:    2024-01-03   Multiple Price        Same Day         1 Overnight
#>  3:    2024-01-03   Multiple Price        Same Day         1 Overnight
#>  4:    2024-01-03   Multiple Price        Same Day         1 Overnight
#>  5:    2024-01-04       Fixed Rate        Same Day         1 Overnight
#>  6:    2024-01-04   Multiple Price        Same Day         1 Overnight
#>  7:    2024-01-04   Multiple Price        Same Day         1 Overnight
#>  8:    2024-01-04   Multiple Price        Same Day         1 Overnight
#>  9:    2024-01-05       Fixed Rate        Same Day         1 Overnight
#> 10:    2024-01-05   Multiple Price        Same Day         1 Overnight
#> 11:    2024-01-05   Multiple Price        Same Day         1 Overnight
#> 12:    2024-01-05   Multiple Price        Same Day         1 Overnight
#> 13:    2024-01-08       Fixed Rate        Same Day         3 Overnight
#> 14:    2024-01-08   Multiple Price        Same Day         3 Overnight
#> 15:    2024-01-08   Multiple Price        Same Day         3 Overnight
#> 16:    2024-01-08   Multiple Price        Same Day         3 Overnight
#> 17:    2024-01-09       Fixed Rate        Same Day         1 Overnight
#> 18:    2024-01-09   Multiple Price        Same Day         1 Overnight
#> 19:    2024-01-09   Multiple Price        Same Day         1 Overnight
#> 20:    2024-01-09   Multiple Price        Same Day         1 Overnight
#> 21:    2024-01-10       Fixed Rate        Same Day         1 Overnight
#> 22:    2024-01-10   Multiple Price        Same Day         1 Overnight
#> 23:    2024-01-10   Multiple Price        Same Day         1 Overnight
#> 24:    2024-01-10   Multiple Price        Same Day         1 Overnight
#> 25:    2024-01-11       Fixed Rate        Same Day         1 Overnight
#> 26:    2024-01-11   Multiple Price        Same Day         1 Overnight
#> 27:    2024-01-11   Multiple Price        Same Day         1 Overnight
#> 28:    2024-01-11   Multiple Price        Same Day         1 Overnight
#> 29:    2024-01-12       Fixed Rate        Same Day         1 Overnight
#> 30:    2024-01-12   Multiple Price        Same Day         1 Overnight
#> 31:    2024-01-12   Multiple Price        Same Day         1 Overnight
#> 32:    2024-01-12   Multiple Price        Same Day         1 Overnight
#> 33:    2024-01-16       Fixed Rate        Same Day         4 Overnight
#> 34:    2024-01-16   Multiple Price        Same Day         4 Overnight
#> 35:    2024-01-16   Multiple Price        Same Day         4 Overnight
#> 36:    2024-01-16   Multiple Price        Same Day         4 Overnight
#> 37:    2024-01-17       Fixed Rate        Same Day         1 Overnight
#> 38:    2024-01-17   Multiple Price        Same Day         1 Overnight
#> 39:    2024-01-17   Multiple Price        Same Day         1 Overnight
#> 40:    2024-01-17   Multiple Price        Same Day         1 Overnight
#> 41:    2024-01-18       Fixed Rate        Same Day         1 Overnight
#> 42:    2024-01-18   Multiple Price        Same Day         1 Overnight
#> 43:    2024-01-18   Multiple Price        Same Day         1 Overnight
#> 44:    2024-01-18   Multiple Price        Same Day         1 Overnight
#> 45:    2024-01-19       Fixed Rate        Same Day         1 Overnight
#> 46:    2024-01-19   Multiple Price        Same Day         1 Overnight
#> 47:    2024-01-19   Multiple Price        Same Day         1 Overnight
#> 48:    2024-01-19   Multiple Price        Same Day         1 Overnight
#> 49:    2024-01-22       Fixed Rate        Same Day         3 Overnight
#> 50:    2024-01-22   Multiple Price        Same Day         3 Overnight
#> 51:    2024-01-22   Multiple Price        Same Day         3 Overnight
#> 52:    2024-01-22   Multiple Price        Same Day         3 Overnight
#> 53:    2024-01-23       Fixed Rate        Same Day         1 Overnight
#> 54:    2024-01-23   Multiple Price        Same Day         1 Overnight
#> 55:    2024-01-23   Multiple Price        Same Day         1 Overnight
#> 56:    2024-01-23   Multiple Price        Same Day         1 Overnight
#> 57:    2024-01-24       Fixed Rate        Same Day         1 Overnight
#> 58:    2024-01-24   Multiple Price        Same Day         1 Overnight
#> 59:    2024-01-24   Multiple Price        Same Day         1 Overnight
#> 60:    2024-01-24   Multiple Price        Same Day         1 Overnight
#> 61:    2024-01-25       Fixed Rate        Same Day         1 Overnight
#> 62:    2024-01-25   Multiple Price        Same Day         1 Overnight
#> 63:    2024-01-25   Multiple Price        Same Day         1 Overnight
#> 64:    2024-01-25   Multiple Price        Same Day         1 Overnight
#> 65:    2024-01-26       Fixed Rate        Same Day         1 Overnight
#> 66:    2024-01-26   Multiple Price        Same Day         1 Overnight
#> 67:    2024-01-26   Multiple Price        Same Day         1 Overnight
#> 68:    2024-01-26   Multiple Price        Same Day         1 Overnight
#> 69:    2024-01-29       Fixed Rate        Same Day         3 Overnight
#> 70:    2024-01-29   Multiple Price        Same Day         3 Overnight
#> 71:    2024-01-29   Multiple Price        Same Day         3 Overnight
#> 72:    2024-01-29   Multiple Price        Same Day         3 Overnight
#> 73:    2024-01-30       Fixed Rate        Same Day         1 Overnight
#> 74:    2024-01-30   Multiple Price        Same Day         1 Overnight
#> 75:    2024-01-30   Multiple Price        Same Day         1 Overnight
#> 76:    2024-01-30   Multiple Price        Same Day         1 Overnight
#> 77:    2024-01-31       Fixed Rate        Same Day         1 Overnight
#> 78:    2024-01-31   Multiple Price        Same Day         1 Overnight
#> 79:    2024-01-31   Multiple Price        Same Day         1 Overnight
#> 80:    2024-01-31   Multiple Price        Same Day         1 Overnight
#> 81:    2024-02-01       Fixed Rate        Same Day         1 Overnight
#> 82:    2024-02-01   Multiple Price        Same Day         1 Overnight
#> 83:    2024-02-01   Multiple Price        Same Day         1 Overnight
#> 84:    2024-02-01   Multiple Price        Same Day         1 Overnight
#>     maturity_date operation_method settlement_type term_days      term
#>            <Date>           <char>          <char>     <int>    <char>
#>     release_time close_time   note        last_updated participating_cpty
#>           <char>     <char> <char>              <POSc>              <int>
#>  1:        12:45      13:15        2024-01-02 13:17:07                 78
#>  2:        13:30      13:45        2024-01-02 13:45:26                 NA
#>  3:        13:30      13:45        2024-01-02 13:45:26                 NA
#>  4:        13:30      13:45        2024-01-02 13:45:26                 NA
#>  5:        12:45      13:15        2024-01-03 13:15:42                 79
#>  6:        13:30      13:45        2024-01-03 13:45:31                 NA
#>  7:        13:30      13:45        2024-01-03 13:45:31                 NA
#>  8:        13:30      13:45        2024-01-03 13:45:31                 NA
#>  9:        12:45      13:15        2024-01-04 13:15:58                 78
#> 10:        13:30      13:45        2024-01-04 13:46:02                 NA
#> 11:        13:30      13:45        2024-01-04 13:46:02                 NA
#> 12:        13:30      13:45        2024-01-04 13:46:02                 NA
#> 13:        12:45      13:15        2024-01-05 13:15:49                 83
#> 14:        13:30      13:45        2024-01-05 13:45:30                 NA
#> 15:        13:30      13:45        2024-01-05 13:45:30                 NA
#> 16:        13:30      13:45        2024-01-05 13:45:30                 NA
#> 17:        12:45      13:15        2024-01-08 13:15:42                 78
#> 18:        13:30      13:45        2024-01-08 13:45:39                 NA
#> 19:        13:30      13:45        2024-01-08 13:45:39                 NA
#> 20:        13:30      13:45        2024-01-08 13:45:39                 NA
#> 21:        12:45      13:15        2024-01-09 13:15:42                 72
#> 22:        13:30      13:45        2024-01-09 13:45:37                 NA
#> 23:        13:30      13:45        2024-01-09 13:45:37                 NA
#> 24:        13:30      13:45        2024-01-09 13:45:37                 NA
#> 25:        12:45      13:15        2024-01-10 13:15:40                 79
#> 26:        13:30      13:45        2024-01-10 13:45:36                 NA
#> 27:        13:30      13:45        2024-01-10 13:45:36                 NA
#> 28:        13:30      13:45        2024-01-10 13:45:36                 NA
#> 29:        12:45      13:15        2024-01-11 13:15:52                 76
#> 30:        13:30      13:45        2024-01-11 13:45:40                 NA
#> 31:        13:30      13:45        2024-01-11 13:45:40                 NA
#> 32:        13:30      13:45        2024-01-11 13:45:40                 NA
#> 33:        12:45      13:15        2024-01-12 13:15:54                 70
#> 34:        13:30      13:45        2024-01-12 13:45:40                 NA
#> 35:        13:30      13:45        2024-01-12 13:45:40                 NA
#> 36:        13:30      13:45        2024-01-12 13:45:40                 NA
#> 37:        12:45      13:15        2024-01-16 13:15:44                 65
#> 38:        13:30      13:45        2024-01-16 13:45:29                 NA
#> 39:        13:30      13:45        2024-01-16 13:45:29                 NA
#> 40:        13:30      13:45        2024-01-16 13:45:29                 NA
#> 41:        12:45      13:15        2024-01-17 13:15:40                 77
#> 42:        13:30      13:45        2024-01-17 13:45:25                 NA
#> 43:        13:30      13:45        2024-01-17 13:45:25                 NA
#> 44:        13:30      13:45        2024-01-17 13:45:25                 NA
#> 45:        12:45      13:15        2024-01-18 13:15:39                 81
#> 46:        13:30      13:45        2024-01-18 13:45:34                 NA
#> 47:        13:30      13:45        2024-01-18 13:45:34                 NA
#> 48:        13:30      13:45        2024-01-18 13:45:34                 NA
#> 49:        12:45      13:15        2024-01-19 13:15:49                 79
#> 50:        13:30      13:45        2024-01-19 13:45:41                 NA
#> 51:        13:30      13:45        2024-01-19 13:45:41                 NA
#> 52:        13:30      13:45        2024-01-19 13:45:41                 NA
#> 53:        12:45      13:15        2024-01-22 13:15:37                 84
#> 54:        13:30      13:45        2024-01-22 13:45:39                 NA
#> 55:        13:30      13:45        2024-01-22 13:45:39                 NA
#> 56:        13:30      13:45        2024-01-22 13:45:39                 NA
#> 57:        12:45      13:15        2024-01-23 13:16:01                 82
#> 58:        13:30      13:45        2024-01-23 13:45:51                 NA
#> 59:        13:30      13:45        2024-01-23 13:45:51                 NA
#> 60:        13:30      13:45        2024-01-23 13:45:51                 NA
#> 61:        12:45      13:15        2024-01-24 13:15:47                 83
#> 62:        13:30      13:45        2024-01-24 13:45:40                 NA
#> 63:        13:30      13:45        2024-01-24 13:45:40                 NA
#> 64:        13:30      13:45        2024-01-24 13:45:40                 NA
#> 65:        12:45      13:15        2024-01-25 13:15:42                 82
#> 66:        13:30      13:45        2024-01-25 13:45:45                 NA
#> 67:        13:30      13:45        2024-01-25 13:45:45                 NA
#> 68:        13:30      13:45        2024-01-25 13:45:45                 NA
#> 69:        12:45      13:15        2024-01-26 13:15:59                 77
#> 70:        13:30      13:45        2024-01-26 13:45:28                 NA
#> 71:        13:30      13:45        2024-01-26 13:45:28                 NA
#> 72:        13:30      13:45        2024-01-26 13:45:28                 NA
#> 73:        12:45      13:15        2024-01-29 13:18:47                 81
#> 74:        13:30      13:45        2024-01-29 13:45:45                 NA
#> 75:        13:30      13:45        2024-01-29 13:45:45                 NA
#> 76:        13:30      13:45        2024-01-29 13:45:45                 NA
#> 77:        12:45      13:15        2024-01-30 13:15:55                 78
#> 78:        13:30      13:45        2024-01-30 13:45:46                 NA
#> 79:        13:30      13:45        2024-01-30 13:45:46                 NA
#> 80:        13:30      13:45        2024-01-30 13:45:46                 NA
#> 81:        12:45      13:15        2024-01-31 13:15:52                 82
#> 82:        13:30      13:45        2024-01-31 13:45:31                 NA
#> 83:        13:30      13:45        2024-01-31 13:45:31                 NA
#> 84:        13:30      13:45        2024-01-31 13:45:31                 NA
#>     release_time close_time   note        last_updated participating_cpty
#>           <char>     <char> <char>              <POSc>              <int>
#>     accepted_cpty total_amt_submitted total_amt_accepted operation_limit
#>             <int>               <num>              <num>           <num>
#>  1:            78         7.04864e+11        7.04864e+11              NA
#>  2:            NA         0.00000e+00        0.00000e+00           5e+11
#>  3:            NA         0.00000e+00        0.00000e+00           5e+11
#>  4:            NA         0.00000e+00        0.00000e+00           5e+11
#>  5:            79         7.19897e+11        7.19897e+11              NA
#>  6:            NA         0.00000e+00        0.00000e+00           5e+11
#>  7:            NA         0.00000e+00        0.00000e+00           5e+11
#>  8:            NA         0.00000e+00        0.00000e+00           5e+11
#>  9:            78         6.64899e+11        6.64899e+11              NA
#> 10:            NA         0.00000e+00        0.00000e+00           5e+11
#> 11:            NA         0.00000e+00        0.00000e+00           5e+11
#> 12:            NA         0.00000e+00        0.00000e+00           5e+11
#> 13:            83         6.94478e+11        6.94478e+11              NA
#> 14:            NA         0.00000e+00        0.00000e+00           5e+11
#> 15:            NA         0.00000e+00        0.00000e+00           5e+11
#> 16:            NA         0.00000e+00        0.00000e+00           5e+11
#> 17:            78         6.91485e+11        6.91485e+11              NA
#> 18:            NA         0.00000e+00        0.00000e+00           5e+11
#> 19:            NA         0.00000e+00        0.00000e+00           5e+11
#> 20:            NA         0.00000e+00        0.00000e+00           5e+11
#> 21:            72         6.76050e+11        6.76050e+11              NA
#> 22:            NA         0.00000e+00        0.00000e+00           5e+11
#> 23:            NA         0.00000e+00        0.00000e+00           5e+11
#> 24:            NA         0.00000e+00        0.00000e+00           5e+11
#> 25:            79         6.79961e+11        6.79961e+11              NA
#> 26:            NA         0.00000e+00        0.00000e+00           5e+11
#> 27:            NA         0.00000e+00        0.00000e+00           5e+11
#> 28:            NA         0.00000e+00        0.00000e+00           5e+11
#> 29:            76         6.26370e+11        6.26370e+11              NA
#> 30:            NA         0.00000e+00        0.00000e+00           5e+11
#> 31:            NA         0.00000e+00        0.00000e+00           5e+11
#> 32:            NA         0.00000e+00        0.00000e+00           5e+11
#> 33:            70         6.03116e+11        6.03116e+11              NA
#> 34:            NA         1.00000e+06        1.00000e+06           5e+11
#> 35:            NA         1.00000e+06        1.00000e+06           5e+11
#> 36:            NA         1.00000e+06        1.00000e+06           5e+11
#> 37:            65         5.83103e+11        5.83103e+11              NA
#> 38:            NA         0.00000e+00        0.00000e+00           5e+11
#> 39:            NA         0.00000e+00        0.00000e+00           5e+11
#> 40:            NA         0.00000e+00        0.00000e+00           5e+11
#> 41:            77         5.90191e+11        5.90191e+11              NA
#> 42:            NA         0.00000e+00        0.00000e+00           5e+11
#> 43:            NA         0.00000e+00        0.00000e+00           5e+11
#> 44:            NA         0.00000e+00        0.00000e+00           5e+11
#> 45:            81         6.18234e+11        6.18234e+11              NA
#> 46:            NA         3.00000e+06        3.00000e+06           5e+11
#> 47:            NA         3.00000e+06        3.00000e+06           5e+11
#> 48:            NA         3.00000e+06        3.00000e+06           5e+11
#> 49:            79         6.25182e+11        6.25182e+11              NA
#> 50:            NA         0.00000e+00        0.00000e+00           5e+11
#> 51:            NA         0.00000e+00        0.00000e+00           5e+11
#> 52:            NA         0.00000e+00        0.00000e+00           5e+11
#> 53:            84         6.47103e+11        6.47103e+11              NA
#> 54:            NA         1.00000e+06        1.00000e+06           5e+11
#> 55:            NA         1.00000e+06        1.00000e+06           5e+11
#> 56:            NA         1.00000e+06        1.00000e+06           5e+11
#> 57:            82         6.21195e+11        6.21195e+11              NA
#> 58:            NA         1.00000e+06        1.00000e+06           5e+11
#> 59:            NA         1.00000e+06        1.00000e+06           5e+11
#> 60:            NA         1.00000e+06        1.00000e+06           5e+11
#> 61:            83         6.39560e+11        6.39560e+11              NA
#> 62:            NA         0.00000e+00        0.00000e+00           5e+11
#> 63:            NA         0.00000e+00        0.00000e+00           5e+11
#> 64:            NA         0.00000e+00        0.00000e+00           5e+11
#> 65:            82         5.57687e+11        5.57687e+11              NA
#> 66:            NA         4.00000e+06        4.00000e+06           5e+11
#> 67:            NA         4.00000e+06        4.00000e+06           5e+11
#> 68:            NA         4.00000e+06        4.00000e+06           5e+11
#> 69:            77         5.70828e+11        5.70828e+11              NA
#> 70:            NA         0.00000e+00        0.00000e+00           5e+11
#> 71:            NA         0.00000e+00        0.00000e+00           5e+11
#> 72:            NA         0.00000e+00        0.00000e+00           5e+11
#> 73:            81         5.81410e+11        5.81410e+11              NA
#> 74:            NA         4.00000e+06        4.00000e+06           5e+11
#> 75:            NA         4.00000e+06        4.00000e+06           5e+11
#> 76:            NA         4.00000e+06        4.00000e+06           5e+11
#> 77:            78         5.77755e+11        5.77755e+11              NA
#> 78:            NA         0.00000e+00        0.00000e+00           5e+11
#> 79:            NA         0.00000e+00        0.00000e+00           5e+11
#> 80:            NA         0.00000e+00        0.00000e+00           5e+11
#> 81:            82         6.15379e+11        6.15379e+11              NA
#> 82:            NA         0.00000e+00        0.00000e+00           5e+11
#> 83:            NA         0.00000e+00        0.00000e+00           5e+11
#> 84:            NA         0.00000e+00        0.00000e+00           5e+11
#>     accepted_cpty total_amt_submitted total_amt_accepted operation_limit
#>             <int>               <num>              <num>           <num>
#>       security_type amt_submitted amt_accepted offering_rate award_rate
#>              <char>         <num>        <num>         <num>      <num>
#>  1:        Treasury   7.04864e+11  7.04864e+11           5.3        5.3
#>  2:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#>  3:          Agency   0.00000e+00  0.00000e+00            NA         NA
#>  4: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#>  5:        Treasury   7.19897e+11  7.19897e+11           5.3        5.3
#>  6:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#>  7:          Agency   0.00000e+00  0.00000e+00            NA         NA
#>  8: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#>  9:        Treasury   6.64899e+11  6.64899e+11           5.3        5.3
#> 10:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 11:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 12: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 13:        Treasury   6.94478e+11  6.94478e+11           5.3        5.3
#> 14:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 15:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 16: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 17:        Treasury   6.91485e+11  6.91485e+11           5.3        5.3
#> 18:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 19:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 20: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 21:        Treasury   6.76050e+11  6.76050e+11           5.3        5.3
#> 22:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 23:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 24: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 25:        Treasury   6.79961e+11  6.79961e+11           5.3        5.3
#> 26:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 27:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 28: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 29:        Treasury   6.26370e+11  6.26370e+11           5.3        5.3
#> 30:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 31:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 32: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 33:        Treasury   6.03116e+11  6.03116e+11           5.3        5.3
#> 34:        Treasury   1.00000e+06  1.00000e+06            NA         NA
#> 35:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 36: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 37:        Treasury   5.83103e+11  5.83103e+11           5.3        5.3
#> 38:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 39:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 40: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 41:        Treasury   5.90191e+11  5.90191e+11           5.3        5.3
#> 42:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 43:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 44: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 45:        Treasury   6.18234e+11  6.18234e+11           5.3        5.3
#> 46:        Treasury   1.00000e+06  1.00000e+06            NA         NA
#> 47:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 48: Mortgage-Backed   2.00000e+06  2.00000e+06            NA         NA
#> 49:        Treasury   6.25182e+11  6.25182e+11           5.3        5.3
#> 50:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 51:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 52: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 53:        Treasury   6.47103e+11  6.47103e+11           5.3        5.3
#> 54:        Treasury   1.00000e+06  1.00000e+06            NA         NA
#> 55:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 56: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 57:        Treasury   6.21195e+11  6.21195e+11           5.3        5.3
#> 58:        Treasury   1.00000e+06  1.00000e+06            NA         NA
#> 59:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 60: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 61:        Treasury   6.39560e+11  6.39560e+11           5.3        5.3
#> 62:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 63:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 64: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 65:        Treasury   5.57687e+11  5.57687e+11           5.3        5.3
#> 66:        Treasury   2.00000e+06  2.00000e+06            NA         NA
#> 67:          Agency   1.00000e+06  1.00000e+06            NA         NA
#> 68: Mortgage-Backed   1.00000e+06  1.00000e+06            NA         NA
#> 69:        Treasury   5.70828e+11  5.70828e+11           5.3        5.3
#> 70:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 71:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 72: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 73:        Treasury   5.81410e+11  5.81410e+11           5.3        5.3
#> 74:        Treasury   2.00000e+06  2.00000e+06            NA         NA
#> 75:          Agency   1.00000e+06  1.00000e+06            NA         NA
#> 76: Mortgage-Backed   1.00000e+06  1.00000e+06            NA         NA
#> 77:        Treasury   5.77755e+11  5.77755e+11           5.3        5.3
#> 78:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 79:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 80: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#> 81:        Treasury   6.15379e+11  6.15379e+11           5.3        5.3
#> 82:        Treasury   0.00000e+00  0.00000e+00            NA         NA
#> 83:          Agency   0.00000e+00  0.00000e+00            NA         NA
#> 84: Mortgage-Backed   0.00000e+00  0.00000e+00            NA         NA
#>       security_type amt_submitted amt_accepted offering_rate award_rate
#>              <char>         <num>        <num>         <num>      <num>
#>     minimum_bid_rate maximum_bid_rate high_rate low_rate stop_out_rate
#>                <num>            <num>     <num>    <num>         <num>
#>  1:               NA               NA        NA       NA            NA
#>  2:              5.5               NA        NA       NA            NA
#>  3:              5.5               NA        NA       NA            NA
#>  4:              5.5               NA        NA       NA            NA
#>  5:               NA               NA        NA       NA            NA
#>  6:              5.5               NA        NA       NA            NA
#>  7:              5.5               NA        NA       NA            NA
#>  8:              5.5               NA        NA       NA            NA
#>  9:               NA               NA        NA       NA            NA
#> 10:              5.5               NA        NA       NA            NA
#> 11:              5.5               NA        NA       NA            NA
#> 12:              5.5               NA        NA       NA            NA
#> 13:               NA               NA        NA       NA            NA
#> 14:              5.5               NA        NA       NA            NA
#> 15:              5.5               NA        NA       NA            NA
#> 16:              5.5               NA        NA       NA            NA
#> 17:               NA               NA        NA       NA            NA
#> 18:              5.5               NA        NA       NA            NA
#> 19:              5.5               NA        NA       NA            NA
#> 20:              5.5               NA        NA       NA            NA
#> 21:               NA               NA        NA       NA            NA
#> 22:              5.5               NA        NA       NA            NA
#> 23:              5.5               NA        NA       NA            NA
#> 24:              5.5               NA        NA       NA            NA
#> 25:               NA               NA        NA       NA            NA
#> 26:              5.5               NA        NA       NA            NA
#> 27:              5.5               NA        NA       NA            NA
#> 28:              5.5               NA        NA       NA            NA
#> 29:               NA               NA        NA       NA            NA
#> 30:              5.5               NA        NA       NA            NA
#> 31:              5.5               NA        NA       NA            NA
#> 32:              5.5               NA        NA       NA            NA
#> 33:               NA               NA        NA       NA            NA
#> 34:              5.5               NA       5.5      5.5           5.5
#> 35:              5.5               NA        NA       NA            NA
#> 36:              5.5               NA        NA       NA            NA
#> 37:               NA               NA        NA       NA            NA
#> 38:              5.5               NA        NA       NA            NA
#> 39:              5.5               NA        NA       NA            NA
#> 40:              5.5               NA        NA       NA            NA
#> 41:               NA               NA        NA       NA            NA
#> 42:              5.5               NA        NA       NA            NA
#> 43:              5.5               NA        NA       NA            NA
#> 44:              5.5               NA        NA       NA            NA
#> 45:               NA               NA        NA       NA            NA
#> 46:              5.5               NA       5.5      5.5           5.5
#> 47:              5.5               NA        NA       NA            NA
#> 48:              5.5               NA       5.5      5.5           5.5
#> 49:               NA               NA        NA       NA            NA
#> 50:              5.5               NA        NA       NA            NA
#> 51:              5.5               NA        NA       NA            NA
#> 52:              5.5               NA        NA       NA            NA
#> 53:               NA               NA        NA       NA            NA
#> 54:              5.5               NA       5.5      5.5           5.5
#> 55:              5.5               NA        NA       NA            NA
#> 56:              5.5               NA        NA       NA            NA
#> 57:               NA               NA        NA       NA            NA
#> 58:              5.5               NA       5.5      5.5           5.5
#> 59:              5.5               NA        NA       NA            NA
#> 60:              5.5               NA        NA       NA            NA
#> 61:               NA               NA        NA       NA            NA
#> 62:              5.5               NA        NA       NA            NA
#> 63:              5.5               NA        NA       NA            NA
#> 64:              5.5               NA        NA       NA            NA
#> 65:               NA               NA        NA       NA            NA
#> 66:              5.5               NA       5.5      5.5           5.5
#> 67:              5.5               NA       5.5      5.5           5.5
#> 68:              5.5               NA       5.5      5.5           5.5
#> 69:               NA               NA        NA       NA            NA
#> 70:              5.5               NA        NA       NA            NA
#> 71:              5.5               NA        NA       NA            NA
#> 72:              5.5               NA        NA       NA            NA
#> 73:               NA               NA        NA       NA            NA
#> 74:              5.5               NA       5.5      5.5           5.5
#> 75:              5.5               NA       5.5      5.5           5.5
#> 76:              5.5               NA       5.5      5.5           5.5
#> 77:               NA               NA        NA       NA            NA
#> 78:              5.5               NA        NA       NA            NA
#> 79:              5.5               NA        NA       NA            NA
#> 80:              5.5               NA        NA       NA            NA
#> 81:               NA               NA        NA       NA            NA
#> 82:              5.5               NA        NA       NA            NA
#> 83:              5.5               NA        NA       NA            NA
#> 84:              5.5               NA        NA       NA            NA
#>     minimum_bid_rate maximum_bid_rate high_rate low_rate stop_out_rate
#>                <num>            <num>     <num>    <num>         <num>
#>     weighted_average_rate percent_amt_at_stop_out
#>                     <num>                   <num>
#>  1:                    NA                      NA
#>  2:                    NA                      NA
#>  3:                    NA                      NA
#>  4:                    NA                      NA
#>  5:                    NA                      NA
#>  6:                    NA                      NA
#>  7:                    NA                      NA
#>  8:                    NA                      NA
#>  9:                    NA                      NA
#> 10:                    NA                      NA
#> 11:                    NA                      NA
#> 12:                    NA                      NA
#> 13:                    NA                      NA
#> 14:                    NA                      NA
#> 15:                    NA                      NA
#> 16:                    NA                      NA
#> 17:                    NA                      NA
#> 18:                    NA                      NA
#> 19:                    NA                      NA
#> 20:                    NA                      NA
#> 21:                    NA                      NA
#> 22:                    NA                      NA
#> 23:                    NA                      NA
#> 24:                    NA                      NA
#> 25:                    NA                      NA
#> 26:                    NA                      NA
#> 27:                    NA                      NA
#> 28:                    NA                      NA
#> 29:                    NA                      NA
#> 30:                    NA                      NA
#> 31:                    NA                      NA
#> 32:                    NA                      NA
#> 33:                    NA                      NA
#> 34:                   5.5                      NA
#> 35:                    NA                      NA
#> 36:                    NA                      NA
#> 37:                    NA                      NA
#> 38:                    NA                      NA
#> 39:                    NA                      NA
#> 40:                    NA                      NA
#> 41:                    NA                      NA
#> 42:                    NA                      NA
#> 43:                    NA                      NA
#> 44:                    NA                      NA
#> 45:                    NA                      NA
#> 46:                   5.5                      NA
#> 47:                    NA                      NA
#> 48:                   5.5                      NA
#> 49:                    NA                      NA
#> 50:                    NA                      NA
#> 51:                    NA                      NA
#> 52:                    NA                      NA
#> 53:                    NA                      NA
#> 54:                   5.5                      NA
#> 55:                    NA                      NA
#> 56:                    NA                      NA
#> 57:                    NA                      NA
#> 58:                   5.5                      NA
#> 59:                    NA                      NA
#> 60:                    NA                      NA
#> 61:                    NA                      NA
#> 62:                    NA                      NA
#> 63:                    NA                      NA
#> 64:                    NA                      NA
#> 65:                    NA                      NA
#> 66:                   5.5                      NA
#> 67:                   5.5                      NA
#> 68:                   5.5                      NA
#> 69:                    NA                      NA
#> 70:                    NA                      NA
#> 71:                    NA                      NA
#> 72:                    NA                      NA
#> 73:                    NA                      NA
#> 74:                   5.5                      NA
#> 75:                   5.5                      NA
#> 76:                   5.5                      NA
#> 77:                    NA                      NA
#> 78:                    NA                      NA
#> 79:                    NA                      NA
#> 80:                    NA                      NA
#> 81:                    NA                      NA
#> 82:                    NA                      NA
#> 83:                    NA                      NA
#> 84:                    NA                      NA
#>     weighted_average_rate percent_amt_at_stop_out
#>                     <num>                   <num>
# }
```
