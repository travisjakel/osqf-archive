---
type: Talk
title: Modelling Insurance Claim Reserves with R and the ChainLadder Package
description: "The talk demonstrates using R's ChainLadder package for stochastic insurance claims reserving."
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Gesmann
speaker_slug: gesmann
talk_type: Talk
time_slot: "10:50 - 11:10"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Gesmann%2BMurphy%2BZhang.pdf"
file_local: "./_cache/files/2012/2012__gesmann.pdf"
slug: 2012__gesmann
status: archived
tags: [osqf, 2012, gesmann]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Modelling Insurance Claim Reserves with R and the ChainLadder Package

_2012 · Gesmann_

**Headline:** The talk demonstrates using R's ChainLadder package for stochastic insurance claims reserving.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/Gesmann%2BMurphy%2BZhang.pdf>
- Local: `./_cache/files/2012/2012__gesmann.pdf`
- Talk type: Talk
- Time slot: 10:50 - 11:10

## Topics
- insurance claims reserving
- stochastic reserving methods
- R programming
- capital management
- ChainLadder package
- traditional vs modern reserving techniques

## Methods
- ChainLadder package
- Mack method
- Bootstrap
- Munich chain-ladder
- multivariate chain-ladder
- generalised linear models (GLMs)
- Bayesian methods
- loss development factor fitting

## Datasets used
- GenIns (example insurance triangle data)

## Code & tools
- ChainLadder R package
- R
- lm() function

## Key findings
- Stochastic models enable splitting capital into risk layers for better management  
  > Stochastic models allow ○ To split capital in layers of riskiness
- ChainLadder implements Mack, Bootstrap, and Munich chain-ladder methods  
  > The package has implementations of the Mack-, Munich-,Bootstrap, and multi-variate chain-ladder methods
- Reserving requires balancing historical data with judgment  
  > How much can we rely on data? How much judgement is required?
- R provides tools for statistical reserving models  
  > R provides a fantastic tools to implement new statistical and stochastic models

## Applications
- insurance claims reserving
- capital management
- risk assessment

## References cited
- Markus Gesmann, Dan Murphy, and Wayne Zhang. ChainLadder: Mack-, Bootstrap and Munich-chain-ladder methods for insurance claims reserving, 2012.
- Thomas Mack. Distribution-free calculation of the standard error of chain ladder reserve estimates.
- P.D.England and R.J.Verrall. Stochastic claims reserving in general insurance.
- Y. Zhang. A general multivariate chain ladder model.

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Stochastic Claims Reserving in General Insurance. P.D. England, R.J. Verrall (2002), *British Actuarial Journal*. <https://doi.org/10.1017/s1357321700003809>
- Distribution-free Calculation of the Standard Error of Chain Ladder Reserve Estimates. Thomas Mack (1993), *ASTIN Bulletin*. <https://doi.org/10.2143/ast.23.2.2005092> (free copy: <https://www.cambridge.org/core/services/aop-cambridge-core/content/view/E8D207F9A4DCE30300A76780FE510437/S0515036100011764a.pdf/div-class-title-distribution-free-calculation-of-the-standard-error-of-chain-ladder-reserve-estimates-div.pdf>)
- A general multivariate chain ladder model. Yanwei Zhang (2010), *Insurance: Mathematics and Economics*. <https://doi.org/10.1016/j.insmatheco.2010.03.002>
- Munich chain ladder. Gerhard Quarg, Thomas Mack (2004), *Blätter der DGVFM*. <https://doi.org/10.1007/bf02808969>
- The Standard Error of Chain Ladder Reserve Estimates: Recursive Calculation and Inclusion of a Tail Factor. Thomas Mack (1999), *ASTIN Bulletin*. <https://doi.org/10.2143/ast.29.2.504622> (free copy: <https://www.cambridge.org/core/services/aop-cambridge-core/content/view/1F0A35B644636950365351C7E5709EFA/S0515036100012654a.pdf/div-class-title-the-standard-error-of-chain-ladder-reserve-estimates-recursive-calculation-and-inclusion-of-a-tail-factor-div.pdf>)
- cplm: Compound Poisson Linear Models. Yanwei (Wayne) Zhang (2011), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.cplm> (free copy: <https://cran.r-project.org/web/packages/cplm/cplm.pdf>)

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/gesmann.md`](../wiki/speakers/gesmann.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__gesmann&talk=2012__gesmann).

