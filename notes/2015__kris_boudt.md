---
type: Talk
title: High-frequency Price Data Analysis in R
description: "Tutorial on analyzing high-frequency price data in R, focusing on cleaning, aggregation, and volatility estimation using the highfrequency package."
timestamp: "2026-12-28T00:00:00Z"
year: 2015
date: ~
speaker: Kris Boudt
speaker_slug: kris_boudt
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/workshop/KrisBoudt.pdf"
file_local: "./_cache/files/2015/2015__kris_boudt.pdf"
slug: 2015__kris_boudt
status: archived
tags: [osqf, 2015, kris_boudt]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# High-frequency Price Data Analysis in R

_2015 · Kris Boudt (Free University of Brussels and Amsterdam)_

**Headline:** Tutorial on analyzing high-frequency price data in R, focusing on cleaning, aggregation, and volatility estimation using the highfrequency package.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/workshop/KrisBoudt.pdf>
- Local: `./_cache/files/2015/2015__kris_boudt.pdf`
- Talk type: Tutorial

## Topics
- high-frequency data cleaning
- intraday return aggregation
- spot volatility estimation
- jump detection
- realized volatility
- volatility forecasting

## Methods
- calendar time sampling
- business time sampling
- refresh time synchronization
- spotvol non-parametric estimation
- realized variance
- HAR model

## Datasets used
*(none extracted)*

## Code & tools
- `highfrequency`
- `xts`
- `aggregatets`
- `refreshTime`
- `spotvol`
- `BNSjumptest`
- HAR model

## Key findings
- High-frequency data requires cleaning to remove errors like zero prices and bid-ask violations.  
  > Data cleaning to remove some obvious 'errors' from the data: Trades and quotes with position size of 0; Trades and quotes with time stamp outside the opening hours...
- Refresh time sampling synchronizes multivariate data by aligning observations across assets.  
  > Refresh-time sampling. Source: Barndorff-Nielsen et al., 2011. τ1 is the time it has taken until the three assets have traded...
- Realized variance converges to quadratic variation under the BSMFAJ model, including jump components.  
  > Realized variance converges to the quadratic variation, which under the BSMFAJ model equals the integrated variance + sum of squared intraday jumps:
- HAR models forecast daily volatility using averages of past realized volatilities (1-day, 5-day, 22-day).  
  > HAR model: RV is predicted based on averages of k past RV: Lagged RV (k=1), Average RV of the past week (k=5)...

## Applications
- volatility forecasting
- risk management

## References cited
- Barndorff-Nielsen et al., 2011

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Intraday liquidity dynamics and news releases around price jumps: Evidence from the DJIA stocks. Kris Boudt, Mikael Petitjean (2014), *Journal of Financial Markets*. <https://doi.org/10.1016/j.finmar.2013.05.004> (free copy: <https://doi.org/10.2139/ssrn.1717791>)
- Jump robust two time scale covariance estimation and realized volatility budgets. Kris Boudt, Jin Zhang (2013), *Quantitative Finance*. <https://doi.org/10.1080/14697688.2012.741692> (free copy: <https://lirias.kuleuven.be/retrieve/817538d2-ed02-4c6f-b4d5-a5ba2054ea1a>)
- Jump robust daily covariance estimation by disentangling variance and correlation components. Kris Boudt, Jonathan Cornelissen, Christophe Croux (2012), *Computational Statistics & Data Analysis*. <https://doi.org/10.1016/j.csda.2011.05.003> (free copy: <https://doi.org/10.2139/ssrn.1693486>)
- Outlyingness Weighted Covariation. K. Boudt, C. Croux, S. Laurent (2011), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbr003> (free copy: <https://doi.org/10.2139/ssrn.1149728>)
- Robust estimation of intraweek periodicity in volatility and jump detection. Kris Boudt, Christophe Croux, Sébastien Laurent (2011), *Journal of Empirical Finance*. <https://doi.org/10.1016/j.jempfin.2010.11.005> (free copy: <https://doi.org/10.2139/ssrn.1297371>)

## See also
- [`years/2015.md`](../wiki/years/2015.md)
- [`speakers/kris_boudt.md`](../wiki/speakers/kris_boudt.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202015__kris_boudt&talk=2015__kris_boudt).

