---
type: Talk
title: Quantitative Strategy Evaluation with quantstrat/blotter
description: Tutorial on using quantstrat/blotter R packages for backtesting and evaluating quantitative trading strategies with focus on avoiding overfitting.
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Brian Peterson
speaker_slug: brian_peterson
talk_type: Tutorial
time_slot: ~
file_format: html
file_url: "https://web.archive.org/web/20180706042104/http://past.rinfinance.com/agenda/2018/BrianPeterson.html"
file_local: "./_cache/files/2018/2018__brian_peterson.html"
slug: 2018__brian_peterson
status: archived
tags: [osqf, 2018, brian_peterson]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Quantitative Strategy Evaluation with quantstrat/blotter

_2018 · Brian Peterson_

**Headline:** Tutorial on using quantstrat/blotter R packages for backtesting and evaluating quantitative trading strategies with focus on avoiding overfitting.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20180706042104/http://past.rinfinance.com/agenda/2018/BrianPeterson.html>
- Local: `./_cache/files/2018/2018__brian_peterson.html`
- Talk type: Tutorial

## Topics
- Quantitative strategy evaluation
- Backtesting methodologies
- Parameter optimization
- Overfitting prevention
- Walk-forward analysis

## Methods
- MACD trend following
- Signal analysis with threshold crossing
- Parameter distribution testing
- Deflated Sharpe ratio adjustment
- Walk-forward parameter optimization

## Datasets used
- EEM stock data from Tiingo (2003-2018)

## Code & tools
- `quantstrat`
- `blotter`
- `PerformanceAnalytics`
- `FinancialInstrument`
- `devtools`
- `rmarkdown`

## Key findings
- Backtesting is inherently an optimization over history with risk of overfitting  
  > Back-testing. I hate it - it's just optimizing over history. You never see a bad back-test. Ever.
- Parameter optimization requires limiting free parameters to avoid overfitting  
  > Goal should be to eliminate free parameters before running parameter optimization
- Walk-forward analysis shows strategy underperforms out-of-sample  
  > Profit.To.Max.Draw -0.8516232, Ann.Sharpe -0.0633782
- Deflated Sharpe ratio corrects for multiple testing bias  
  > Deflated Sharpe Ratio: 0.5177464 (vs observed 0.57)

## Applications
- Quantitative strategy evaluation
- Risk management framework development

## References cited
- Tomasini and Jaekle (2009)
- Pardo (2008)
- Bailey and López de Prado (2014)
- Harvey and Liu (2015)
- Xie (2014)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- The probability of backtest overfitting. David Bailey, Jonathan Borwein, Marcos López de Prado et al. (2016), *The Journal of Computational Finance*. <https://doi.org/10.21314/jcf.2016.322> (free copy: <https://doi.org/10.2139/ssrn.2326253>)
- The Deflated Sharpe Ratio: Correcting for Selection Bias, Backtest Overfitting, and Non-Normality. David H. Bailey, Marcos López de Prado (2014), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2014.40.5.094> (free copy: <https://doi.org/10.2139/ssrn.2460551>)
- Backtesting. Campbell R. Harvey, Yan Liu (2013). <https://doi.org/10.2139/ssrn.2345489>

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/brian_peterson.md`](../wiki/speakers/brian_peterson.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__brian_peterson&talk=2018__brian_peterson).

