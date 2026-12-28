---
type: Talk
title: Measuring Risk with Continuous Time Generalized Autoregressive Conditional Heteroscedasticity Models
description: The talk presents COGARCH models for continuous-time risk measurement and portfolio optimization using high-frequency data.
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Francesco Bianchi
speaker_slug: francesco_bianchi
talk_type: Lightning
time_slot: "13:30 - 14:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/FrancescoBianchi.pdf"
file_local: "./_cache/files/2017/2017__francesco_bianchi.pdf"
slug: 2017__francesco_bianchi
status: archived
tags: [osqf, 2017, francesco_bianchi, risk_modeling]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Measuring Risk with Continuous Time Generalized Autoregressive Conditional Heteroscedasticity Models

_2017 · Francesco Bianchi (Università Cattolica del Sacro Cuore, Milan; MDOTM, Milan)_

**Headline:** The talk presents COGARCH models for continuous-time risk measurement and portfolio optimization using high-frequency data.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/FrancescoBianchi.pdf>
- Local: `./_cache/files/2017/2017__francesco_bianchi.pdf`
- Talk type: Lightning
- Time slot: 13:30 - 14:00

## Topics
- risk modeling
- continuous-time GARCH models
- portfolio optimization
- high-frequency data analysis
- empirical finance

## Methods
- COGARCH(p, q) models
- ICA-COGARCH
- CARMA processes
- portfolio optimization with risk measures (VaR, ES)

## Datasets used
- FTSE 100 Index members (APR 2010 - DEC 2015)
- European hedge funds tracking FTSE 100 (UKX) (APR 2010 - DEC 2015)

## Code & tools
- COGARCH.rm R package
- `Yuima`
- `fastICA`
- `quantmod`
- `cluster`
- `rugarch`

## Key findings
- COGARCH models handle high-frequency/irregular data without missing value approximations  
  > High frequency and irregularly spaced data management · No missing values approximation
- ICA-COGARCH enables portfolio selection with factor-based asset modeling  
  > X t = A S t where A is a N × p matrix and S t = (S 1,t, . . . , S p,t ) T is a p-vector process
- Portfolio optimization uses VaR/ES risk measures with COGARCH-based weights  
  > max C1,…,C N E[G T] - λ ρ( - G t ) · ρ is an homogeneous risk measure (VaR, ES)

## Applications
- portfolio optimization
- risk management

## References cited
- Bianchi, Francesco and Mercuri, Lorenzo and Rroji, Edit. Measuring Risk with COGARCH(p,q) Models. SSRN. (2016).
- Brockwell, Peter and Chadraa, Erdenebaatar and Alexander Lindner. Continuous-time garch processes. Annals of Applied Probability. 2006.

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Measuring Risk with COGARCH(p,q) Models. Francesco Bianchi, Lorenzo Mercuri, Edit Rroji (2016). <https://doi.org/10.2139/ssrn.2852858>
- Continuous-time GARCH processes. Peter Brockwell, Erdenebaatar Chadraa, Alexander Lindner (2006), *The Annals of Applied Probability*. <https://doi.org/10.1214/105051606000000150> (free copy: <https://projecteuclid.org/journals/annals-of-applied-probability/volume-16/issue-2/Continuous-time-GARCH-processes/10.1214/105051606000000150.pdf>)
- A continuous-time GARCH process driven by a Lévy process: stationarity and second-order behaviour. Claudia Klüppelberg, Alexander Lindner, Ross Maller (2004), *Journal of Applied Probability*. <https://doi.org/10.1239/jap/1091543413> (free copy: <https://doi.org/10.5282/ubm/epub.1794>)

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/francesco_bianchi.md`](../wiki/speakers/francesco_bianchi.md)
- [`topics/risk_modeling.md`](../wiki/topics/risk_modeling.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__francesco_bianchi&talk=2017__francesco_bianchi).

