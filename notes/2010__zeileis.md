---
type: Talk
title: "Testing, Monitoring and Dating Structural Change in FX Regimes"
description: "The talk presents methods for testing, monitoring, and dating structural changes in foreign exchange (FX) regimes using statistical tools like the strucchange and fxregime R packages, with applications to Chinese and Indian exchange rate analysis."
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Zeileis
speaker_slug: zeileis
talk_type: Keynote
time_slot: "12:30 - 13:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/AchimZeileis.pdf"
file_local: "./_cache/files/2010/2010__zeileis.pdf"
slug: 2010__zeileis
status: archived
tags: [osqf, 2010, zeileis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Testing, Monitoring and Dating Structural Change in FX Regimes

_2010 · Zeileis (University of Vienna, Department of Statistics)_

**Headline:** The talk presents methods for testing, monitoring, and dating structural changes in foreign exchange (FX) regimes using statistical tools like the strucchange and fxregime R packages, with applications to Chinese and Indian exchange rate analysis.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/AchimZeileis.pdf>
- Local: `./_cache/files/2010/2010__zeileis.pdf`
- Talk type: Keynote
- Time slot: 12:30 - 13:30

## Topics
- structural change detection
- exchange rate regimes
- statistical testing
- regression stability
- economic policy analysis

## Methods
- Nyblom-Hansen test
- Andrews’ supLM test
- empirical fluctuation processes
- rolling regressions
- M-estimators

## Datasets used
- foreign exchange (FX) rates for various currencies (three months up to 2005-10-31)

## Code & tools
- `strucchange`
- `fxregime`
- R

## Key findings
- The Chinese yuan (CNY) was found to still be pegged to the USD in early 2005 despite official announcements of a basket-based regime.  
  > Fitting the model for the first three months (up to 2005-10-31, n = 68) shows that a plain USD peg is still in operation.
- Structural change tests (e.g., Nyblom-Hansen) detected no significant instability in the initial USD peg model (p = 0.697).  
  > which is 1.097 for the Chinese FX regression (p = 0.697).
- Monitoring frameworks using fluctuation processes were applied to track CNY regime changes post-2005.  
  > In 2005: Ajay Shah, Ila Patnaik, and Achim Zeileis establish a webpage and start monitoring the CNY regime.

## Applications
- Indian exchange rate regimes analysis

## References cited
- Frankel-Wei regression

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- A Unified Approach to Structural Change Tests Based on ML Scores, F Statistics, and OLS Residuals. Achim Zeileis (2005), *Econometric Reviews*. <https://doi.org/10.1080/07474930500406053> (free copy: <https://epub.wu.ac.at/714/1/document.pdf>)
- Testing and dating of structural changes in practice. Achim Zeileis, Christian Kleiber, Walter Krämer et al. (2003), *Computational Statistics & Data Analysis*. <https://doi.org/10.1016/s0167-9473(03)00030-6> (free copy: <http://statmath.wu.ac.at/~zeileis/papers/Zeileis+Kleiber+Kraemer-2003.pdf>)
- strucchange: An R Package for Testing for Structural Change in Linear Regression Models. Achim Zeileis, Friedrich Leisch, Kurt Hornik et al. (2002), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v007.i02>
- Monitoring structural change in dynamic econometric models. Achim Zeileis, Friedrich Leisch, Christian Kleiber et al. (2005), *Journal of Applied Econometrics*. <https://doi.org/10.1002/jae.776> (free copy: <https://research.wu.ac.at/ws/files/44723648/document.pdf>)
- Testing, monitoring, and dating structural changes in exchange rate regimes. Achim Zeileis, Ajay Shah, Ila Patnaik (2010), *Computational Statistics & Data Analysis*. <https://doi.org/10.1016/j.csda.2009.12.005>

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/zeileis.md`](../wiki/speakers/zeileis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__zeileis&talk=2010__zeileis).

