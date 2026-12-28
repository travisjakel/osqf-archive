---
type: Talk
title: Risk Modeling with R
description: "Presentation on financial risk modeling techniques including fat tails, volatility clustering, copulae, and R-based implementations."
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Pfaff
speaker_slug: pfaff
talk_type: Keynote
time_slot: "11:00 - 12:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/BernhardPfaff.pdf"
file_local: "./_cache/files/2010/2010__pfaff.pdf"
slug: 2010__pfaff
status: archived
tags: [osqf, 2010, pfaff]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Risk Modeling with R

_2010 · Pfaff (Invesco Asset Management Deutschland GmbH)_

**Headline:** Presentation on financial risk modeling techniques including fat tails, volatility clustering, copulae, and R-based implementations.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/BernhardPfaff.pdf>
- Local: `./_cache/files/2010/2010__pfaff.pdf`
- Talk type: Keynote
- Time slot: 11:00 - 12:00

## Topics
- Market Risk
- Risk Measures
- Extreme Value Theory
- Volatility Modeling
- Dependence Modeling
- Copula-GARCH

## Methods
- Block-Maxima
- Peaks-over-Threshold
- Generalized Extreme Value Distribution
- Generalized Pareto Distribution
- Poisson-Point-Process

## Datasets used
*(none extracted)*

## Code & tools
- `timeSeries`
- `xts`
- `zoo`
- `fBasics`
- `fSeries`
- `actuar`
- `fPortfolio`
- `PerformanceAnalytics`
- `QRMlib`
- `VaR`

## Key findings
- Daily returns exhibit volatility clustering and fat tails.  
  > Volatility does not remain constant over time. Absolute or squared returns are strongly autocorrelated. Density of a return process is leptokurtic (i.e. fat tails).
- Extreme returns show clustering across multiple assets.  
  > Extreme values in a return series often correspond to extreme values in other time series.
- Cross-correlations between asset returns vary over time.  
  > Correlations of concurrent returns vary over time.

## Applications
- Risk Management

## References cited
*(none extracted)*

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- The Econometrics of Financial Markets. John Y. Campbell, Andrew W. Lo, A. Craig MacKinlay (1997). <https://doi.org/10.1515/9781400830213>
- An Introduction to Statistical Modeling of Extreme Values. Stuart Coles (2001), *Springer Series in Statistics*. <https://doi.org/10.1007/978-1-4471-3675-0>
- Multivariate Models and Multivariate Dependence Concepts. Harry Joe (1997). <https://doi.org/10.1201/9780367803896>
- Extremes and Related Properties of Random Sequences and Processes. M. R. Leadbetter, Georg Lindgren, Holger Rootzén (1983), *Springer Series in Statistics*. <https://doi.org/10.1007/978-1-4612-5449-2>
- An Introduction to Copulas. Roger B. Nelsen (1999), *Lecture Notes in Statistics*. <https://doi.org/10.1007/978-1-4757-3076-0>

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/pfaff.md`](../wiki/speakers/pfaff.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__pfaff&talk=2010__pfaff).

