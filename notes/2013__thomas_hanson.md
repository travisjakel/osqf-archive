---
type: Talk
title: The Impact of Computational Error on the Volatility Smile
description: The talk examines how computational errors in financial models contribute to the volatility smile phenomenon.
timestamp: "2026-12-28T00:00:00Z"
year: 2013
date: ~
speaker: Thomas Hanson
speaker_slug: thomas_hanson
talk_type: Talk
time_slot: "16:06 - 16:26"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/Chance%2BHanson%2Betal.pdf"
file_local: "./_cache/files/2013/2013__thomas_hanson.pdf"
slug: 2013__thomas_hanson
status: archived
tags: [osqf, 2013, thomas_hanson]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# The Impact of Computational Error on the Volatility Smile

_2013 · Thomas Hanson (Louisiana State University)_

**Headline:** The talk examines how computational errors in financial models contribute to the volatility smile phenomenon.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2013/talk/Chance%2BHanson%2Betal.pdf>
- Local: `./_cache/files/2013/2013__thomas_hanson.pdf`
- Talk type: Talk
- Time slot: 16:06 - 16:26

## Topics
- volatility smile
- computational error
- implied volatility
- numerical methods

## Methods
- Black-Scholes-Merton model inversion
- root-finding techniques (Bisection, Secant, Regula Falsi, Dekker-Brent, Newton-Raphson)
- quadruple precision arithmetic

## Datasets used
*(none extracted)*

## Code & tools
- R
- Rmpfr (R package)

## Key findings
- Computational factors contribute significantly to volatility smile formation  
  > Therefore, we posit that computational factors contribute significantly to the volatility smile.
- Smaller numerical tolerances reduce volatility smile magnitude  
  > The smile dissipates as tolerance shrinks from penny (blue) to machine epsilon (green)
- 40% of volatility smile in empirical tests attributed to computational factors  
  > Illustrative example of Ebay: 40% of the smile is due to computational factors.

## Applications
- risk management
- option pricing accuracy

## References cited
- Hentschel, 2003
- Latane & Rendleman, 1976
- Schmalensee & Trippi, 1978
- Manaster & Kohler, 1982

## See also
- [`years/2013.md`](../wiki/years/2013.md)
- [`speakers/thomas_hanson.md`](../wiki/speakers/thomas_hanson.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202013__thomas_hanson&talk=2013__thomas_hanson).

