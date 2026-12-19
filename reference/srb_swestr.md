# Fetch Sveriges Riksbank (SRb) SWESTR rates

Retrieve the Swedish krona Short Term Rate (SWESTR), its compounded
averages, or its index from the Sveriges Riksbank SWESTR API.

## Usage

``` r
srb_swestr(
  series = "SWESTR",
  start_date = NULL,
  end_date = NULL,
  api_key = srb_key()
)
```

## Source

<https://developer.api.riksbank.se/>

## Arguments

- series:

  (`character(1)`)  
  The series to query. One of `"SWESTR"` for the rate, `"SWESTRAVG1W"`,
  `"SWESTRAVG1M"`, `"SWESTRAVG2M"`, `"SWESTRAVG3M"`, or `"SWESTRAVG6M"`
  for a compounded average, or `"SWESTRINDEX"` for the index. Default
  `"SWESTR"`.

- start_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  Start date of the data (e.g., `"2024-01-01"`). If `NULL`, all
  available data is returned. Default `NULL`.

- end_date:

  (`Date(1)` \| `character(1)` \| `NULL`)  
  End date of the data, in the same format as start_date. If `NULL`,
  data up to the latest available date is returned. Default `NULL`.

- api_key:

  (`character(1)` \| `NULL`)  
  An optional key for the Riksbank API portal. Without a key, the SWEA
  and SWESTR APIs allow 5 calls per minute and 1,000 per day per IP
  address, and a free key from <https://developer.api.riksbank.se/>
  raises this to 200 calls per minute and 30,000 per week. Defaults to
  the `RIKSBANK_KEY` environment variable, or `NULL` if it isn't set.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested data. The `value` column holds the rate or average in
percent, or the index value. `"SWESTR"` also returns the trimmed
`pctl12_5` and `pctl87_5` percentiles, the `volume` in millions of
Swedish kronor, and the number of transactions and reporting agents,
which are `NA` on days when the Riksbank used an alternative
calculation. The compounded averages also return the `start_date` of the
averaging period.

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
[`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md)

## Examples

``` r
# \donttest{
# fetch the SWESTR rate
srb_swestr(start_date = "2024-01-01", end_date = "2024-01-31")
#> Waiting 58s for retry backoff ■                               
#> Waiting 58s for retry backoff ■■                              
#> Waiting 58s for retry backoff ■■■                             
#> Waiting 58s for retry backoff ■■■■■                           
#> Waiting 58s for retry backoff ■■■■■■                          
#> Waiting 58s for retry backoff ■■■■■■■■                        
#> Waiting 58s for retry backoff ■■■■■■■■■                       
#> Waiting 58s for retry backoff ■■■■■■■■■■■                     
#> Waiting 58s for retry backoff ■■■■■■■■■■■■                    
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■                  
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■                
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■               
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■             
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■            
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■■■          
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■■■■         
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■■■■■■       
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■■■■■■■      
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■■■■■■■■■    
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■   
#> Waiting 58s for retry backoff ■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■■ 
#>           date    key value pctl12_5 pctl87_5 volume number_of_transactions
#>         <Date> <char> <num>    <num>    <num>  <int>                  <int>
#>  1: 2024-01-02 SWESTR 3.892     3.82     3.90  47734                    110
#>  2: 2024-01-03 SWESTR 3.880     3.77     3.90  35423                    109
#>  3: 2024-01-04 SWESTR 3.878     3.80     3.90  36297                    118
#>  4: 2024-01-05 SWESTR 3.881     3.80     3.90  35197                    121
#>  5: 2024-01-08 SWESTR 3.883     3.80     3.90  44770                    127
#>  6: 2024-01-09 SWESTR 3.886     3.80     3.90  40472                    128
#>  7: 2024-01-10 SWESTR 3.885     3.80     3.90  40500                    126
#>  8: 2024-01-11 SWESTR 3.890     3.80     3.90  42735                    129
#>  9: 2024-01-12 SWESTR 3.887     3.80     3.90  46020                    124
#> 10: 2024-01-15 SWESTR 3.889     3.85     3.90  52351                    127
#> 11: 2024-01-16 SWESTR 3.889     3.80     3.90  47044                    124
#> 12: 2024-01-17 SWESTR 3.892     3.85     3.90  63539                    128
#> 13: 2024-01-18 SWESTR 3.892     3.85     3.90  55016                    133
#> 14: 2024-01-19 SWESTR 3.900     3.85     4.00  54195                    135
#> 15: 2024-01-22 SWESTR 3.888     3.85     3.90  49800                    134
#> 16: 2024-01-23 SWESTR 3.893     3.85     3.90  48432                    135
#> 17: 2024-01-24 SWESTR 3.906     3.90     4.00  66618                    139
#> 18: 2024-01-25 SWESTR 3.898     3.85     3.90  58516                    142
#> 19: 2024-01-26 SWESTR 3.900     3.90     3.90  55011                    147
#> 20: 2024-01-29 SWESTR 3.897     3.85     3.90  53426                    146
#> 21: 2024-01-30 SWESTR 3.900     3.85     3.94  54123                    140
#> 22: 2024-01-31 SWESTR 3.896     3.85     3.90  50506                    127
#>           date    key value pctl12_5 pctl87_5 volume number_of_transactions
#>         <Date> <char> <num>    <num>    <num>  <int>                  <int>
#>     number_of_agents alternative_calculation alternative_calculation_reason
#>                <int>                  <lgcl>                         <char>
#>  1:                6                   FALSE                           <NA>
#>  2:                6                   FALSE                           <NA>
#>  3:                6                   FALSE                           <NA>
#>  4:                6                   FALSE                           <NA>
#>  5:                6                   FALSE                           <NA>
#>  6:                6                   FALSE                           <NA>
#>  7:                6                   FALSE                           <NA>
#>  8:                6                   FALSE                           <NA>
#>  9:                6                   FALSE                           <NA>
#> 10:                6                   FALSE                           <NA>
#> 11:                6                   FALSE                           <NA>
#> 12:                6                   FALSE                           <NA>
#> 13:                6                   FALSE                           <NA>
#> 14:                6                   FALSE                           <NA>
#> 15:                6                   FALSE                           <NA>
#> 16:                6                   FALSE                           <NA>
#> 17:                6                   FALSE                           <NA>
#> 18:                6                   FALSE                           <NA>
#> 19:                7                   FALSE                           <NA>
#> 20:                6                   FALSE                           <NA>
#> 21:                6                   FALSE                           <NA>
#> 22:                6                   FALSE                           <NA>
#>     number_of_agents alternative_calculation alternative_calculation_reason
#>                <int>                  <lgcl>                         <char>
#>        publication_time republication
#>                  <POSc>        <lgcl>
#>  1: 2024-01-03 08:00:00         FALSE
#>  2: 2024-01-04 08:00:00         FALSE
#>  3: 2024-01-05 08:00:00         FALSE
#>  4: 2024-01-08 08:00:00         FALSE
#>  5: 2024-01-09 08:00:00         FALSE
#>  6: 2024-01-10 08:00:00         FALSE
#>  7: 2024-01-11 08:00:00         FALSE
#>  8: 2024-01-12 08:00:00         FALSE
#>  9: 2024-01-15 08:00:00         FALSE
#> 10: 2024-01-16 08:00:00         FALSE
#> 11: 2024-01-17 08:00:00         FALSE
#> 12: 2024-01-18 08:00:00         FALSE
#> 13: 2024-01-19 08:00:00         FALSE
#> 14: 2024-01-22 08:00:00         FALSE
#> 15: 2024-01-23 08:00:00         FALSE
#> 16: 2024-01-24 08:00:00         FALSE
#> 17: 2024-01-25 08:00:00         FALSE
#> 18: 2024-01-26 08:00:00         FALSE
#> 19: 2024-01-29 08:00:00         FALSE
#> 20: 2024-01-30 08:00:00         FALSE
#> 21: 2024-01-31 08:00:00         FALSE
#> 22: 2024-02-01 08:00:00         FALSE
#>        publication_time republication
#>                  <POSc>        <lgcl>

# fetch the 3-month compounded average
srb_swestr("SWESTRAVG3M", start_date = "2024-01-01", end_date = "2024-01-31")
#>           date         key   value start_date    publication_time republication
#>         <Date>      <char>   <num>     <Date>              <POSc>        <lgcl>
#>  1: 2024-01-02 SWESTRAVG3M 3.50363 2023-10-02 2024-01-02 08:05:00         FALSE
#>  2: 2024-01-03 SWESTRAVG3M 3.50363 2023-10-03 2024-01-03 08:05:00         FALSE
#>  3: 2024-01-04 SWESTRAVG3M 3.50355 2023-10-04 2024-01-04 08:05:00         FALSE
#>  4: 2024-01-05 SWESTRAVG3M 3.50344 2023-10-05 2024-01-05 08:05:00         FALSE
#>  5: 2024-01-08 SWESTRAVG3M 3.51215 2023-10-06 2024-01-08 08:05:00         FALSE
#>  6: 2024-01-09 SWESTRAVG3M 3.50327 2023-10-09 2024-01-09 08:05:00         FALSE
#>  7: 2024-01-10 SWESTRAVG3M 3.50331 2023-10-10 2024-01-10 08:05:00         FALSE
#>  8: 2024-01-11 SWESTRAVG3M 3.50326 2023-10-11 2024-01-11 08:05:00         FALSE
#>  9: 2024-01-12 SWESTRAVG3M 3.50327 2023-10-12 2024-01-12 08:05:00         FALSE
#> 10: 2024-01-15 SWESTRAVG3M 3.51219 2023-10-13 2024-01-15 08:05:00         FALSE
#> 11: 2024-01-16 SWESTRAVG3M 3.50335 2023-10-16 2024-01-16 08:05:00         FALSE
#> 12: 2024-01-17 SWESTRAVG3M 3.50340 2023-10-17 2024-01-17 08:05:00         FALSE
#> 13: 2024-01-18 SWESTRAVG3M 3.50348 2023-10-18 2024-01-18 08:05:00         FALSE
#> 14: 2024-01-19 SWESTRAVG3M 3.50352 2023-10-19 2024-01-19 08:05:00         FALSE
#> 15: 2024-01-22 SWESTRAVG3M 3.51280 2023-10-20 2024-01-22 08:05:00         FALSE
#> 16: 2024-01-23 SWESTRAVG3M 3.50390 2023-10-23 2024-01-23 08:05:00         FALSE
#> 17: 2024-01-24 SWESTRAVG3M 3.50373 2023-10-24 2024-01-24 08:05:00         FALSE
#> 18: 2024-01-25 SWESTRAVG3M 3.50374 2023-10-25 2024-01-25 08:05:00         FALSE
#> 19: 2024-01-26 SWESTRAVG3M 3.50375 2023-10-26 2024-01-26 08:05:00         FALSE
#> 20: 2024-01-29 SWESTRAVG3M 3.51299 2023-10-27 2024-01-29 08:05:00         FALSE
#> 21: 2024-01-30 SWESTRAVG3M 3.50400 2023-10-30 2024-01-30 08:05:00         FALSE
#> 22: 2024-01-31 SWESTRAVG3M 3.50409 2023-10-31 2024-01-31 08:05:00         FALSE
#>           date         key   value start_date    publication_time republication
#>         <Date>      <char>   <num>     <Date>              <POSc>        <lgcl>

# fetch the index
srb_swestr("SWESTRINDEX", start_date = "2024-01-01", end_date = "2024-01-31")
#>           date         key    value    publication_time republication
#>         <Date>      <char>    <num>              <POSc>        <lgcl>
#>  1: 2024-01-02 SWESTRINDEX 103.8710 2024-01-02 08:05:00         FALSE
#>  2: 2024-01-03 SWESTRINDEX 103.8822 2024-01-03 08:05:00         FALSE
#>  3: 2024-01-04 SWESTRINDEX 103.8934 2024-01-04 08:05:00         FALSE
#>  4: 2024-01-05 SWESTRINDEX 103.9046 2024-01-05 08:05:00         FALSE
#>  5: 2024-01-08 SWESTRINDEX 103.9382 2024-01-08 08:05:00         FALSE
#>  6: 2024-01-09 SWESTRINDEX 103.9494 2024-01-09 08:05:00         FALSE
#>  7: 2024-01-10 SWESTRINDEX 103.9607 2024-01-10 08:05:00         FALSE
#>  8: 2024-01-11 SWESTRINDEX 103.9719 2024-01-11 08:05:00         FALSE
#>  9: 2024-01-12 SWESTRINDEX 103.9831 2024-01-12 08:05:00         FALSE
#> 10: 2024-01-15 SWESTRINDEX 104.0168 2024-01-15 08:05:00         FALSE
#> 11: 2024-01-16 SWESTRINDEX 104.0280 2024-01-16 08:05:00         FALSE
#> 12: 2024-01-17 SWESTRINDEX 104.0393 2024-01-17 08:05:00         FALSE
#> 13: 2024-01-18 SWESTRINDEX 104.0505 2024-01-18 08:05:00         FALSE
#> 14: 2024-01-19 SWESTRINDEX 104.0618 2024-01-19 08:05:00         FALSE
#> 15: 2024-01-22 SWESTRINDEX 104.0956 2024-01-22 08:05:00         FALSE
#> 16: 2024-01-23 SWESTRINDEX 104.1068 2024-01-23 08:05:00         FALSE
#> 17: 2024-01-24 SWESTRINDEX 104.1181 2024-01-24 08:05:00         FALSE
#> 18: 2024-01-25 SWESTRINDEX 104.1294 2024-01-25 08:05:00         FALSE
#> 19: 2024-01-26 SWESTRINDEX 104.1407 2024-01-26 08:05:00         FALSE
#> 20: 2024-01-29 SWESTRINDEX 104.1745 2024-01-29 08:05:00         FALSE
#> 21: 2024-01-30 SWESTRINDEX 104.1858 2024-01-30 08:05:00         FALSE
#> 22: 2024-01-31 SWESTRINDEX 104.1971 2024-01-31 08:05:00         FALSE
#>           date         key    value    publication_time republication
#>         <Date>      <char>    <num>              <POSc>        <lgcl>
# }
```
