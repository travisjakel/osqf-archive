---
type: Talk
title: Implied expected returns and the choice of a mean-variance efficient portfolio proxy
description: "Proposes reverse-engineering mean-variance efficient portfolios to estimate expected returns, finding statistically significant Sharpe ratio improvements over market portfolio-based implied returns."
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: David Ardia
speaker_slug: david_ardia
talk_type: Talk
time_slot: "10:35 - 10:55"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/DavidArdia.pdf"
file_local: "./_cache/files/2013/2013__david_ardia.pdf"
slug: 2013__david_ardia
status: archived
tags: [osqf, 2013, david_ardia, mean_variance_optimization]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Implied expected returns and the choice of a mean-variance efficient portfolio proxy

_2013 · David Ardia (Université Laval, Québec (Québec), Canada; CIRPEE; LABIFUL)_

**Headline:** Proposes reverse-engineering mean-variance efficient portfolios to estimate expected returns, finding statistically significant Sharpe ratio improvements over market portfolio-based implied returns.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/DavidArdia.pdf>
- Local: `./_cache/files/2013/2013__david_ardia.pdf`
- Talk type: Talk
- Time slot: 10:35 - 10:55

## Topics
- mean-variance optimization
- implied expected returns
- portfolio proxies
- empirical portfolio performance
- risk-based allocation
- Sharpe ratio analysis

## Methods
- Black-Litterman reverse-engineering
- linear regression for implied returns
- mean-variance optimization
- Sharpe ratio analysis

## Datasets used
- S&P 100 daily adjusted prices (1999-2011)
- monthly market capitalization
- 3-month Treasury bills

## Code & tools
- R (package under development)

## Key findings
- Reverse-engineering approach improves out-of-sample Sharpe ratios vs. market portfolio-based implied returns  
  > We find a statistically significant improvement in the out-of-sample Sharpe ratio...
- Equal-risk-contribution and risk-efficient portfolios show higher Sharpe ratios than market cap-weighted portfolios  
  > Minimum volatility portfolio (wmin) achieves 0.580 annualized Sharpe...
- 130-30 portfolios with risk-efficient proxies outperform others in Sharpe ratios  
  > ir-wref (130-30) achieves 0.288 Sharpe vs. 0.165 for market portfolio...

## Applications
- portfolio optimization
- risk management

## References cited
- Best and Grauer (1985)
- Black and Litterman (1992)
- DeMiguel et al. (2009)
- Choueifaty and Coignard (2008)
- Amenc et al. (2011)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Global Portfolio Optimization. Fischer Black, Robert Litterman (1992), *Financial Analysts Journal*. <https://doi.org/10.2469/faj.v48.n5.28>
- Implied Expected Returns and the Choice of a Mean-Variance Efficient Portfolio Proxy. David Ardia, Kris Boudt (2013). <https://doi.org/10.2139/ssrn.2215042>
- Portfolio Optimization with Mental Accounts. Sanjiv Das, Harry Markowitz, Jonathan Scheid et al. (2010), *Journal of Financial and Quantitative Analysis*. <https://doi.org/10.1017/s0022109010000141> (free copy: <https://www.cambridge.org/core/services/aop-cambridge-core/content/view/4B23CFB326982C52014A1BA447FA9244/S0022109010000141a.pdf/div-class-title-portfolio-optimization-with-mental-accounts-div.pdf>)

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/david_ardia.md`](../wiki/speakers/david_ardia.md)
- [`topics/mean_variance_optimization.md`](../wiki/topics/mean_variance_optimization.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__david_ardia&talk=2013__david_ardia).

