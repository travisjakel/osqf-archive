---
type: Talk
title: Hierarchical Hidden Markov Models in High-Frequency Stock Markets
description: Application of hierarchical Hidden Markov Models to identify and predict price trends in high-frequency stock markets using feature engineering and statistical modeling.
timestamp: "2026-12-28T00:00:00Z"
year: 2018
date: ~
speaker: Luis Damiano
speaker_slug: luis_damiano
talk_type: Talk
time_slot: "14:20 - 14:40"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/LuisDamiano.pdf"
file_local: "./_cache/files/2018/2018__luis_damiano.pdf"
slug: 2018__luis_damiano
status: archived
tags: [osqf, 2018, luis_damiano]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Hierarchical Hidden Markov Models in High-Frequency Stock Markets

_2018 · Luis Damiano_

**Headline:** Application of hierarchical Hidden Markov Models to identify and predict price trends in high-frequency stock markets using feature engineering and statistical modeling.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2018/LuisDamiano.pdf>
- Local: `./_cache/files/2018/2018__luis_damiano.pdf`
- Talk type: Talk
- Time slot: 14:20 - 14:40

## Topics
- Hierarchical Hidden Markov Models
- High-Frequency Trading
- Feature Engineering
- Statistical Modeling
- Market Trend Prediction

## Methods
- Hierarchical Hidden Markov Models (HHMM)
- Technical analysis rules for feature combination
- Clustering with Markovian memory

## Datasets used
- SPY 2018-01-04 tick-by-tick data
- Toronto Stock Exchange (TSX) stocks: BBDb, BCE, CTCa, ECA, G, K, MGa, NXY, SJRb, SU, TCKb, TLM
- L1 data for EFA, GLD, SPY, XLB, XLE, XLF, XLI, XLK, XLP, XLU, XLV, XLY (15 trading days each)

## Code & tools
- R/Finance (conference)
- Technical analysis rules (custom)

## Key findings
- HHMM outperforms buy-and-hold strategy in 12 stocks with returns uncorrelated to B&H  
  > • For most stocks, HHMM outperforms buy & hold (B&H). • Returns virtually uncorrelated with B&H.
- Model generalizes to 55M observations across multiple asset classes  
  > A total of 55 million observations... different assets in more competitive and liquid markets.
- Latent states may contain information about returns distribution  
  > Do latent states contain information about the returns?
- Feature engineering improves model performance through noise reduction and non-linear capture  
  > • Statistical properties: captures non-linearities... • Noise reduction: by discretization

## Applications
- High-frequency trading strategy development
- Market trend prediction
- Systematic trading

## References cited
- Domingos 2012
- Write-up (last slides)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- A few useful things to know about machine learning. Pedro Domingos (2012), *Communications of the ACM*. <https://doi.org/10.1145/2347736.2347755>
- The Price Impact of Order Book Events. R. Cont, A. Kukanov, S. Stoikov (2013), *Journal of Financial Econometrics*. <https://doi.org/10.1093/jjfinec/nbt003> (free copy: <https://arxiv.org/pdf/1011.6402>)
- The Volume Clock: Insights into the High-Frequency Paradigm. David Easley, Marcos M. López de Prado, Maureen O’Hara (2012), *The Journal of Portfolio Management*. <https://doi.org/10.3905/jpm.2012.39.1.019> (free copy: <https://doi.org/10.2139/ssrn.2034858>)

## See also
- [`years/2018.md`](../wiki/years/2018.md)
- [`speakers/luis_damiano.md`](../wiki/speakers/luis_damiano.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=50% (2/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202018__luis_damiano&talk=2018__luis_damiano).

