---
type: Talk
title: Tutorial on Robust Statistics in Quantitative Finance
description: "Tutorial on robust statistical methods for quantitative finance, focusing on M-estimators, MM-estimators, and applications in regression, multivariate analysis, and portfolio management."
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: R. Douglas Martin
speaker_slug: r_douglas_martin
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/DouglasMartin.pdf"
file_local: "./_cache/files/2018/2018__r_douglas_martin.pdf"
slug: 2018__r_douglas_martin
status: archived
tags: [osqf, 2018, r_douglas_martin, robust_statistics, m_estimators]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Tutorial on Robust Statistics in Quantitative Finance

_2018 · R. Douglas Martin (University of Washington)_

**Headline:** Tutorial on robust statistical methods for quantitative finance, focusing on M-estimators, MM-estimators, and applications in regression, multivariate analysis, and portfolio management.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/DouglasMartin.pdf>
- Local: `./_cache/files/2018/2018__r_douglas_martin.pdf`
- Talk type: Tutorial

## Topics
- robust statistics
- regression analysis
- multivariate analysis
- portfolio management
- outlier detection
- financial econometrics

## Methods
- M-estimators
- MM-estimators
- DCML estimators
- Tukey-Huber model
- robust covariance matrix estimation
- iterative weighted least squares

## Datasets used
*(none extracted)*

## Code & tools
- `RobStatTM`
- R
- `devtools`
- `lmrobdetMM`
- `lmrobdetDCML`
- `MultiRobu`
- `fit.models`

## Key findings
- Robust regression (e.g., MM-estimators) outperforms classical LS in fitting bulk data and handling outliers, as shown in the INVENSYS EPS example.  
  > The ROBUST line fits bulk of data well by down-weighting the 2-D outliers, and provides a good predictor of EPS
- The RobStatTM R package implements advanced robust estimators like lmrobdetMM and lmrobdetDCML with 99% normal efficiency.  
  > RobStatTM uses a very reliable iterated weighted least squares (iterated weighted average) algorithm
- Trimmed means fail for skewed distributions, while redescending psi functions in M-estimators handle outliers effectively in asset pricing.  
  > robust location estimators with redescending psi have little problem with that
- DCML estimators achieve asymptotic full efficiency while constraining distance from initial robust estimates.  
  > DCML estimator was shown by Maronna & Yohai (2014) to be asymptotically fully efficient
- Robust methods reversed conclusions in Fama-French 1992, showing positive size-return relationship and significant beta.  
  > Reversed several conclusions of Fama-French 1992 (FF92), including equity returns positively related to firm size

## Applications
- asset pricing research
- portfolio outlier detection
- risk management
- empirical finance
- factor models

## References cited
- Robust Statistics: Theory and Methods (2018) by Maronna et al.
- Green and Martin (2017) 'Fama-French Redux with Robust Regression'

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Fama-French 1992 Redux with Robust Statistics. Christopher G Green, R. Douglas Martin (2017). <https://doi.org/10.2139/ssrn.2963855>
- Robust Betas In Asset Management. Heiko M. Bailer, Tatiana A. Maravina, R. Douglas Martin (2011), *Oxford Handbooks Online*. <https://doi.org/10.1093/oxfordhb/9780199553433.013.0011> (free copy: <http://dx.doi.org/10.2139/ssrn.4867150>)
- RobStatTM: Robust Statistics: Theory and Methods. Victor Yohai, Ricardo Maronna, Doug Martin et al. (2019), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.robstattm> (free copy: <https://cran.r-project.org/web/packages/RobStatTM/RobStatTM.pdf>)
- Robust Portfolio Construction. R. Douglas Martin, Andrew Clark, Christopher G. Green (2010), *Handbook of Portfolio Construction*. <https://doi.org/10.1007/978-0-387-77439-8_11>
- Robust Statistics. Ricardo A. Maronna, R. Douglas Martin, Victor J. Yohai et al. (2018), *Wiley Series in Probability and Statistics*. <https://doi.org/10.1002/9781119214656>

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/r_douglas_martin.md`](../wiki/speakers/r_douglas_martin.md)
- [`topics/robust_statistics.md`](../wiki/topics/robust_statistics.md)
- [`methods/m_estimators.md`](../wiki/methods/m_estimators.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=80% (4/5), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__r_douglas_martin&talk=2018__r_douglas_martin).

