---
type: Talk
title: Risk Parity Under Parameter Uncertainty
description: "Analysis of risk-based portfolio strategies' out-of-sample performance under parameter uncertainty using bootstrap methods."
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Lukas Elmiger
speaker_slug: lukas_elmiger
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/LukasElmiger.pdf"
file_local: "./_cache/files/2017/2017__lukas_elmiger.pdf"
slug: 2017__lukas_elmiger
status: archived
tags: [osqf, 2017, lukas_elmiger, risk_parity]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Risk Parity Under Parameter Uncertainty

_2017 · Lukas Elmiger_

**Headline:** Analysis of risk-based portfolio strategies' out-of-sample performance under parameter uncertainty using bootstrap methods.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/LukasElmiger.pdf>
- Local: `./_cache/files/2017/2017__lukas_elmiger.pdf`
- Talk type: Lightning

## Topics
- risk parity
- parameter uncertainty
- portfolio optimization
- bootstrap methods
- Sharpe ratio analysis

## Methods
- block-bootstrap with monthlong blocks
- portfolio recalibration on overlapping bootstrap samples

## Datasets used
- S&P 500 Stocks (daily CRSP data 1990-2016)
- Global Futures (tickdata.com intra-day data 1999-2016)

## Code & tools
- `PortfolioAnalytics`
- `FRAPO`

## Key findings
- Maximum Diversified portfolios achieved highest Sharpe ratios in single US stocks and global futures.  
  > Maximum Diversified portfolio reaches highest sharpe ratio in single US stocks / second highest sharpe ratio in global futures over study period.
- Bootstrap reveals elevated sensitivity to parameter estimation for all strategies.  
  > High dispersion of out-of-sample performance... indicates elevated sensitivity to parameter estimation.
- Complex strategies like Maximum Diversified have higher parameter sensitivity.  
  > It pays out to use a more complex portfolio strategy... higher sensitivity to parameter estimation.

## Applications
- portfolio optimization
- risk management

## References cited
- Arida et al. (2015) - Covariance Misspecification in Risk-Based Portfolios
- Choueifaty & Coignard (2008) - Maximum Diversification
- Harvey & Liu (2015) - Lucky Factors
- Maillard et al. (2010) - Equal Risk Contribution Portfolios

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Toward Maximum Diversification. Yves Choueifaty, Yves Coignard (2008), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2008.35.1.40> (free copy: <https://doi.org/10.2139/ssrn.4063676>)
- Lucky factors. Campbell R. Harvey, Yan Liu (2021), *Journal of Financial Economics*. <https://doi.org/10.1016/j.jfineco.2021.04.014>
- The Properties of Equally Weighted Risk Contribution Portfolios. Sébastien Maillard, Thierry Roncalli, Jérôme Teïletche (2010), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2010.36.4.060>
- Risk Parity Portfolio vs. Other Asset Allocation Heuristic Portfolios. Denis Chaves, Jason Hsu, Feifei Li et al. (2011), *The Journal of Investing*. <https://doi.org/10.3905/joi.2011.20.1.108> (free copy: <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=1917064>)
- The efficient market inefficiency of capitalization–weighted stock portfolios. Robert A. Haugen, Nardin L. Baker (1991), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.1991.409335>
- How Many Factors? Campbell R. Harvey, Yan Liu (2014), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.2528780>

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/lukas_elmiger.md`](../wiki/speakers/lukas_elmiger.md)
- [`topics/risk_parity.md`](../wiki/topics/risk_parity.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__lukas_elmiger&talk=2017__lukas_elmiger).

