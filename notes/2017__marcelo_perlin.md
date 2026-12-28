---
type: Talk
title: "GetHFData: An R package for downloading and aggregating high frequency trading data from Bovespa"
description: The GetHFData R package facilitates downloading and aggregating high-frequency trading data from Bovespa.
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Marcelo Perlin
speaker_slug: marcelo_perlin
talk_type: Lightning
time_slot: "09:40 - 10:10"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/MarcoPerlin.pdf"
file_local: "./_cache/files/2017/2017__marcelo_perlin.pdf"
slug: 2017__marcelo_perlin
status: archived
tags: [osqf, 2017, marcelo_perlin, high_frequency_trading_data]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# GetHFData: An R package for downloading and aggregating high frequency trading data from Bovespa

_2017 · Marcelo Perlin (Universidade Federal do Rio Grande do Sul (UFRGS))_

**Headline:** The GetHFData R package facilitates downloading and aggregating high-frequency trading data from Bovespa.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/MarcoPerlin.pdf>
- Local: `./_cache/files/2017/2017__marcelo_perlin.pdf`
- Talk type: Lightning
- Time slot: 09:40 - 10:10

## Topics
- high-frequency trading data
- R package development
- data aggregation
- financial data analysis

## Methods
- xts for time series analysis
- dplyr for data manipulation
- data.table for efficient data handling
- highfrequency for high-frequency data analysis

## Datasets used
- Bovespa equity trade data
- Bovespa derivatives trade data

## Code & tools
- `GetHFData`
- `quantmod`
- `BatchGetSymbols`
- `tidyquant`
- `data.table`
- `xts`
- `highfrequency`

## Key findings
- The package provides one-line code to download raw or aggregated trade data.  
  > Users can download raw or aggregated trade data in one line of code
- It supports filtering by tickers, dates, and market types (equity/derivatives).  
  > Choices of tickers and dates are possible
- The package interfaces directly with Bovespa's FTP site.  
  > The package works by creating an interface to Bovespa's ftp site

## Applications
- financial research
- high-frequency trading analysis
- data aggregation for academic studies

## References cited
- Boudt, Kris, Jonathan Cornelissen, and Scott Payseur. 2017. Highfrequency: Tools for Highfrequency Data Analysis.
- Dancho, Matt, and Davis Vaughan. 2017. Tidyquant: Tidy Quantitative Financial Analysis.
- Dowle, Matt, and Arun Srinivasan. 2017. Data.table: Extension of 'Data.frame'.
- Perlin, Marcelo. 2016. BatchGetSymbols: Downloads and Organizes Financial Data for Multiple Tickers.
- Perlin, Marcelo. 2017. GetHFData: Download and Aggregate High Frequency Trading Data from Bovespa.
- Ryan, Jeffrey A. 2017. Quantmod: Quantitative Financial Modelling Framework.

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- GetHFData: A R Package for Downloading and Aggregating High Frequency Trading Data from Bovespa. Marcelo Perlin, Henrique Ramos (2016). <https://doi.org/10.2139/ssrn.2824058> (free copy: <http://bibliotecadigital.fgv.br/ojs/index.php/rbfin/article/download/64587/65701>)
- tidyquant: Tidy Quantitative Financial Analysis. Matt Dancho, Davis Vaughan (2016), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.tidyquant> (free copy: <https://cran.r-project.org/web/packages/tidyquant/tidyquant.pdf>)
- data.table: Extension of \`data.frame\`. Tyson Barrett, Matt Dowle, Arun Srinivasan et al. (2006), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.data.table> (free copy: <https://cran.r-project.org/web/packages/data.table/data.table.pdf>)
- BatchGetSymbols: Downloads and Organizes Financial Data for Multiple Tickers. Marcelo Perlin (2016), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.batchgetsymbols> (free copy: <https://cran.r-project.org/web/packages/BatchGetSymbols/BatchGetSymbols.pdf>)
- quantmod: Quantitative Financial Modelling Framework. Jeffrey A. Ryan, Joshua M. Ulrich (2007), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.quantmod>

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/marcelo_perlin.md`](../wiki/speakers/marcelo_perlin.md)
- [`topics/high_frequency_trading_data.md`](../wiki/topics/high_frequency_trading_data.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__marcelo_perlin&talk=2017__marcelo_perlin).

