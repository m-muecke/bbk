# Fetch Sveriges Riksbank (SRb) series metadata

Retrieve available series or group metadata from the Sveriges Riksbank
SWEA API, or the series of the monetary policy data API.

## Usage

``` r
srb_series(type = "series", api_key = srb_key())
```

## Source

<https://developer.api.riksbank.se/>

## Arguments

- type:

  (`character(1)`)  
  The type of metadata to query. One of `"series"` or `"groups"` for the
  SWEA series that
  [`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md)
  accepts and their groups, or `"forecasts"` for the series that
  [`srb_forecasts()`](https://m-muecke.github.io/bbk/reference/srb_forecasts.md)
  accepts. Default `"series"`.

- api_key:

  (`character(1)` \| `NULL`)  
  An optional key for the Riksbank API portal, used for `"series"` and
  `"groups"`. See
  [`srb_data()`](https://m-muecke.github.io/bbk/reference/srb_data.md).
  Defaults to the `RIKSBANK_KEY` environment variable, or `NULL` if it
  isn't set.

## Value

A
[`data.table::data.table()`](https://rdrr.io/pkg/data.table/man/data.table.html)
with the requested metadata.

## See also

Other metadata:
[`banxico_metadata()`](https://m-muecke.github.io/bbk/reference/banxico_metadata.md),
[`bbk_dimension()`](https://m-muecke.github.io/bbk/reference/bbk_dimension.md),
[`bbk_metadata()`](https://m-muecke.github.io/bbk/reference/bbk_metadata.md),
[`bcb_currencies()`](https://m-muecke.github.io/bbk/reference/bcb_currencies.md),
[`bcra_currencies()`](https://m-muecke.github.io/bbk/reference/bcra_currencies.md),
[`bcra_series()`](https://m-muecke.github.io/bbk/reference/bcra_series.md),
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
[`srb_calendar()`](https://m-muecke.github.io/bbk/reference/srb_calendar.md)

## Examples

``` r
# \donttest{
srb_series()
#>          series_id                                   source
#>             <char>                                   <char>
#>   1:   SECBREPOEFF                        Sveriges Riksbank
#>   2:   SECBDEPOEFF                        Sveriges Riksbank
#>   3:   SECBLENDEFF                        Sveriges Riksbank
#>   4:   SECBLIKVEFF                        Sveriges Riksbank
#>   5:   SECBMARGEFF                        Sveriges Riksbank
#>  ---                                                       
#> 113:     SEKZARPMI                        Sveriges Riksbank
#> 114:        SEKSDR        International Monetary Fund (IMF)
#> 115:      SEKKIX92  National Institute of Economic Research
#> 116: SEKUSDFO3MFIX Bank for International Settlements (BIS)
#> 117: SEKUSDFO6MFIX Bank for International Settlements (BIS)
#>                     short_description                           mid_description
#>                                <char>                                    <char>
#>   1:                      Policy rate                               Policy rate
#>   2:                     Deposit rate                              Deposit rate
#>   3:                     Lending rate                              Lending rate
#>   4:          Liquidity facility rate                   Liquidity facility rate
#>   5:                    Marginal rate                             Marginal rate
#>  ---                                                                           
#> 113:                              ZAR                    ZAR South Africa, rand
#> 114:                              SDR      SDR Special Drawing Rights (SEK/SDR)
#> 115:                        KIX-index                         Svenskt KIX-index
#> 116: SEK/USD Forward Premium 3 Months SEK/USD Forward Premium Maturity 3-Months
#> 117: SEK/USD Forward Premium 6 Months SEK/USD Forward Premium Maturity 6-Months
#>                                                                                                                                                                                                                                                                                                            long_description
#>                                                                                                                                                                                                                                                                                                                      <char>
#>   1:                                                                           The policy rate is the interest rate at which the banks can borrow or deposit in the Riksbank over a 7-day period. The policy rate is the Riksbank's most important key rate.\nThe policy rate was called The repo rate until June 8, 2022. 
#>   2: The deposit rate is the rate of interest banks receive when they deposit funds in their accounts at the Riksbank overnight and is always 0.75 percentage points lower than the policy rate. The deposit rate is the floor of what is known as the interest rate corridor and is one of the Riksbank's three key rates.
#>   3:                           The lending rate is the rate of interest banks pay when they borrow overnight funds from the Riksbank and is always 0.75 percentage points higher than the policy rate. The lending rate is known as the ceiling of the interest rate corridor and is one of the Riksbank's three key rates.
#>   4:                                                                                     The liquidity facility rate is the interest rate for the lending that the Riksbank offers to the banks in the supplementary liquidity facility. This interest rate is currently 0.75 percentage points higher than the policy rate
#>   5:                                                                                         The marginal rate was the Riksbank's key rate from December 1985 until the end of May 1994. The marginal rate was the rate at which banks could marginally borrow from or deposit in the Riksbank in the interest rate ladder.
#>  ---                                                                                                                                                                                                                                                                                                                       
#> 113:                                                                                                                                                                                                                                                                                                     South African rand
#> 114:                                                                                                                                                                                                                                                                                       Special Drawing Rights (SEK/SDR)
#> 115:                                                                                                                                                                                                                                                                                                      Svenskt KIX-index
#> 116:                                                                                                                                                                                                                                                                              SEK/USD Forward Premium Maturity 3-Months
#> 117:                                                                                                                                                                                                                                                                              SEK/USD Forward Premium Maturity 6-Months
#>      group_id observation_max_date observation_min_date series_closed
#>         <int>               <char>               <char>        <lgcl>
#>   1:        2           2026-12-18           1994-06-01         FALSE
#>   2:        2           2026-12-18           1994-06-01         FALSE
#>   3:        2           2026-12-18           1994-06-01         FALSE
#>   4:        2           2026-12-18           2022-06-08         FALSE
#>   5:        2           1994-05-31           1987-01-30          TRUE
#>  ---                                                                 
#> 113:      130           2026-12-17           1994-03-01         FALSE
#> 114:      138           2026-12-17           2011-06-27         FALSE
#> 115:      151           2026-12-17           1992-11-18         FALSE
#> 116:      155           2026-12-17           1980-01-02         FALSE
#> 117:      155           2026-12-17           1980-01-02         FALSE

# series with forecasts
srb_series("forecasts")
#>         series_id decimals start_date
#>            <char>    <int>     <Date>
#>  1:   SEQGDPNAASA        0 1981-03-31
#>  2:   SEQGDPNAYSA        2 1981-03-31
#>  3:   SEQGDPNAACA        0 1981-03-31
#>  4:   SEQGDPNAYCA        2 1982-03-31
#>  5:   SEQGDPNAANA        0 1981-03-31
#>  6:   SEQGDPNAYNA        2 1982-03-31
#>  7:  SEQGDPGAPYSA        2 1982-03-31
#>  8:  SEQRATENAYNA        2 1990-03-31
#>  9:   SEQPOPNAANA        2 1981-03-31
#> 10:   SEQLABEPASA        2 1981-03-31
#> 11:   SEQLABLFASA        2 1981-03-31
#> 12:   SEQLABUEASA        2 2001-03-31
#> 13:   SEQKIXNAANA        2 1993-03-31
#> 14:   SEMCPINAANA        2 1980-03-31
#> 15:   SEMCPINAYNA        2 1981-03-31
#> 16:  SEMCPIFNAANA        2 1987-01-31
#> 17:  SEMCPIFNAYNA        2 1988-01-31
#> 18: SEMCPIFFEXANA        2 1987-01-31
#> 19: SEMCPIFFEXYNA        2 1988-01-31
#> 20:   SEAPBSNAYNA        1 1995-12-31
#> 21:   SEACOMNAYCA        1 1994-12-31
#> 22:   SEAWAGNAYCA        1 1994-12-31
#> 23:   SEAWAGKLYNA        1 1994-12-31
#> 24:    SEDMENAYNA        2 1994-12-31
#>         series_id decimals start_date
#>            <char>    <int>     <Date>
#>                                               description
#>                                                    <char>
#>  1:                                                   GDP
#>  2:                                                   GDP
#>  3:                                                   GDP
#>  4:                                                   GDP
#>  5:                                                   GDP
#>  6:                                                   GDP
#>  7:                                               GDP gap
#>  8:                                           Policy Rate
#>  9:                               Population, 15-74 years
#> 10:                         Employed persons, 15-74 years
#> 11:                                          Labour Force
#> 12:                                     Unemployment rate
#> 13:                            Nominal exchange rate, KIX
#> 14:                                                   CPI
#> 15:                                                   CPI
#> 16:                                                  CPIF
#> 17:                                                  CPIF
#> 18:                                 CPIF excluding energy
#> 19:                                 CPIF excluding energy
#> 20:                        General government net lending
#> 21:                                Hourly labour cost, NA
#> 22:                                       Hourly wage, NA
#> 23:                                      Hourly wage, NMO
#> 24: Policy rate expectations according to forward pricing
#>                                               description
#>                                                    <char>
#>                                  source_agency
#>                                         <char>
#>  1:         Statistics Sweden and the Riksbank
#>  2:         Statistics Sweden and the Riksbank
#>  3:         Statistics Sweden and the Riksbank
#>  4:         Statistics Sweden and the Riksbank
#>  5:         Statistics Sweden and the Riksbank
#>  6:         Statistics Sweden and the Riksbank
#>  7:                               The Riksbank
#>  8:                               The Riksbank
#>  9:         Statistics Sweden and the Riksbank
#> 10:         Statistics Sweden and the Riksbank
#> 11:         Statistics Sweden and the Riksbank
#> 12:         Statistics Sweden and the Riksbank
#> 13:                               The Riksbank
#> 14:         Statistics Sweden and the Riksbank
#> 15:         Statistics Sweden and the Riksbank
#> 16:         Statistics Sweden and the Riksbank
#> 17:         Statistics Sweden and the Riksbank
#> 18:         Statistics Sweden and the Riksbank
#> 19:         Statistics Sweden and the Riksbank
#> 20:         Statistics Sweden and the Riksbank
#> 21:         Statistics Sweden and the Riksbank
#> 22:         Statistics Sweden and the Riksbank
#> 23: National mediation office and the Riksbank
#> 24:                               The Riksbank
#>                                  source_agency
#>                                         <char>
#>                                          unit
#>                                        <char>
#>  1:             Million, SEK, constant prices
#>  2: Annual percentage change, constant prices
#>  3:             Million, SEK, constant prices
#>  4:                  Annual percentage change
#>  5:             Million, SEK, constant prices
#>  6:                  Annual percentage change
#>  7:                                  Per cent
#>  8:                                  Per cent
#>  9:                        Thousands, persons
#> 10:                        Thousands, persons
#> 11:                        Thousands, persons
#> 12:                  Per cent of labour force
#> 13:                  Index, 18 Nov 1992 = 100
#> 14:                         Index, 1980 = 100
#> 15:                  Annual percentage change
#> 16:                         Index, 1987 = 100
#> 17:                  Annual percentage change
#> 18:                         Index, 1987 = 100
#> 19:                  Annual percentage change
#> 20:                                  Per cent
#> 21:                  Annual percentage change
#> 22:                  Annual percentage change
#> 23:                  Annual percentage change
#> 24:                                  Per cent
#>                                          unit
#>                                        <char>
#>                                                                                                                                                                                                            note
#>                                                                                                                                                                                                          <char>
#>  1:          Reference year at time of publication. Seasonal and calendar adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  2:                                                 Seasonal and calendar adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  3:                       Reference year at time of publication. Calendar adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  4:                                                              Calendar adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  5:                                               Reference year at time of publication. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  6:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  7: Deviation from the Riksbank's potential levels. Seasonal and calendar adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  8:                                                               Quarterly mean values. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#>  9:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 10:                                                              Seasonal adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 11:                                                              Seasonal adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 12:                                                              Seasonal adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 13:                                                               Quarterly mean values. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 14:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 15:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 16:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 17:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 18:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 19:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 20:                                                                        Share of GDP. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 21:                                                              Calendar adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 22:                                                              Calendar adjusted data. 2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 23:                                                                                      2020:2 excluded because the Riksbank based its analysis on two different scenarios, rather than one specific forecast.
#> 24:                                                                                                                                                                                                        <NA>
#>                                                                                                                                                                                                            note
#>                                                                                                                                                                                                          <char>
# }
```
