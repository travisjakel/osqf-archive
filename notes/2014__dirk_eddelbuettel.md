---
type: Talk
title: An Example-Driven Hands-on Introduction to Rcpp
description: "This tutorial demonstrates integrating C++ with R using Rcpp through practical examples, showcasing performance gains and ease of use."
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Dirk Eddelbuettel
speaker_slug: dirk_eddelbuettel
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/workshop/DirkEddelbuettel.pdf"
file_local: "./_cache/files/2014/2014__dirk_eddelbuettel.pdf"
slug: 2014__dirk_eddelbuettel
status: archived
tags: [osqf, 2014, dirk_eddelbuettel, rcpp_integration]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# An Example-Driven Hands-on Introduction to Rcpp

_2014 · Dirk Eddelbuettel_

**Headline:** This tutorial demonstrates integrating C++ with R using Rcpp through practical examples, showcasing performance gains and ease of use.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/workshop/DirkEddelbuettel.pdf>
- Local: `./_cache/files/2014/2014__dirk_eddelbuettel.pdf`
- Talk type: Tutorial

## Topics
- Rcpp integration
- C++ in R
- Performance optimization
- Example-driven learning

## Methods
- Rcpp sourceCpp function
- C++11 lambdas
- STL algorithms
- Rcpp sugar syntax

## Datasets used
*(none extracted)*

## Code & tools
- `Rcpp`
- `RStudio`
- `RcppArmadillo`
- `RcppEigen`
- Boost via BH
- `xts`
- `plyr`
- `forecast`
- `RStan`
- `rugarch`

## Key findings
- C++ implementation of Fibonacci sequence showed 216x speed improvement over R  
  > A nice gain of a few orders of magnitude.
- Rcpp enables seamless STL usage with vectorized operations  
  > vectorized C++!
- Rcpp sugar allows R-like syntax in C++ for concise code  
  > return cumsum(x); // compute + return result vector

## Applications
*(none extracted)*

## References cited
- Rcpp vignettes
- Rcpp Gallery articles

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/dirk_eddelbuettel.md`](../wiki/speakers/dirk_eddelbuettel.md)
- [`topics/rcpp_integration.md`](../wiki/topics/rcpp_integration.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__dirk_eddelbuettel&talk=2014__dirk_eddelbuettel).

