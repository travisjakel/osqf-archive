---
type: Talk
title: Markov Regime-Switching (and some State Space) Models in Energy Markets
description: "Application of Markov regime-switching models to analyze structural breaks in energy price relationships, with focus on natural gas and crude oil cointegration."
timestamp: "2026-12-28T00:00:00Z"
year: 2015
date: ~
speaker: Matt Brigida
speaker_slug: matt_brigida
talk_type: Talk
time_slot: "16:20 - 16:40"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/talk/MatthewBrigda.pdf"
file_local: "./_cache/files/2015/2015__matt_brigida.pdf"
slug: 2015__matt_brigida
status: archived
tags: [osqf, 2015, matt_brigida, energy_markets]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Markov Regime-Switching (and some State Space) Models in Energy Markets

_2015 · Matt Brigida (Clarion University of Pennsylvania)_

**Headline:** Application of Markov regime-switching models to analyze structural breaks in energy price relationships, with focus on natural gas and crude oil cointegration.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/talk/MatthewBrigda.pdf>
- Local: `./_cache/files/2015/2015__matt_brigida.pdf`
- Talk type: Talk
- Time slot: 16:20 - 16:40

## Topics
- energy markets
- regime-switching models
- cointegration
- state space models
- parameter uncertainty

## Methods
- Hamilton filter
- EM algorithm
- Kalman filter
- Brown-Durbin-Evans test
- Markov regime-switching with constant and time-varying transition probabilities

## Datasets used
- natural gas prices
- crude oil prices
- natural gas storage data
- heating degree days (HDD) data

## Code & tools
- R
- optim function
- `Shinyapp`
- GitHub (Matt-Brigida/R-Finance-2015-MSCP)

## Key findings
- Two-regime models improve ADF test results for natural gas-oil cointegration (p=0.01***)  
  > The alternative hypothesis... (0.01)***)
- Time-varying transition probabilities link NG storage and HDD deviations to regime shifts  
  > The variables governing... Enron's collapse.
- Kalman filter effectively estimates time-varying CAPM betas  
  > Kalman Filter is often... prediction error decomposition.

## Applications
- energy economics research
- risk management in power markets
- policy analysis of energy transitions

## References cited
- Gregory and Hansen (1996)
- Hamilton (1998)
- Filardo (1998)
- Deibold, Lee, and Weinbach (1994)
- Harvey (1989)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Residual-based tests for cointegration in models with regime shifts. Allan W. Gregory, Bruce E. Hansen (1996), *Journal of Econometrics*. <https://doi.org/10.1016/0304-4076(69)41685-7> (free copy: <https://www.sciencedirect.com/science/article/pii/0304407669416857/pdf>)
- Forecasting, Structural Time Series Models and the Kalman Filter. Andrew C. Harvey (1990). <https://doi.org/10.1017/cbo9781107049994>
- Techniques for Testing the Constancy of Regression Relationships Over Time. R. L. Brown, J. Durbin, J. M. Evans (1975), *Journal of the Royal Statistical Society Series B: Statistical Methodology*. <https://doi.org/10.1111/j.2517-6161.1975.tb01532.x>
- Regime switching with time-varying transition probabilities. Francis X Diebold, Joon-Haeng Lee, Gretchen C Weinbach (1994), *Nonstationary Time Series Analysis and Cointegration*. <https://doi.org/10.1093/oso/9780198773917.003.0010>
- A New Approach to the Economic Analysis of Nonstationary Time Series and the Business Cycle. James D. Hamilton (1989), *Econometrica*. <https://doi.org/10.2307/1912559>
- Bayesian Forecasting. P. J. Harrison, C. F. Stevens (1976), *Journal of the Royal Statistical Society Series B: Statistical Methodology*. <https://doi.org/10.1111/j.2517-6161.1976.tb01586.x>
- Dynamic linear models with Markov-switching. Chang-Jin Kim (1994), *Journal of Econometrics*. <https://doi.org/10.1016/0304-4076(94)90036-1>

## See also
- [`years/2015.md`](../wiki/years/2015.md)
- [`speakers/matt_brigida.md`](../wiki/speakers/matt_brigida.md)
- [`topics/energy_markets.md`](../wiki/topics/energy_markets.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=0% (0/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202015__matt_brigida&talk=2015__matt_brigida).

