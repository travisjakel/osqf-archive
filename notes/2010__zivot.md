---
type: Talk
title: Simulation-based Estimation of Continuous Time Models
description: Estimating continuous time diffusion models using indirect inference and simulation-based methods in R
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Zivot
speaker_slug: zivot
talk_type: Talk
time_slot: "15:30 - 16:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/EricZivot.pdf"
file_local: "./_cache/files/2010/2010__zivot.pdf"
slug: 2010__zivot
status: archived
tags: [osqf, 2010, zivot]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Simulation-based Estimation of Continuous Time Models

_2010 · Zivot (University of Washington)_

**Headline:** Estimating continuous time diffusion models using indirect inference and simulation-based methods in R

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/EricZivot.pdf>
- Local: `./_cache/files/2010/2010__zivot.pdf`
- Talk type: Talk
- Time slot: 15:30 - 16:00

## Topics
- continuous time models
- estimation techniques
- financial econometrics
- simulation-based methods

## Methods
- Indirect Inference (II)
- Efficient Method of Moments (EMM)
- Maximum Likelihood Estimation (MLE)
- Quasi-Maximum Likelihood Estimation (QMLE)
- GMM

## Datasets used
*(none extracted)*

## Code & tools
- R
- sde package
- optim() function
- EULERloglik() function

## Key findings
- Indirect Inference corrects bias in QMLE for continuous time models  
  > Indirect Inference - Corrects bias in QMLE - focus of talk
- EMM shows smaller bias and MSE in MA models compared to QMLE  
  > Smaller bias and MSE in MA models (Ghysels, Khalaf and Vodounou, 2003)
- Simulation-based II estimators (IL, IM, IA) outperform QMLE in finite samples  
  > Rejection frequencies... EN1 EL1 EA1... 0.767 0.760 0.728

## Applications
- term structure estimation
- financial time series modeling

## References cited
- Duffee and Stanton (2008)
- Gallant and Tauchen (1996)
- Gourieroux and Monfort (1996)
- Lo (1988)
- Phillips and Yu (2009)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Evidence on Simulation Inference for Near Unit-Root Processes with Implications for Term Structure Estimation. G. R. Duffee, R. H. Stanton (2007), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbm014> (free copy: <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=1157735>)
- Which Moments to Match? A. Ronald Gallant, George Tauchen (1996), *Econometric Theory*. <https://doi.org/10.1017/s0266466600006976> (free copy: <https://doi.org/10.2139/ssrn.37760>)
- Simulation-based Econometric Methods. Christian Gouriéroux, Alain Monfort (1997). <https://doi.org/10.1093/0198774753.001.0001>
- Maximum Likelihood Estimation of Generalized Itô Processes with Discretely Sampled Data. Andrew W. Lo (1988), *Econometric Theory*. <https://doi.org/10.1017/s0266466600012044>
- Maximum Likelihood and Gaussian Estimation of Continuous Time Models in Finance. Peter C. B. Phillips, Jun Yu (2009), *Handbook of Financial Time Series*. <https://doi.org/10.1007/978-3-540-71297-8_22>
- Indirect inference. C. Gourieroux, A. Monfort, E. Renault (1993), *Journal of Applied Econometrics*. <https://doi.org/10.1002/jae.3950080507>
- Estimating nonlinear time-series models using simulated vector autoregressions. A. A. Smith (1993), *Journal of Applied Econometrics*. <https://doi.org/10.1002/jae.3950080506>

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/zivot.md`](../wiki/speakers/zivot.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__zivot&talk=2010__zivot).

