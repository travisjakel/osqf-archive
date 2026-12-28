---
type: Talk
title: The Peer Performance of Hedge Funds
description: Analyzing hedge fund peer performance using Sharpe ratios and statistical methods to estimate equal/outperformance ratios.
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Boudt
speaker_slug: boudt
talk_type: Talk
time_slot: "15:55 - 16:15"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Ardia%2BBoudt.pdf"
file_local: "./_cache/files/2012/2012__boudt.pdf"
slug: 2012__boudt
status: archived
tags: [osqf, 2012, boudt, hedge_fund_performance_analysis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# The Peer Performance of Hedge Funds

_2012 · Boudt (KU Leuven/Lessius,VU Univ Amsterdam)_

**Headline:** Analyzing hedge fund peer performance using Sharpe ratios and statistical methods to estimate equal/outperformance ratios.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Ardia%2BBoudt.pdf>
- Local: `./_cache/files/2012/2012__boudt.pdf`
- Talk type: Talk
- Time slot: 15:55 - 16:15

## Topics
- hedge fund performance analysis
- Sharpe ratio comparison
- peer performance evaluation
- statistical methods in finance

## Methods
- studentized test statistic of Ledoit and Wolf
- Storey's procedure for estimating π̂0
- Monte Carlo simulations

## Datasets used
- Hedge Fund Research database (August 2005-August 2011)

## Code & tools
- `PerformanceAnalytics`
- `CompStrat`
- `SNOW`

## Key findings
- Statistically significant differences in performance can occur by chance (5% rejection rate at 5% significance level).  
  > E.g. if H0 : αi = αj for all n, and we test at a 5% significance level, we will still reject H0 for 5%n funds.
- Estimate πi0 (equal performance ratio) using p-values and Storey's procedure.  
  > Use p-values to estimate πi0 following the procedure of Storey (JRS 2002)
- Outperformance/underperformance ratios (πi+, πi−) are derived by adjusting for false positives in pairwise comparisons.  
  > Attribution of 1 − π̂i0 to πi+ and πi−

## Applications
- descriptive analysis of fund performance
- screening tool for hedge fund strategies

## References cited
- Barras, Scaillet, Wermers (JF 2010)
- Ledoit and Wolf (JEMF 2008)
- Storey (JRS 2002)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Robust performance hypothesis testing with the Sharpe ratio. Oliver Ledoit, Michael Wolf (2008), *Journal of Empirical Finance*. <https://doi.org/10.1016/j.jempfin.2008.03.002> (free copy: <https://doi.org/10.2139/ssrn.985038>)
- The Peer Performance Ratios of Hedge Funds. David Ardia, Kris Boudt (2012). <https://doi.org/10.2139/ssrn.2000901> (free copy: <https://research.vu.nl/files/108249068/The_peer_performance_ratios_of_hedge_funds.pdf>)
- A Direct Approach to False Discovery Rates. John D. Storey (2002), *Journal of the Royal Statistical Society Series B: Statistical Methodology*. <https://doi.org/10.1111/1467-9868.00346>

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/boudt.md`](../wiki/speakers/boudt.md)
- [`topics/hedge_fund_performance_analysis.md`](../wiki/topics/hedge_fund_performance_analysis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__boudt&talk=2012__boudt).

