---
type: Talk
title: Multivariate Processes in R
description: "Analysis of multivariate time-series data using R, focusing on models like VAR, VARMA, and factor models for dimension reduction and volatility modeling"
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Ruey Tsay
speaker_slug: ruey_tsay
talk_type: Keynote
time_slot: "14:55 - 15:45"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/RueyTsay.pdf"
file_local: "./_cache/files/2013/2013__ruey_tsay.pdf"
slug: 2013__ruey_tsay
status: archived
tags: [osqf, 2013, ruey_tsay, var]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Multivariate Processes in R

_2013 · Ruey Tsay (Booth School of Business, University of Chicago)_

**Headline:** Analysis of multivariate time-series data using R, focusing on models like VAR, VARMA, and factor models for dimension reduction and volatility modeling

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/RueyTsay.pdf>
- Local: `./_cache/files/2013/2013__ruey_tsay.pdf`
- Talk type: Keynote
- Time slot: 14:55 - 15:45

## Topics
- multivariate time series analysis
- factor models for dimension reduction
- volatility modeling
- principal volatility component analysis

## Methods
- VAR
- VMA
- VARMA
- Seasonal VARMA
- VARMAX
- Factor models
- Multivariate volatility models
- Canonical correlation analysis
- likelihood ratio test
- PCA
- LASSO
- K means
- model-based classification

## Datasets used
*(none extracted)*

## Code & tools
- R
- MTS package
- `AIC`
- `HQ`
- `BIC`
- Tiao-Box chi-square
- `ECCM`
- Kronecker index

## Key findings
- VAR approach requires 35 parameters while VARMA approach uses 29 parameters  
  > VAR approach: AIC selects a VAR(7) model, with 35 parameters
VARMA approach: a VARMA(2,2) model, with 29 parameters
- Both VAR and VARMA models fit data reasonably well  
  > Both models fit the data reasonably well. The two models are similar.

## Applications
- risk management

## References cited
*(none extracted)*

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/ruey_tsay.md`](../wiki/speakers/ruey_tsay.md)
- [`methods/var.md`](../wiki/methods/var.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (2/2), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__ruey_tsay&talk=2013__ruey_tsay).

