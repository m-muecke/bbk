
<!-- README.md is generated from README.Rmd. Please edit that file -->

# bbk

<!-- badges: start -->

[![CRAN
status](https://www.r-pkg.org/badges/version/bbk)](https://CRAN.R-project.org/package=bbk)
[![R-universe
version](https://m-muecke.r-universe.dev/bbk/badges/version)](https://m-muecke.r-universe.dev/bbk)
[![R-CMD-check](https://github.com/m-muecke/bbk/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/m-muecke/bbk/actions/workflows/R-CMD-check.yaml)
<!-- badges: end -->

bbk is a minimal R client for the following APIs:

- [Banco Central de la República Argentina
  (BCRA)](https://www.bcra.gob.ar/en/central-bank-api-catalog/)
- [Banco Central do Brasil (BCB)](https://dadosabertos.bcb.gov.br/)
- [Banco de España
  (BdE)](https://www.bde.es/webbe/en/estadisticas/recursos/api-estadisticas-bde.html)
- [Banco de México
  (Banxico)](https://www.banxico.org.mx/SieAPIRest/service/v1/)
- [Banco de Portugal (BdP)](https://bpstat.bportugal.pt/data/docs)
- [Bank for International Settlements
  (BIS)](https://stats.bis.org/api-doc/v1/)
- [Bank of Canada
  (BoC)](https://www.bankofcanada.ca/valet-api-how-to/#about)
- [Bank of England
  (BoE)](https://www.bankofengland.co.uk/boeapps/database)
- [Bank of Israel (BoI)](https://www.boi.org.il/en/)
- [Bank of Japan (BoJ)](https://www.stat-search.boj.or.jp/index_en.html)
- [Banque de France
  (BdF)](https://webstat.banque-france.fr/en/pages/guide-migration-api/)
- [Czech National Bank (CNB)](https://api.cnb.cz/cnbapi/swagger-ui.html)
- [Deutsche Bundesbank (BBk)](https://api.statistiken.bundesbank.de/)
- [European Central Bank
  (ECB)](https://data.ecb.europa.eu/help/api/overview)
- [Federal Reserve Bank of New York (NY
  Fed)](https://markets.newyorkfed.org/static/docs/markets-api.html)
- [National Bank of Belgium (NBB)](https://dataexplorer.nbb.be/)
- [National Bank of Poland (NBP)](https://api.nbp.pl/en.html)
- [Norges Bank
  (NoB)](https://www.norges-bank.no/en/topics/Statistics/open-data/)
- [South African Reserve Bank
  (SARB)](https://custom.resbank.co.za/SarbWebApi/swagger/index.html)
- [Sveriges Riksbank (SRb)](https://developer.api.riksbank.se/)
- [Swiss National Bank (SNB)](https://data.snb.ch/en)
- [Österreichische Nationalbank
  (OeNB)](https://www.oenb.at/en/daten-und-forschung/individuelle-datenabfrage/webservice.html)

> In the future, it may be extended to other central banks and financial
> institutions. Feel free to open an issue if you have a specific
> request.

## Installation

You can install the released version of bbk from
[CRAN](https://CRAN.R-project.org) with:

``` r
install.packages("bbk")
```

And the development version from [GitHub](https://github.com/) with:

``` r
# install.packages("pak")
pak::pak("m-muecke/bbk")
```

## Usage

bbk functions are prefixed according to the central bank they access
(`bbk_`, `ecb_`, `snb_`, `bdp_`, `bis_`, `boe_`, `boi_`, `boj_`, `bde_`,
`bdf_`, `bcb_`, `bcra_`, `banxico_`, `cnb_`, `nbb_`, `nbp_`, `nyfed_`,
`onb_`, `boc_`, `nob_`, `sarb_`, `srb_`) and follow the naming
conventions of their respective APIs.

The typical workflow involves:

1.  Finding the time series identifier on the relevant central bank’s
    website
2.  Using the appropriate bbk function to retrieve the data

``` r
library(bbk)

# Deutsche Bundesbank - fetch 10 year daily yield curve
yield_curve = bbk_data(
  flow = "BBSIS",
  key = "D.I.ZAR.ZI.EUR.S1311.B.A604.R10XX.R.A.A._Z._Z.A",
  start_period = "2020-01-01"
)
```

<img src="man/figures/README-plotting-1.png" alt="" width="100%" />

## Related work

- [BacenAPI](https://CRAN.R-project.org/package=BacenAPI): R package for
  downloading data from the Banco Central do Brasil (BCB).
- [BIS](https://CRAN.R-project.org/package=BIS): R package for
  downloading data from the Bank for International Settlements (BIS).
- [BISdata](https://CRAN.R-project.org/package=BISdata): R package for
  downloading data from the Bank for International Settlements (BIS).
- [boe](https://CRAN.R-project.org/package=boe): R package for
  downloading data from the Bank of England (BoE).
- [BOJ](https://CRAN.R-project.org/package=BOJ): R package for
  downloading data from the Bank of Japan (BoJ).
- [SNBdata](https://CRAN.R-project.org/package=SNBdata): R package for
  downloading data from the Swiss National Bank (SNB).
- [bundesbank](https://CRAN.R-project.org/package=bundesbank): R scripts
  for downloading time-series data from the Bundesbank.
- [czechrates](https://CRAN.R-project.org/package=czechrates): R package
  for Czech National Bank (CNB) foreign exchange and interest rates.
- [ecb](https://CRAN.R-project.org/package=ecb): R interface to the
  European Central Bank’s Statistical Data Warehouse (SDW) API.
- [fredr](https://CRAN.R-project.org/package=fredr): R client for the
  Federal Reserve Bank of St. Louis’ FRED API.
- [GetBCBData](https://CRAN.R-project.org/package=GetBCBData): R package
  for downloading data from the Banco Central do Brasil (BCB).
- [oenb](https://CRAN.R-project.org/package=oenb): R package for
  accessing the OeNB’s API.
- [pdfetch](https://CRAN.R-project.org/package=pdfetch): R package for
  downloading economic and financial time series from public sources.
- [rbcb](https://CRAN.R-project.org/package=rbcb): R interface to the
  Banco Central do Brasil (BCB) web services.
- [rnbp](https://CRAN.R-project.org/package=rnbp): R package for
  accessing the National Bank of Poland (NBP) API.
- [readsdmx](https://CRAN.R-project.org/package=readsdmx): R package for
  reading SDMX data and metadata.
- [rsdmx](https://CRAN.R-project.org/package=rsdmx): R package for
  reading SDMX data and metadata.
- [samadb](https://CRAN.R-project.org/package=samadb): R package for the
  South Africa Macroeconomic Database, which includes South African
  Reserve Bank (SARB) data.
- [siebanxicor](https://CRAN.R-project.org/package=siebanxicor): R
  package for querying data series from the Banco de México (Banxico)
  SIE API.
- [tidyBdE](https://CRAN.R-project.org/package=tidyBdE): R package for
  accessing the Banco de España’s API.
- [valet](https://CRAN.R-project.org/package=valet): R client to the
  Bank of Canada Valet API.
