---
type: Talk
title: "Diversification Reconsidered: Minimum Tail Dependence"
description: "The talk re-examines diversification strategies by focusing on minimum tail dependence, proposing optimal portfolios that minimize lower tail risk."
timestamp: "2026-12-28T00:00:00Z"
year: 2012
date: ~
speaker: Pfaff
speaker_slug: pfaff
talk_type: Talk
time_slot: "10:30 - 10:50"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/BernhardPfaff.pdf"
file_local: "./_cache/files/2012/2012__pfaff.pdf"
slug: 2012__pfaff
status: archived
tags: [osqf, 2012, pfaff, diversification]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Diversification Reconsidered: Minimum Tail Dependence

_2012 · Pfaff (Invesco Asset Management Deutschland GmbH, Frankfurt am Main)_

**Headline:** The talk re-examines diversification strategies by focusing on minimum tail dependence, proposing optimal portfolios that minimize lower tail risk.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2012/talk/BernhardPfaff.pdf>
- Local: `./_cache/files/2012/2012__pfaff.pdf`
- Talk type: Talk
- Time slot: 10:30 - 10:50

## Topics
- diversification
- tail dependence
- portfolio optimization
- risk management
- copula models
- non-parametric estimation

## Methods
- non-parametric tail dependence estimation
- copula-based models
- portfolio optimization with tail dependence
- comparison of diversification strategies (GMV, MDP, ERC, MTD)
- risk contribution analysis

## Datasets used
- Swiss Performance Sector Indexes (SPISECTOR)
- INDTRACK6 (OR-Library)

## Code & tools
- `FRAPO`
- `fPortfolio`
- `lattice`
- `copula`
- R

## Key findings
- Minimum Tail Dependent (MTD) portfolios reduce lower tail risk compared to traditional strategies like GMV and ERC.  
  > Table: Key measures of portfolio solutions for SPI sectors
- Non-parametric estimators for lower tail dependence (e.g., secant-, slope-, mixture-based) are implemented in FRAPO.  
  > Implemented in package FRAPO (see Pfaff, 2012)
- MTD portfolios show lower concentration ratios and similar risk measures to ERC but with distinct allocation patterns.  
  > Standard Deviation: 0.903; Diversification Ratio: 1.549

## Applications
- portfolio optimization
- risk management
- asset allocation

## References cited
- Boudt et al. (2010, 2011)
- Choueifaty and Coignard (2008)
- Dobric and Schmid (2005)
- Frahm et al. (2005)
- Maillard et al. (2010)
- Malevergne and Sornette (2008)
- Markowitz (1952, 1956, 1991)
- Pfaff (2012)
- Qian (2005, 2006, 2011)
- Schmidt and Stadtmueller (2006)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Toward Maximum Diversification. Yves Choueifaty, Yves Coignard (2008), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2008.35.1.40> (free copy: <https://doi.org/10.2139/ssrn.4063676>)
- PORTFOLIO SELECTION\*. Harry Markowitz (1952), *The Journal of Finance*. <https://doi.org/10.1111/j.1540-6261.1952.tb01525.x>
- Asset Allocation with Conditional Value-at-Risk Budgets. Kris Boudt, Peter Carl, Brian G. Peterson (2012), *SSRN Electronic Journal*. <https://doi.org/10.2139/ssrn.1885293> (free copy: <https://lirias.kuleuven.be/retrieve/e1974a30-e0cf-459e-bdfd-4d8df7c4f53d>)
- Properties of the Most Diversified Portfolio. Yves Choueifaty, Tristan Froidure, Julien Reynier (2011). <https://doi.org/10.2139/ssrn.1895459>
- Estimating the tail-dependence coefficient: Properties and pitfalls. Gabriel Frahm, Markus Junker, Rafael Schmidt (2005), *Insurance: Mathematics and Economics*. <https://doi.org/10.1016/j.insmatheco.2005.05.008>
- The Properties of Equally Weighted Risk Contribution Portfolios. Sébastien Maillard, Thierry Roncalli, Jérôme Teïletche (2010), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2010.36.4.060>
- The optimization of a quadratic function subject to linear constraints. Harry Markowitz (1956), *Naval Research Logistics Quarterly*. <https://doi.org/10.1002/nav.3800030110>
- Portfolio Selection: Efficient Diversification of Investments. Alan Stuart, Harry M. Markowitz (1959), *OR*. <https://doi.org/10.2307/3006625>
- On the Financial Interpretation of Risk Contribution: Risk Budgets Do Add Up. Edward E. Qian (2005). <https://doi.org/10.2139/ssrn.684221>
- Risk Parity and Diversification. Edward Qian (2011), *The Journal of Investing*. <https://doi.org/10.3905/joi.2011.20.1.119>
- Non‐parametric Estimation of Tail Dependence. Rafael Schmidt, Ulrich Stadtmüller (2006), *Scandinavian Journal of Statistics*. <https://doi.org/10.1111/j.1467-9469.2005.00483.x>
- Financial Risk Modelling and Portfolio Optimization with R. Bernhard Pfaff (2012). <https://doi.org/10.1002/9781118477144>

## See also
- [`years/2012.md`](../wiki/years/2012.md)
- [`speakers/pfaff.md`](../wiki/speakers/pfaff.md)
- [`topics/diversification.md`](../wiki/topics/diversification.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202012__pfaff&talk=2012__pfaff).

