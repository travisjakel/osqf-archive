---
type: Talk
title: "Rcpp: From Simple Examples to Machine Learning"
description: "Rcpp enables high-performance C++ integration in R, with applications in machine learning and package development."
timestamp: "2026-12-28T00:00:00Z"
year: 2019
date: ~
speaker: Dirk Eddelbuettel
speaker_slug: dirk_eddelbuettel
talk_type: Tutorial
time_slot: ~
file_format: pdf
file_url: "https://dirk.eddelbuettel.com/papers/rcpp_rfinance_may2019.pdf"
file_local: "./_cache/files/2019/2019__dirk_eddelbuettel.pdf"
slug: 2019__dirk_eddelbuettel
status: archived
tags: [osqf, 2019, dirk_eddelbuettel, rcpp]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Rcpp: From Simple Examples to Machine Learning

_2019 · Dirk Eddelbuettel_

**Headline:** Rcpp enables high-performance C++ integration in R, with applications in machine learning and package development.

## Source
- File format: `pdf`
- URL: <https://dirk.eddelbuettel.com/papers/rcpp_rfinance_may2019.pdf>
- Local: `./_cache/files/2019/2019__dirk_eddelbuettel.pdf`
- Talk type: Tutorial

## Topics
- Rcpp
- performance optimization
- machine learning
- package development
- C++ integration

## Methods
- Rcpp::cppFunction
- STL algorithms
- K-means clustering
- linear regression
- logistic regression

## Datasets used
*(none extracted)*

## Code & tools
- `Rcpp`
- `RcppArmadillo`
- `RcppMLPACK`
- `MLPACK`
- `dlib`
- BH (Boost)
- `inline`
- tools::CRAN_package_db

## Key findings
- Rcpp is used by 1642 CRAN packages and 176 BioConductor packages as of 2019.  
  > 1642 CRAN packages (with 278 added since last year) 176 BioConductor packages (with 38 added since last year)
- Rcpp implementations can be 424x faster than pure R for recursive functions.  
  > f(20) 100 0.849 424.5 g(20) 100 0.002 1.0
- RcppMLPACK implements MLPACK algorithms like K-means and linear regression with R bindings.  
  > RcppMLPACK: K-Means Example // [[Rcpp::depends(RcppMLPACK)]]
- Rcpp simplifies C++ integration via plugins (e.g., cpp11, RcppArmadillo) and sourceCpp()  
  > sourceCpp() builds on and extends cxxfunction() from package inline

## Applications
- machine learning
- statistical computing
- package development
- performance-critical R functions

## References cited
- Rcpp book (2013)
- JSS papers on Rcpp
- RcppMLPACK vignette

## See also
- [`years/2019.md`](../wiki/years/2019.md)
- [`speakers/dirk_eddelbuettel.md`](../wiki/speakers/dirk_eddelbuettel.md)
- [`topics/rcpp.md`](../wiki/topics/rcpp.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=25% (1/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202019__dirk_eddelbuettel&talk=2019__dirk_eddelbuettel).

