---
type: Talk
title: Robust Statistics in Finance
description: This talk explains how robust statistical methods improve portfolio construction by reducing sensitivity to outliers compared to classical techniques like least squares regression.
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Martin
speaker_slug: martin
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/DougMartin.pdf"
file_local: "./_cache/files/2012/2012__martin.pdf"
slug: 2012__martin
status: archived
tags: [osqf, 2012, martin, robust_statistics, robust_regression]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Robust Statistics in Finance

_2012 · Martin (University of Washington)_

**Headline:** This talk explains how robust statistical methods improve portfolio construction by reducing sensitivity to outliers compared to classical techniques like least squares regression.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/workshop/DougMartin.pdf>
- Local: `./_cache/files/2012/2012__martin.pdf`
- Talk type: Tutorial

## Topics
- robust statistics
- portfolio construction
- outlier detection
- factor models
- risk management

## Methods
- robust regression
- LTS regression
- robust covariance estimation
- robust beta calculation
- robust ANOVA

## Datasets used
- Wagner Data (Hubert and Rousseeuw, 1997)

## Code & tools
- R package 'robust'
- R package 'robustbase'

## Key findings
- Classical beta estimates can be highly misleading due to outliers (e.g., 3.17 vs robust 1.13)  
  > CLASSICAL BETA = 3.17... predicts future betas poorly!
- Robust methods provide more stable relationships in size-return studies  
  > Positive relationship is rather constant... even at 1% trimming
- Robust regression reduces bias in factor models  
  > Reduced bias and variability of exposures estimates... more accurate robust t-statistics

## Applications
- portfolio construction
- risk analysis
- factor model estimation

## References cited
- Maronna, R. Martin, R.D., and Yohai, V. J. (2006). Robust Statistics: Theory and Methods, Wiley.
- Martin, R. D., Clark, A and Green, C. G. (2010). 'Robust Portfolio Construction'
- Bailer, H., Maravina, T. and Martin, R. D. (2012). 'Robust Betas for Asset Managers'

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Robust Betas In Asset Management. Heiko M. Bailer, Tatiana A. Maravina, R. Douglas Martin (2011), *Oxford Handbooks Online*. <https://doi.org/10.1093/oxfordhb/9780199553433.013.0011> (free copy: <http://dx.doi.org/10.2139/ssrn.4867150>)
- Robust Statistics. Ricardo A. Maronna, R. Douglas Martin, Víctor J. Yohai (2006), *Wiley Series in Probability and Statistics*. <https://doi.org/10.1002/0470010940>
- Robust Portfolio Construction. R. Douglas Martin, Andrew Clark, Christopher G. Green (2010), *Handbook of Portfolio Construction*. <https://doi.org/10.1007/978-0-387-77439-8_11>

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/martin.md`](../wiki/speakers/martin.md)
- [`topics/robust_statistics.md`](../wiki/topics/robust_statistics.md)
- [`methods/robust_regression.md`](../wiki/methods/robust_regression.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=0% (0/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__martin&talk=2012__martin).

