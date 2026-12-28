---
type: Talk
title: A Nonparametric Estimate of the Risk-Neutral Density and Its Applications
description: The talk presents a nonparametric method for estimating risk-neutral density and applies it to pricing variance swaps and identifying investment opportunities.
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Shuang Zhou
speaker_slug: shuang_zhou
talk_type: Lightning
time_slot: ~
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/ShaungZhou.pdf"
file_local: "./_cache/files/2017/2017__shuang_zhou.pdf"
slug: 2017__shuang_zhou
status: archived
tags: [osqf, 2017, shuang_zhou]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# A Nonparametric Estimate of the Risk-Neutral Density and Its Applications

_2017 · Shuang Zhou (University of Illinois at Chicago)_

**Headline:** The talk presents a nonparametric method for estimating risk-neutral density and applies it to pricing variance swaps and identifying investment opportunities.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2017/talk/ShaungZhou.pdf>
- Local: `./_cache/files/2017/2017__shuang_zhou.pdf`
- Talk type: Lightning

## Topics
- risk-neutral density estimation
- nonparametric methods
- variance swap pricing
- investment opportunities

## Methods
- piece-wise constant nonparametric approach
- weighted least squares (WLS) using all options
- cubic spline methods

## Datasets used
*(none extracted)*

## Code & tools
- `allop.RND`
- `bootCI.function`
- `allfit.pred.oneK`

## Key findings
- The nonparametric approach produces risk-neutral densities consistent with common market assumptions.  
  > Very consistent with the common guess of the risk-neutral density shape
- The method outperforms cubic spline approaches in pricing variance swaps for most time-to-expiration ranges.  
  > Our approach shows lower prediction errors compared to cubic spline methods across multiple days to expiration
- The technique enables identifying mispriced options through confidence interval analysis.  
  > Able to recognize some options on the markets that are under or above estimated

## Applications
- variance swap pricing
- option mispricing detection
- derivative fair price estimation

## References cited
- Ait-Sahalia, Y. and Lo, A. W.: Nonparametric estimation of state-price densities implicit in financial asset prices. Journal of Finance, 53(2):499-547, April 1998.
- Bakshi, G., Kapadia, N., and Madan, D.: Stock return characteristics, skew laws, and the differential pricing of individual equity options. The Review of Financial Studies, 16:101-143, 2003.
- Carr, P., Lee, R., and Wu, L.: Variance swaps on time-changed lévy processes. Finance Stoch, 16:335-355, 2012.
- Ghysels, E. and Wang, F.: Moment-implied densities: Properties and applications. Journal of Business & Economic Statistics, 32(1):88-111, January 2014.

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Nonparametric Estimation of State‐Price Densities Implicit in Financial Asset Prices. Yacine Aït‐Sahalia, Andrew W. Lo (1998), *The Journal of Finance*. <https://doi.org/10.1111/0022-1082.215228>
- Stock Return Characteristics, Skew Laws, and the Differential Pricing of Individual Equity Options. Gurdip Bakshi, Nikunj Kapadia, Dilip Madan (2003), *Review of Financial Studies*. <https://doi.org/10.1093/rfs/16.1.0101> (free copy: <https://doi.org/10.2139/ssrn.282451>)
- Variance swaps on time-changed Lévy processes. Peter Carr, Roger Lee, Liuren Wu (2011), *Finance and Stochastics*. <https://doi.org/10.1007/s00780-011-0157-9>
- Moment-Implied Densities: Properties and Applications. Eric Ghysels, Fangfang Wang (2014), *Journal of Business & Economic Statistics*. <https://doi.org/10.1080/07350015.2013.847842>

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/shuang_zhou.md`](../wiki/speakers/shuang_zhou.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__shuang_zhou&talk=2017__shuang_zhou).

