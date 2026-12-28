---
type: Talk
title: The esperr package and the Esper API
description: "The esperr R package integrates Esper's event processing with R for real-time stock market analytics."
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Kane/Lewis
speaker_slug: kane_and_lewis
talk_type: Talk
time_slot: "16:30 - 17:00"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Kane%2BLewis.pdf"
file_local: "./_cache/files/2010/2010__kane_and_lewis.pdf"
slug: 2010__kane_and_lewis
status: archived
tags: [osqf, 2010, kane_and_lewis]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# The esperr package and the Esper API

_2010 · Kane/Lewis (Yale University, Department of Statistics)_

**Headline:** The esperr R package integrates Esper's event processing with R for real-time stock market analytics.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Kane%2BLewis.pdf>
- Local: `./_cache/files/2010/2010__kane_and_lewis.pdf`
- Talk type: Talk
- Time slot: 16:30 - 17:00

## Topics
- event stream processing
- R integration
- financial data analysis
- concurrency

## Methods
- Esper EPL (Event Processing Language)
- callback handling
- pipeline concurrency

## Datasets used
*(none extracted)*

## Code & tools
- `esperr`
- `Esper`
- R
- `Redis`
- `rredis`
- Apache Axiom

## Key findings
- R's polling approach to stock feeds leads to dropped ticks and sequential execution bottlenecks.  
  > Ticks are dropped during analysis and trade... Only one function executes at a time
- Esper enables high-throughput event processing with SQL-like EPL statements.  
  > Esper library provides an SQL-like “Event Processing Language” (EPL)
- esperr allows R functions to process Esper event streams via callbacks.  
  > Register R function as event listener for EPL statements
- VWAP calculations can be implemented in either R or Esper.  
  > VWAP Example 1: Calculation is done in R... VWAP Example 2: Calculation is done in Esper
- Next esperr version will use Apache Axiom for 10x performance improvement.  
  > Next version will include Apache Axiom... improve performance by at least an order of magnitude

## Applications
- real-time trading strategies
- backtesting
- event-based analytics

## References cited
- http://esper.codehaus.org
- http://github.com/bwlewis/esperr
- http://code.google.com/p/redis/
- http://cran.r-project.org/web/packages/rredis/

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/kane_and_lewis.md`](../wiki/speakers/kane_and_lewis.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=20% (1/5)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__kane_and_lewis&talk=2010__kane_and_lewis).

