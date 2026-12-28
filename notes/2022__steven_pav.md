---
type: Talk
title: Performance Estimation with the Sharpe Ratio
description: "The talk explores the Sharpe Ratio's role in performance estimation, statistical inference, and portfolio optimization, linking it to classical statistics and providing tools for analysis."
timestamp: "2026-12-28T00:00:00Z"
year: 2022
date: ~
speaker: Steven Pav
speaker_slug: steven_pav
talk_type: Talk
time_slot: "13:45 - 14:05"
file_format: html
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2022/StevenPav.html"
file_local: "./_cache/files/2022/2022__steven_pav.html"
slug: 2022__steven_pav
status: archived
tags: [osqf, 2022, steven_pav, sharpe_ratio, t_statistic]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Performance Estimation with the Sharpe Ratio

_2022 · Steven Pav (Opendoor)_

**Headline:** The talk explores the Sharpe Ratio's role in performance estimation, statistical inference, and portfolio optimization, linking it to classical statistics and providing tools for analysis.

## Source
- File format: `html`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2022/StevenPav.html>
- Local: `./_cache/files/2022/2022__steven_pav.html`
- Talk type: Talk
- Time slot: 13:45 - 14:05

## Topics
- Sharpe Ratio
- Signal-Noise Ratio
- statistical inference
- portfolio optimization
- hedging
- quantitative investing

## Methods
- t-statistic
- Hotelling's T² statistic
- Markowitz portfolio optimization
- Sharpe Ratio Information Criterion (SRIC)
- conditional portfolios via flattening

## Datasets used
- Fama-French 4 factors (monthly mff4)
- Fama-French 4 factors (daily dff4)

## Code & tools
- SharpeR (R package)
- MarkowitzR (R package)
- `as.sr`
- `sr_test`
- `mp_vcov`
- The Sharpe Ratio: Statistics and Applications (book)

## Key findings
- Sharpe ratio connects to classical statistics via t-distribution and Hotelling's T²  
  > If returns were normal, the Sharpe ratio would follow a (non-central) t distribution...
- SRIC adjusts for estimation error in achieved Sharpe ratio  
  > SRIC = \hat{\zeta}_* - \frac{k-1}{n\hat{\zeta}_*} (Paulsen and Söhl (2020))
- Hedging reduces portfolio SNR while maintaining uncorrelatedness  
  > Hedge out Momentum (UMD)... SR/sqrt(yr) decreased from 1.07 to 0.95

## Applications
- portfolio optimization
- hedging
- performance estimation

## References cited
- Bao (2009)
- Brandt and Santa-Clara (2006)
- Britten-Jones (1999)
- Hall and Wang (2004)
- Johnson and Welch (1940)
- Kan and Zhou (2012)
- Mertens (2002)
- Michaud (1989)
- Paulsen and Söhl (2020)
- Pav (2013, 2020, 2021)
- Roy (1952)
- Sharpe (1965)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Estimation Risk-Adjusted Sharpe Ratio and Fund Performance Ranking under a General Return Distribution. Y. Bao (2008), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbn022> (free copy: <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=1365736>)
- Dynamic Portfolio Selection by Augmenting the Asset Space. Michael W. Brandt, Pedro Santa‐clara (2006), *The Journal of Finance*. <https://doi.org/10.1111/j.1540-6261.2006.01055.x> (free copy: <https://onlinelibrary.wiley.com/doi/pdfdirect/10.1111/j.1540-6261.2006.01055.x>)
- The Sampling Error in Estimates of Mean‐Variance Efficient Portfolio Weights. Mark Britten‐Jones (1999), *The Journal of Finance*. <https://doi.org/10.1111/0022-1082.00120>
- Exact convergence rate and leading term in central limit theorem for student’s t statistic. Peter Hall, Qiying Wang (2004), *The Annals of Probability*. <https://doi.org/10.1214/009117904000000252> (free copy: <https://projecteuclid.org/journals/annals-of-probability/volume-32/issue-2/Exact-convergence-rate-and-leading-term-in-central-limit-theorem/10.1214/009117904000000252.pdf>)
- APPLICATIONS OF THE NON-CENTRAL t -DISTRIBUTION. N. L. Johnson, B. L. Welch (1940), *Biometrika*. <https://doi.org/10.1093/biomet/31.3-4.362>
- Tests of Mean-Variance Spanning. Raymond Kan, Guofu Zhou (2000). <https://doi.org/10.2139/ssrn.231522>
- The Markowitz Optimization Enigma: Is ‘Optimized’ Optimal? Richard O. Michaud (1989), *Financial Analysts Journal*. <https://doi.org/10.2469/faj.v45.n1.31> (free copy: <https://doi.org/10.2139/ssrn.2387669>)
- Noise fit, estimation error and a Sharpe information criterion. Dirk Paulsen, Jakob Söhl (2020), *Quantitative Finance*. <https://doi.org/10.1080/14697688.2020.1718746> (free copy: <https://arxiv.org/pdf/1602.06186>)
- Safety First and the Holding of Assets. A. D. Roy (1952), *Econometrica*. <https://doi.org/10.2307/1907413>
- Mutual Fund Performance. William F. Sharpe (1966), *The Journal of Business*. <https://doi.org/10.1086/294846>
- Asymptotic distribution of the Markowitz portfolio. Steven E. Pav (2013), *arXiv*. <https://arxiv.org/abs/1312.0557> (free copy: <https://arxiv.org/abs/1312.0557>)
- Inference on Achieved Signal Noise Ratio. Steven E. Pav (2020), *arXiv*. <https://arxiv.org/abs/2005.06171> (free copy: <https://arxiv.org/abs/2005.06171>)
- A Short Sharpe Course. Steven Pav (2017), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.3036276>

## See also
- [`years/2022.md`](../wiki/years/2022.md)
- [`speakers/steven_pav.md`](../wiki/speakers/steven_pav.md)
- [`topics/sharpe_ratio.md`](../wiki/topics/sharpe_ratio.md)
- [`methods/t_statistic.md`](../wiki/methods/t_statistic.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202022__steven_pav&talk=2022__steven_pav).

