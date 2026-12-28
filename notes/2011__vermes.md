---
type: Talk
title: Stochastic Volatility Models Massively Parallel in R
description: The talk presents a method for efficiently calibrating stochastic volatility models using GPU-accelerated Monte Carlo simulations in R.
timestamp: "2026-12-28T00:00:00Z"
year: 2011
date: ~
speaker: Vermes
speaker_slug: vermes
talk_type: Talk
time_slot: "15:50 - 16:10"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/Vermes%2BZhao.pdf"
file_local: "./_cache/files/2011/2011__vermes.pdf"
slug: 2011__vermes
status: archived
tags: [osqf, 2011, vermes, stochastic_volatility_models]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Stochastic Volatility Models Massively Parallel in R

_2011 · Vermes (WPI Financial Mathematics Laboratory)_

**Headline:** The talk presents a method for efficiently calibrating stochastic volatility models using GPU-accelerated Monte Carlo simulations in R.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/Vermes%2BZhao.pdf>
- Local: `./_cache/files/2011/2011__vermes.pdf`
- Talk type: Talk
- Time slot: 15:50 - 16:10

## Topics
- stochastic volatility models
- parallel computing
- Monte Carlo simulations
- financial risk modeling

## Methods
- two-factor stochastic volatility model
- Monte Carlo simulations
- Nelder-Mead optimization
- CUDA-C GPU acceleration

## Datasets used
- implied volatility smile (MSFT, CSCO, INTC examples)

## Code & tools
- R
- `CUDA-C`
- Nelder-Mead optimizer

## Key findings
- GPU acceleration reduced calibration time from 75 hours to 17 minutes (260x speedup)  
  > On CPU + GPU: 17 minutes 260x acceleration !
- Implied volatility smiles can be used directly without historical data  
  > No historical data needed Forward looking views
- Parallel MC enables arbitrary SDE-based SV models  
  > Parallelized MC approach is feasible for arbitrary SDE based SV models
- IRD reveals risk perceptions not visible in stock prices  
  > Perception of increased risk for CSCO is complementary information

## Applications
- financial risk management
- option pricing
- trading decision support

## References cited
- Heston model
- SABR model
- Fouque-Papanicoulau-Sircar model

## See also
- [`years/2011.md`](../wiki/years/2011.md)
- [`speakers/vermes.md`](../wiki/speakers/vermes.md)
- [`topics/stochastic_volatility_models.md`](../wiki/topics/stochastic_volatility_models.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202011__vermes&talk=2011__vermes).

