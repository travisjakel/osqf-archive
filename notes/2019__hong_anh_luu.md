---
type: Talk
title: Food price inflation at risk
description: Analyzing food inflation risk using DCC-GARCH models and quantile risk measures to assess volatility and component contributions
timestamp: "2026-12-28T00:00:00Z"
year: 2019
date: ~
speaker: Hong Anh Luu
speaker_slug: hong_anh_luu
talk_type: Talk
time_slot: "16:25 - 16:45"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/HongAnh.pdf"
file_local: "./_cache/files/2019/2019__hong_anh_luu.pdf"
slug: 2019__hong_anh_luu
status: archived
tags: [osqf, 2019, hong_anh_luu]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Food price inflation at risk

_2019 · Hong Anh Luu (Solvay Business School, Vrije Universiteit Brussel, Belgium; Department of Economics, Ghent University, Belgium; School of Business and Economics, Vrije Universiteit Amsterdam, Netherlands)_

**Headline:** Analyzing food inflation risk using DCC-GARCH models and quantile risk measures to assess volatility and component contributions

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2019/HongAnh.pdf>
- Local: `./_cache/files/2019/2019__hong_anh_luu.pdf`
- Talk type: Talk
- Time slot: 16:25 - 16:45

## Topics
- food inflation risk analysis
- quantile risk measures
- DCC-GARCH modeling
- risk decomposition in portfolios

## Methods
- DCC-GARCH models
- VaR and quantile risk measures
- rolling window forecasts
- modified VaR calculation

## Datasets used
- FAO food price index data
- custom calculated inflation rates from FAO data

## Code & tools
- `PerformanceAnalytics`
- `rugarch`
- `rmgarch`
- CFVaR (custom function)

## Key findings
- Food inflation volatility was 2.45% with 5% quantile -4.1% and 95% quantile 3.8%  
  > Volatility = 2.45%

5% quantile = -4.1%

95% quantile = 3.8%
- Cereals contributed 26% to unconditional food volatility  
  > Contributions of components in unconditional food volatility

Cereals: 0.26
- Cereals showed highest correlation (0.71) with overall food inflation  
  > Correlation       Meat           Dairy         Cereals         Oils          Sugar
Food           0.53           0.57           0.71           0.63           0.43

## Applications
- central bank policy
- risk management in food markets
- portfolio hedging strategies

## References cited
- Boudt, K. et al. (2008)
- Engle, R. (2002)
- FAO (2018)
- Ghalanos, A. (2019a)
- Ghalanos, A. (2019b)
- Pearson, N.D. (2011)
- Santos, A.A. et al. (2012)
- Zangari, P. (1996)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Dynamic Conditional Correlation. Robert Engle (2002), *Journal of Business & Economic Statistics*. <https://doi.org/10.1198/073500102288618487> (free copy: <https://doi.org/10.2139/ssrn.236998>)
- Estimation and decomposition of downside risk for portfolios with non-normal returns. Kris Boudt, Brian Peterson, Christophe Croux (2008), *The Journal of Risk*. <https://doi.org/10.21314/jor.2008.188> (free copy: <https://lirias.kuleuven.be/retrieve/059ab980-ab17-449a-aaa0-5a4edfd6cb9a>)
- Theoretical and Empirical properties of Dynamic Conditional Correlation Multivariate GARCH. Robert Engle, Kevin Sheppard (2001). <https://doi.org/10.3386/w8554>
- Comparing Univariate and Multivariate Models to Forecast Portfolio Value-at-Risk. A. A. P. Santos, F. J. Nogales, E. Ruiz (2012), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbs015> (free copy: <http://hdl.handle.net/10016/22359>)

## See also
- [`years/2019.md`](../wiki/years/2019.md)
- [`speakers/hong_anh_luu.md`](../wiki/speakers/hong_anh_luu.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202019__hong_anh_luu&talk=2019__hong_anh_luu).

