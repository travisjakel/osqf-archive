---
type: Talk
title: Using quantstrat to evaluate intraday trading strategies
description: Tutorial on using quantstrat for developing and backtesting intraday trading strategies with R.
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Humme/Peterson
speaker_slug: humme_and_peterson
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/workshop/Humme%2BPeterson.pdf"
file_local: "./_cache/files/2013/2013__humme_and_peterson.pdf"
slug: 2013__humme_and_peterson
status: archived
tags: [osqf, 2013, humme_and_peterson]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Using quantstrat to evaluate intraday trading strategies

_2013 · Humme/Peterson_

**Headline:** Tutorial on using quantstrat for developing and backtesting intraday trading strategies with R.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/workshop/Humme%2BPeterson.pdf>
- Local: `./_cache/files/2013/2013__humme_and_peterson.pdf`
- Talk type: Tutorial

## Topics
- intraday trading
- strategy development
- R tools for quantitative finance
- parameter optimization
- risk management
- backtesting

## Methods
- SMA indicators
- stop-limit orders
- parameter robustness testing
- walk-forward optimization
- order chains

## Datasets used
- GBPUSD 30 min OHLC

## Code & tools
- `quantstrat`
- `blotter`
- `quantmod`
- `xts`
- `TTR`
- `FinancialInstrument`

## Key findings
- Strategy creation follows a hypothesis-driven approach with rigorous testing and parameter optimization.  
  > create a scientific, hypothesis-driven approach to quantitative strategy
- The Luxor strategy uses SMA crossovers (10/30 periods) with stop-limit entries/exit rules.  
  > Crossing of 2 SMA's: SMA n=10 ("fast"), SMA n=30 ("slow")
- Parameter optimization uses random sampling from defined distributions with constraints (e.g., FastSMA < SlowSMA).  
  > FastSMA range from 1 to 30, SlowSMA range from 20 to 80, FastSMA < SlowSMA
- Trade performance is analyzed using tradeStats() with metrics like Net.Trading.PL and maxDrawdown.  
  > tradeStats() calculates statistics commonly seen in strategy reports

## Applications
- intraday trading
- risk management
- parameter robustness testing

## References cited
- Trading Systems: A New Approach to System Development and Portfolio Optimisation by Emilio Tomasini, Urban Jaekle

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/humme_and_peterson.md`](../wiki/speakers/humme_and_peterson.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__humme_and_peterson&talk=2013__humme_and_peterson).

