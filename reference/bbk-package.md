# bbk: Client for Central Bank APIs

A client for retrieving data and metadata from central bank APIs
including 'Banco Central de la República Argentina' (BCRA), 'Banco
Central do Brasil' (BCB), 'Banco de España' (BdE), 'Banco de México'
(Banxico), 'Banco de Portugal' (BdP), 'Bank for International
Settlements' (BIS), 'Bank of Canada' (BoC), 'Bank of England' (BoE),
'Bank of Israel' (BoI), 'Bank of Japan' (BoJ), 'Banque de France' (BdF),
'Czech National Bank' (CNB), 'Deutsche Bundesbank' (BBk), 'European
Central Bank' (ECB), 'Federal Reserve Bank of New York' (NY Fed),
'National Bank of Belgium' (NBB), 'National Bank of Poland' (NBP),
'Norges Bank' (NoB), 'Oesterreichische Nationalbank' (OeNB), 'South
African Reserve Bank' (SARB), 'Sveriges Riksbank' (SRb), and 'Swiss
National Bank' (SNB).

## Options

- `bbk.cache`: Cache API responses on disk. Default `FALSE`. See
  [`bbk_cache_dir()`](https://m-muecke.github.io/bbk/reference/cache.md).

- `bbk.cache_max_age`: Delete cached responses older than this many
  seconds. Default `86400` (1 day). It doesn't extend how long a
  response is reused, which each API decides. See
  [`bbk_cache_dir()`](https://m-muecke.github.io/bbk/reference/cache.md).

- `bbk.progress`: Show a progress bar for paginated requests that take
  longer than a few seconds. Default `TRUE`. Set to `FALSE` to hide it.

## See also

Useful links:

- <https://m-muecke.github.io/bbk/>

- <https://github.com/m-muecke/bbk>

- Report bugs at <https://github.com/m-muecke/bbk/issues>

## Author

**Maintainer**: Maximilian Mücke <muecke.maximilian@gmail.com>
([ORCID](https://orcid.org/0009-0000-9432-9795))

Authors:

- Maximilian Mücke <muecke.maximilian@gmail.com>
  ([ORCID](https://orcid.org/0009-0000-9432-9795))
