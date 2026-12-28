---
type: Talk
title: Vol Targeting is Trendy
description: "Volatility targeting's alpha in equities is largely explained by trend following due to the leverage effect"
timestamp: "2026-12-28T00:00:00Z"
year: 2024
date: ~
speaker: Cam Raughtigan
speaker_slug: cam_raughtigan
talk_type: Talk
time_slot: "14:30 - 14:50"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2024/CamRaughtigan.pdf"
file_local: "./_cache/files/2024/2024__cam_raughtigan.pdf"
slug: 2024__cam_raughtigan
status: archived
tags: [osqf, 2024, cam_raughtigan, regression_analysis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Vol Targeting is Trendy

_2024 · Cam Raughtigan (Parametric Portfolio Associates)_

**Headline:** Volatility targeting's alpha in equities is largely explained by trend following due to the leverage effect

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2024/CamRaughtigan.pdf>
- Local: `./_cache/files/2024/2024__cam_raughtigan.pdf`
- Talk type: Talk
- Time slot: 14:30 - 14:50

## Topics
- volatility targeting
- trend following
- leverage effect
- equity alpha

## Methods
- regression analysis
- replication of Moreira-Muir (2017)
- simple trend strategy (Hurst et al 2013)

## Datasets used
- Fama-French Mkt-Rf series (1927-2023)
- 50 liquid futures contracts (2001-2023)

## Code & tools
- simple trend position calculation: (sign(R1m) + sign(R3m) + sign(R12m))/3

## Key findings
- A simple trend factor explains 62% of the alpha in volatility-targeted portfolios  
  > We replicate that and show a simple trend factor explains 62% of the alpha
- Volatility targeting's alpha is equivalent to 30% trend allocation  
  > Volatility targeting acts like Buy and hold, and... A 30% allocation to trend
- Equity VT alpha disappears when controlling for trend  
  > Regression alpha falls by 62%... No longer significant

## Applications
- equity volatility management
- risk parity strategies

## References cited
- Moreira and Muir (2017)
- Hurst et al (2013)
- Bollerslev (1986)
- Engle (1982)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Generalized autoregressive conditional heteroskedasticity. Tim Bollerslev (1986), *Journal of Econometrics*. <https://doi.org/10.1016/0304-4076(86)90063-1> (free copy: <https://www.eeri.eu/documents/wp/EERI_RP_1986_01.pdf>)
- Autoregressive Conditional Heteroscedasticity with Estimates of the Variance of United Kingdom Inflation. Robert F. Engle (1982), *Econometrica*. <https://doi.org/10.2307/1912773>
- Volatility‐Managed Portfolios. Alan Moreira, Tyler Muir (2017), *The Journal of Finance*. <https://doi.org/10.1111/jofi.12513> (free copy: <https://onlinelibrary.wiley.com/doi/pdfdirect/10.1111/jofi.12513>)
- Risk Everywhere: Modeling and Managing Volatility. Tim Bollerslev, Benjamin Hood, John Huss et al. (2018), *The Review of Financial Studies*. <https://doi.org/10.1093/rfs/hhy041> (free copy: <https://academic.oup.com/rfs/article-pdf/31/7/2729/25102779/hhy041.pdf>)
- The Impact of Volatility Targeting. Campbell R. Harvey, Edward Hoyle, Russell Korgaonkar et al. (2018), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2018.45.1.014> (free copy: <https://doi.org/10.2139/ssrn.3175538>)

## See also
- [`years/2024.md`](../wiki/years/2024.md)
- [`speakers/cam_raughtigan.md`](../wiki/speakers/cam_raughtigan.md)
- [`methods/regression_analysis.md`](../wiki/methods/regression_analysis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202024__cam_raughtigan&talk=2024__cam_raughtigan).

