---
type: Talk
title: "Package pbo: Probability of Backtest Overfitting"
description: Introduces R package pbo to compute probability of backtest overfitting and assess out-of-sample performance degradation
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Matthew Barry
speaker_slug: matthew_barry
talk_type: Talk
time_slot: "14:10 - 14:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/MatthewBarry.pdf"
file_local: "./_cache/files/2014/2014__matthew_barry.pdf"
slug: 2014__matthew_barry
status: archived
tags: [osqf, 2014, matthew_barry, backtest_overfitting]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Package pbo: Probability of Backtest Overfitting

_2014 · Matthew Barry (Slipstream Advisors LLC)_

**Headline:** Introduces R package pbo to compute probability of backtest overfitting and assess out-of-sample performance degradation

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/MatthewBarry.pdf>
- Local: `./_cache/files/2014/2014__matthew_barry.pdf`
- Talk type: Talk
- Time slot: 14:10 - 14:30

## Topics
- backtest overfitting
- overfitting prevention
- stochastic dominance
- R package development

## Methods
- probability of backtest overfitting (PBO) calculation
- performance degradation analysis
- stochastic dominance testing
- cross-sectional shrinkage (CSCV) algorithm

## Datasets used
*(none extracted)*

## Code & tools
- R
- `foreach`
- `doParallel`
- `lattice`
- `PerformanceAnalytics`
- `xts`
- `zoo`
- `devtools`
- `mapply`
- `combn`
- `rank`

## Key findings
- PBO is defined as Prob[Rn* < Me[R]] where Rn* is optimal in-sample strategy performance  
  > PBO ≡ Prob [Rn* < Me[R] ]
- CSCV algorithm uses cross-sectional shrinkage to estimate overfitting  
  > CSCV ALGORITHM
- Parallel computation reduces runtime by 6.85x compared to sequential  
  > elapsed relative 1 2091.530 6.85 2 305.342 1.00

## Applications
*(none extracted)*

## References cited
- BAILEY ET AL., "PSEUDO-MATHEMATICS AND FINANCIAL CHARLATANISM: THE EFFECTS OF BACKTEST OVERFITTING ON OUT-OF-SAMPLE PERFORMANCE"
- BAILEY AND LÓPEZ DE PRADO, "HOW TO SPOT BACKTEST OVERFITTING"
- BAILEY ET AL., "THE PROBABILITY OF BACKTEST OVERFITTING"

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Pseudo-Mathematics and Financial Charlatanism: The Effects of Backtest Overfitting on Out-of-Sample Performance. David H. Bailey, Jonathan M. Borwein, Marcos López de Prado et al. (2014), *Notices of the American Mathematical Society*. <https://doi.org/10.1090/noti1105>
- Computing the Probability of Over-Fitting in the Back-Testing and Optimization of Investment Strategies. Marcos Lopez de Prado (2013), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.2308659>
- The Probability of Backtest Overfitting. David H. Bailey, Jonathan Borwein, Marcos López de Prado et al. (2013). <https://doi.org/10.2139/ssrn.2326253>

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/matthew_barry.md`](../wiki/speakers/matthew_barry.md)
- [`topics/backtest_overfitting.md`](../wiki/topics/backtest_overfitting.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__matthew_barry&talk=2014__matthew_barry).

