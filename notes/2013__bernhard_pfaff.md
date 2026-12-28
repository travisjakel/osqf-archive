---
type: Talk
title: "Portfolio Selection with Probabilistic Utility: Revisited"
description: Reinterpreting utility functions as log-densities and using Hybrid Monte Carlo for high-dimensional portfolio optimization.
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Bernhard Pfaff
speaker_slug: bernhard_pfaff
talk_type: Talk
time_slot: "11:45 - 12:05"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/BernhardPfaff.pdf"
file_local: "./_cache/files/2013/2013__bernhard_pfaff.pdf"
slug: 2013__bernhard_pfaff
status: archived
tags: [osqf, 2013, bernhard_pfaff, portfolio_selection]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Portfolio Selection with Probabilistic Utility: Revisited

_2013 · Bernhard Pfaff (Invesco Asset Management GmbH Frankfurt am Main)_

**Headline:** Reinterpreting utility functions as log-densities and using Hybrid Monte Carlo for high-dimensional portfolio optimization.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/BernhardPfaff.pdf>
- Local: `./_cache/files/2013/2013__bernhard_pfaff.pdf`
- Talk type: Talk
- Time slot: 11:45 - 12:05

## Topics
- portfolio selection
- probabilistic utility
- Markov Chain Monte Carlo
- Hybrid Monte Carlo
- sensitivity analysis

## Methods
- Hybrid Monte Carlo (HMC)
- Markov Chain Monte Carlo (MCMC)
- Quadratic Utility Function
- Bayesian estimation

## Datasets used
- MultiAsset (FRAPO package, 2004:11 - 2011:11)

## Code & tools
- `FRAPO`
- `MASS`
- `numDeriv`
- `parallel`
- `compiler`
- `solve.QP`
- `hybridMC`
- `grad`
- `LUdens`
- CRAN Bayesian task view

## Key findings
- Probabilistic utility reinterprets traditional utility functions as log-probability densities.  
  > Utility function is interpreted as the logarithm of the probability density for a portfolio.
- Hybrid Monte Carlo achieves better convergence than standard MCMC.  
  > Faster convergence to equilibrium distribution. High acceptance rate, ideally all moves are accepted.
- Probabilistic utility avoids corner solutions common in mean-variance optimization.  
  > However, some arbitrariness with respect to ν, but in general corner-solutions as in MU-settings can be circumvented.

## Applications
- portfolio optimization
- risk management

## References cited
- Brooks et al. (2011)
- Duane et al. (1987)
- Gilks et al. (1995)
- Marschinski et al. (2007)
- Michaud (1989)
- Neal (2011)
- Pfaff (2012)
- Rossi et al. (2002)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- The Markowitz Optimization Enigma: Is ‘Optimized’ Optimal? Richard O. Michaud (1989), *Financial Analysts Journal*. <https://doi.org/10.2469/faj.v45.n1.31> (free copy: <https://doi.org/10.2139/ssrn.2387669>)
- MCMC Using Hamiltonian Dynamics. Radford M. Neal (2011), *Handbook of Markov Chain Monte Carlo*. <https://doi.org/10.1201/b10905-6> (free copy: <https://api.taylorfrancis.com/content/chapters/edit/download?identifierName=doi&identifierValue=10.1201/b10905-6&type=chapterpdf>)
- FRAPO: Financial Risk Modelling and Portfolio Optimisation with R. Bernhard Pfaff (2012), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.frapo> (free copy: <https://cran.r-project.org/web/packages/FRAPO/FRAPO.pdf>)
- Handbook of Markov Chain Monte Carlo. Steve Brooks, Andrew Gelman, Galin Jones et al. (2011). <https://doi.org/10.1201/b10905>
- Hybrid Monte Carlo. Simon Duane, A.D. Kennedy, Brian J. Pendleton et al. (1987), *Physics Letters B*. <https://doi.org/10.1016/0370-2693(87)91197-x>
- Portfolio selection with probabilistic utility. Robert Marschinski, Pietro Rossi, Massimo Tavoni et al. (2006), *Annals of Operations Research*. <https://doi.org/10.1007/s10479-006-0117-5> (free copy: <https://arxiv.org/pdf/cond-mat/0211480>)
- Portfolio Selection with Probabilistic Utility, Bayesian Statistics and Markov Chain Monte Carlo. P. Rossi, M. Tavoni, F. Cocco et al. (2002), *arXiv*. <https://arxiv.org/abs/cond-mat/0211480> (free copy: <https://arxiv.org/abs/cond-mat/0211480>)

## See also
- [`years/2013.md`](../years/2013.md)
- [`speakers/bernhard_pfaff.md`](../speakers/bernhard_pfaff.md)
- [`topics/portfolio_selection.md`](../topics/portfolio_selection.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__bernhard_pfaff&talk=2013__bernhard_pfaff).

