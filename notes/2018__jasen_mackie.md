---
type: Talk
title: Round Turn Trade Simulation
description: Round turn trade simulation creates realistic traders with identical style but zero skill to evaluate strategy performance and overfitting.
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Jasen Mackie
speaker_slug: jasen_mackie
talk_type: Talk
time_slot: "15:50 - 16:10"
file_format: html
file_url: "https://web.archive.org/web/20190206195337/http://past.rinfinance.com/agenda/2018/JasenMackie.html"
file_local: "./_cache/files/2018/2018__jasen_mackie.html"
slug: 2018__jasen_mackie
status: archived
tags: [osqf, 2018, jasen_mackie]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Round Turn Trade Simulation

_2018 · Jasen Mackie_

**Headline:** Round turn trade simulation creates realistic traders with identical style but zero skill to evaluate strategy performance and overfitting.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20190206195337/http://past.rinfinance.com/agenda/2018/JasenMackie.html>
- Local: `./_cache/files/2018/2018__jasen_mackie.html`
- Talk type: Talk
- Time slot: 15:50 - 16:10

## Topics
- performance simulations
- round turn trade simulation
- stylized facts
- backtest overfitting

## Methods
- random sampling constrained by stylized facts
- blotter:::txnsim() function

## Datasets used
*(none extracted)*

## Code & tools
- blotter:::txnsim()
- R

## Key findings
- Round turn trade simulation increases transparency and realism in strategy evaluation  
  > Why Round Turn Trade Simulation? Increased transparency More realistic Effectively creating simulated traders with the same style but zero skill
- Random sampling of trades allows statistical statements about strategy quality  
  > Pat Burns - "If we generate a random subset of the paths, then we can make statistical statements about the quality of the strategy."
- Parameters are often chosen to profit from past noise rather than future signal  
  > Lopez de Prado et al - "…because the signal-to-noise ratio is so weak, often the result of such calibration is that parameters are chosen to profit from past noise rather than future signal."

## Applications
- evaluating skill vs luck in trading strategies
- assessing backtest overfitting
- risk management

## References cited
- Burns, Patrick. 2006. "Random Portfolios for Evaluating Trading Strategies."
- Tomasini, Emilio & Jaekle, Urban. 2009. "Trading Systems: A New Approach to System Development and Portfolio Optimization"
- Bailey, David H, Jonathan M Borwein, Marcos López de Prado, and Qiji Jim Zhu. 2014. "The Probability of Backtest Overfitting."
- Harvey, Campbell R., and Yan Liu. 2015. "Backtesting."

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- The Probability of Backtest Overfitting. David H. Bailey, Jonathan Borwein, Marcos López de Prado et al. (2013). <https://doi.org/10.2139/ssrn.2326253>
- Random Portfolios for Evaluating Trading Strategies. Patrick J. Burns (2006). <https://doi.org/10.2139/ssrn.881735>
- Backtesting. Campbell R. Harvey, Yan Liu (2013). <https://doi.org/10.2139/ssrn.2345489>

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/jasen_mackie.md`](../wiki/speakers/jasen_mackie.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__jasen_mackie&talk=2018__jasen_mackie).

