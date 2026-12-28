---
type: Talk
title: Hands-on Introduction to Rcpp
description: Tutorial on using Rcpp to integrate C++ with R for performance and functionality
timestamp: "2026-12-28T00:00:00Z"
year: 2015
date: ~
speaker: Dirk Eddelbuettel
speaker_slug: dirk_eddelbuettel
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/workshop/DirkEddelbuettel.pdf"
file_local: "./_cache/files/2015/2015__dirk_eddelbuettel.pdf"
slug: 2015__dirk_eddelbuettel
status: archived
tags: [osqf, 2015, dirk_eddelbuettel, rcpp_integration]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Hands-on Introduction to Rcpp

_2015 · Dirk Eddelbuettel_

**Headline:** Tutorial on using Rcpp to integrate C++ with R for performance and functionality

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2015/workshop/DirkEddelbuettel.pdf>
- Local: `./_cache/files/2015/2015__dirk_eddelbuettel.pdf`
- Talk type: Tutorial

## Topics
- Rcpp integration
- C++ examples in R
- Performance comparison
- Package creation with Rcpp
- STL/Boost usage

## Methods
- Rcpp function exporting
- STL algorithm application
- C++11 features
- Parallel processing with RcppParallel

## Datasets used
*(none extracted)*

## Code & tools
- `Rcpp`
- `RcppArmadillo`
- `RcppEigen`
- `RcppGSL`
- `BH`
- `RcppParallel`

## Key findings
- C++ implementation of Fibonacci function showed 123x speedup over R  
  > f(20) 100 2.346 469.2
- Rcpp used by 380+ CRAN packages and 50+ BioConductor packages  
  > over 380 CRAN packages
- Rcpp enables seamless vectorized operations in C++  
  > vectorized C++!
- C++11 features simplify code with lambdas and auto  
  > C++11: lambdas, auto

## Applications
- Computational efficiency improvements
- R package development
- STL/Boost integration

## References cited
- Rcpp book (UseR! 2013)
- J Stat Software
- Comp Stat & Data Anlys

## See also
- [`years/2015.md`](../wiki/years/2015.md)
- [`speakers/dirk_eddelbuettel.md`](../wiki/speakers/dirk_eddelbuettel.md)
- [`topics/rcpp_integration.md`](../wiki/topics/rcpp_integration.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202015__dirk_eddelbuettel&talk=2015__dirk_eddelbuettel).

