---
type: Talk
title: Predicting Cryptocurrencies Time-Series
description: "The talk presents a method for predicting cryptocurrency time series using the eDMA R package, comparing models like DMA and DMS to improve forecasting accuracy."
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Leopoldo Catania
speaker_slug: leopoldo_catania
talk_type: Talk
time_slot: "09:55 - 10:15"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/LeopoldoCantania.pdf"
file_local: "./_cache/files/2018/2018__leopoldo_catania.pdf"
slug: 2018__leopoldo_catania
status: archived
tags: [osqf, 2018, leopoldo_catania]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Predicting Cryptocurrencies Time-Series

_2018 · Leopoldo Catania (Aarhus BSS and CREATES)_

**Headline:** The talk presents a method for predicting cryptocurrency time series using the eDMA R package, comparing models like DMA and DMS to improve forecasting accuracy.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/LeopoldoCantania.pdf>
- Local: `./_cache/files/2018/2018__leopoldo_catania.pdf`
- Talk type: Talk
- Time slot: 09:55 - 10:15

## Topics
- cryptocurrency forecasting
- dynamic model averaging
- econometric modeling
- R package applications

## Methods
- Dynamic Linear Models (DLM)
- Dynamic Model Averaging (DMA)
- Dynamic Model Selection (DMS)
- Kalman Filter
- parallel computing with OpenMP

## Datasets used
- BTC (Bitcoin)
- ETH (Ethereum)
- XRP (Ripple)
- LTC (Litecoin)
- CDS 5y (Europe credit default swap index)
- ES 600 (Stoxx Europe 600)
- GLD (Gold Bullion)
- NK 225 (Nikkei 225)
- SP 500 (S&P 500)
- SV (Silver)
- BD 1m (US Treasury 1-Month)
- BD 10y (US Treasury 10-Year)
- VIX (Volatility Index)

## Code & tools
- eDMA (R package)
- `Rcpp`
- `RcppArmadillo`
- `OpenMP`
- Armadillo (C++ library)

## Key findings
- Combining univariate models via DMA improves point forecasting accuracy for cryptocurrencies.  
  > We find statistical significant improvements in point forecasting when using combinations of univariate models.
- The eDMA package achieves significant computational speedups over existing implementations.  
  > Table: Ratio of computation time between the dma() function... eDMA package using different values of T and n.
- Posterior inclusion probabilities reveal time-varying predictor relevance in cryptocurrency forecasting.  
  > Figure: Posterior inclusion probabilities of the predictors using simulated data.

## Applications
- asset allocation
- risk management
- derivative pricing

## References cited
- Catania, Grassi, and Ravazzolo (2018)
- Catania and Nonejad (2018)
- Raftery et al. (2010)
- Dangl and Halling (2012)
- West and Harrison (1999)
- Stock and Watson (1999)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- RcppArmadillo: Accelerating R with high-performance C++ linear algebra. Dirk Eddelbuettel, Conrad Sanderson (2014), *Computational Statistics & Data Analysis*. <https://doi.org/10.1016/j.csda.2013.02.005> (free copy: <https://eprints.qut.edu.au/57210/1/eddelbuettel_rcpp_armadillo_csda_2013.pdf>)
- Forecasting inflation. James H Stock, Mark W Watson (1999), *Journal of Monetary Economics*. <https://doi.org/10.1016/s0304-3932(99)00027-6>
- Online Prediction Under Model Uncertainty via Dynamic Model Averaging: Application to a Cold Rolling Mill. Adrian E. Raftery, Miroslav Kárný, Pavel Ettler (2010), *Technometrics*. <https://doi.org/10.1198/tech.2009.08104> (free copy: <https://library.utia.cas.cz/separaty/2010/AS/karny-0342595.pdf>)
- Rcpp: Seamless R and C++ Integration. Dirk Eddelbuettel, Romain François (2011), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v040.i08>
- Dynamic Model Averaging for Practitioners in Economics and Finance: The eDMA Package. Leopoldo Catania, Nima Nonejad (2018), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v084.i11>

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/leopoldo_catania.md`](../wiki/speakers/leopoldo_catania.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__leopoldo_catania&talk=2018__leopoldo_catania).

