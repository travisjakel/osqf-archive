---
type: Talk
title: Intraday Liquidity Dynamics Of The DJIA Around Price Jumps
description: Analyzes intraday liquidity changes in the DJIA around price jumps using NYSE TAQ data and statistical models.
timestamp: "2026-12-28T00:00:00Z"
year: 2011
date: ~
speaker: Boudt
speaker_slug: boudt
talk_type: Talk
time_slot: "13:20 - 13:40"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/KrisBoudt.pdf"
file_local: "./_cache/files/2011/2011__boudt.pdf"
slug: 2011__boudt
status: archived
tags: [osqf, 2011, boudt]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Intraday Liquidity Dynamics Of The DJIA Around Price Jumps

_2011 · Boudt (Lessius - K.U.Leuven)_

**Headline:** Analyzes intraday liquidity changes in the DJIA around price jumps using NYSE TAQ data and statistical models.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/KrisBoudt.pdf>
- Local: `./_cache/files/2011/2011__boudt.pdf`
- Talk type: Talk
- Time slot: 13:20 - 13:40

## Topics
- liquidity dynamics
- price jumps
- intraday analysis
- market microstructure

## Methods
- Brownian semi-martingale process with jumps
- Mann-Whitney test for abnormal returns/volatility
- multiplicative/additive liquidity models

## Datasets used
- NYSE TAQ (DJIA constituents 2007-2009)
- RTAQ

## Code & tools
- RTAQ's spotVol function

## Key findings
- Price jumps lead to persistent volatility increases (30+ min)  
  > Persistent increase in volatility [30 min], some anticipation
- Spreads widen significantly after jumps  
  > Increase in spreads [30 min], some anticipation
- Volume increases sharply and remains elevated (>60 min)  
  > Sharp and persistent increase in volume [> 60 min], anticipation
- Depth shifts to aggressive side but dissipates quickly  
  > Increase in depth: goes to the most aggressive side [6min], but dissipates quickly

## Applications
*(none extracted)*

## References cited
- Lee, Mucklow, Ready (1993)
- Lee and Mykland (2008)

## See also
- [`years/2011.md`](../wiki/years/2011.md)
- [`speakers/boudt.md`](../wiki/speakers/boudt.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=75% (3/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202011__boudt&talk=2011__boudt).

