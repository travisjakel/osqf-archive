---
type: Talk
title: "The R package cccp: Solving Cone Constrained Convex Programs"
description: Introduction of the R package cccp for solving cone constrained convex programs with a focus on implementation details and dependencies.
timestamp: "2026-12-28T00:00:00Z"
year: 2014
date: ~
speaker: Bernhard Pfaff
speaker_slug: bernhard_pfaff
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/BernhardPfaff.pdf"
file_local: "./_cache/files/2014/2014__bernhard_pfaff.pdf"
slug: 2014__bernhard_pfaff
status: archived
tags: [osqf, 2014, bernhard_pfaff, convex_optimization, s4_classes_methods]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# The R package cccp: Solving Cone Constrained Convex Programs

_2014 · Bernhard Pfaff (Invesco Asset Management GmbH)_

**Headline:** Introduction of the R package cccp for solving cone constrained convex programs with a focus on implementation details and dependencies.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2014/talk/BernhardPfaff.pdf>
- Local: `./_cache/files/2014/2014__bernhard_pfaff.pdf`
- Talk type: Lightning

## Topics
- convex optimization
- R package development
- cone constrained programming

## Methods
- S4-classes/methods
- C++ integration
- log-barrier functions
- Nesterov-Todd scalings

## Datasets used
*(none extracted)*

## Code & tools
- `Matrix`
- `numDeriv`
- `Rcpp`
- `RcppEigen`
- `RUnit`
- `rbenchmark`

## Key findings
- Few R packages exist for cone-constrained convex programs.  
  > Only a few R packages available for solving convex problems with cone constraints...
- cccp uses S4-classes and C++ integration.  
  > Implementation in R with interface (module) to C++. Employment of S4-classes/methods...
- Dependencies include Matrix, RcppEigen, and numDeriv.  
  > Dependencies: Matrix, numDeriv, Rcpp, RcppEigen, and RUnit...

## Applications
- convex optimization with cone constraints

## References cited
- Andersen et al. (2011)
- Boyd and Vandenberghe (2009)
- Bates and Eddelbuettel (2013)
- Bates and Mächler (2013)
- Burger et al. (2010)
- Eddelbuettel (2013)
- Eddelbuettel and François (2011)
- Gilbert and Varadhan (2012)
- Kusnierczyk (2012)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Fast and Elegant Numerical Linear Algebra Using the RcppEigen Package. Douglas Bates, Dirk Eddelbuettel (2013), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v052.i05>
- Matrix: Sparse and Dense Matrix Classes and Methods. Douglas Bates, Martin Maechler, Mikael Jagan (2000), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.matrix> (free copy: <https://cran.r-project.org/web/packages/Matrix/Matrix.pdf>)
- Seamless R and C++ Integration with Rcpp. Dirk Eddelbuettel (2013). <https://doi.org/10.1007/978-1-4614-6868-4>
- Rcpp: Seamless R and C++ Integration. Dirk Eddelbuettel, Romain François (2011), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v040.i08>
- numDeriv: Accurate Numerical Derivatives. Paul Gilbert and Ravi Varadhan (2006), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.numderiv> (free copy: <https://cran.r-project.org/web/packages/numDeriv/numDeriv.pdf>)
- Interior-Point Methods for Large-Scale Cone Programming. Martin Andersen, Joachim Dahl, Zhang Liu et al. (2011), *Optimization for Machine Learning*. <https://doi.org/10.7551/mitpress/8996.003.0005>
- RUnit: R Unit Test Framework. Matthias Burger, Klaus Juenemann, Thomas Koenig (2004), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.runit> (free copy: <https://cran.r-project.org/web/packages/RUnit/RUnit.pdf>)

## See also
- [`years/2014.md`](../wiki/years/2014.md)
- [`speakers/bernhard_pfaff.md`](../wiki/speakers/bernhard_pfaff.md)
- [`topics/convex_optimization.md`](../wiki/topics/convex_optimization.md)
- [`methods/s4_classes_methods.md`](../wiki/methods/s4_classes_methods.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=33% (1/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202014__bernhard_pfaff&talk=2014__bernhard_pfaff).

