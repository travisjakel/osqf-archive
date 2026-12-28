---
type: Talk
title: Constructing US Employment Google Search Index by Applying Principal Component Analysis
description: This talk demonstrates how Principal Component Analysis is applied to construct a US employment Google search index using alternative data.
timestamp: "2026-12-28T00:00:00Z"
year: 2016
date: ~
speaker: Sile Li
speaker_slug: sile_li
talk_type: Lightning
time_slot: "16:00 - 16:18"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/SileLi.pdf"
file_local: "./_cache/files/2016/2016__sile_li.pdf"
slug: 2016__sile_li
status: archived
tags: [osqf, 2016, sile_li, principal_component_analysis, principal_component_analysis_pca]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Constructing US Employment Google Search Index by Applying Principal Component Analysis

_2016 · Sile Li (Eagle Alpha)_

**Headline:** This talk demonstrates how Principal Component Analysis is applied to construct a US employment Google search index using alternative data.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2016/talk/SileLi.pdf>
- Local: `./_cache/files/2016/2016__sile_li.pdf`
- Talk type: Lightning
- Time slot: 16:00 - 16:18

## Topics
- Principal Component Analysis
- Google search indices
- alternative data
- economic indicators
- employment data

## Methods
- Principal Component Analysis (PCA)
- Bayesian variable selection (BMA, BSTS packages)
- data processing (gtrendsR, zoo, robustHD, seas packages)

## Datasets used
- Google Trends
- Google Correlate

## Code & tools
- `BMA`
- `BSTS`
- `gtrendsR`
- `zoo`
- `robustHD`
- `seas`
- `prcomp`

## Key findings
- PCA is used to create a composite index from multiple search terms  
  > Create index from top principal component(s)
- Bayesian methods are applied for term selection and filtering  
  > Filtering via correlation, Bayesian variable selection, term loading in PCA analysis
- Time series processing includes seasonal adjustment and outlier removal  
  > Convert time frequency, remove outliners, winsorize, and seasonal adjustment

## Applications
- economic indicator construction
- alternative data analysis
- financial forecasting

## References cited
- Choi & Varian (2012)
- Da et al. (2011)
- Dong & Bollen (2015)
- Ettredge et al. (2005)
- Hakkio & Keeton (2009)
- McLaren & Shanbhogue (2011)
- Nardo et al. (2008)
- Scott & Varian (2014)
- Vosen & Schmidt (2009)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Predicting the Present with Google Trends. Hyunyoung Choi, Hal Varian (2012), *Economic Record*. <https://doi.org/10.1111/j.1475-4932.2012.00809.x> (free copy: <https://doi.org/10.2139/ssrn.1659302>)
- Computational Models of Consumer Confidence from Large-Scale Online Attention Data: Crowd-Sourcing Econometrics. Xianlei Dong, Johan Bollen (2015), *PLOS ONE*. <https://doi.org/10.1371/journal.pone.0120039> (free copy: <https://journals.plos.org/plosone/article/file?id=10.1371/journal.pone.0120039&type=printable>)
- Using Internet Search Data as Economic Indicators. Nick McLaren, Rachana Shanbhogue (2011). <https://doi.org/10.2139/ssrn.1865276>
- Bayesian Variable Selection for Nowcasting Economic Time Series. Steven Scott, Hal Varian (2013). <https://doi.org/10.3386/w19567>
- Forecasting Private Consumption: Survey-Based Indicators vs. Google Trends. Torsten Schmidt, Simeon Vosen (2009). <https://doi.org/10.2139/ssrn.1514369>
- The Sum of All FEARS: Investor Sentiment and Asset Prices. Zhi Da, Joseph Engelberg, Pengjie Gao (2009). <https://doi.org/10.2139/ssrn.1509162>
- Using web-based search data to predict macroeconomic statistics. Michael Ettredge, John Gerdes, Gilbert Karuga (2005), *Communications of the ACM*. <https://doi.org/10.1145/1096000.1096010>
- Handbook on Constructing Composite Indicators: Methodology and User Guide. Oecd, European Union, Joint Research Centre - European Commission (2008). <https://doi.org/10.1787/9789264043466-en>

## See also
- [`years/2016.md`](../wiki/years/2016.md)
- [`speakers/sile_li.md`](../wiki/speakers/sile_li.md)
- [`topics/principal_component_analysis.md`](../wiki/topics/principal_component_analysis.md)
- [`methods/principal_component_analysis_pca.md`](../wiki/methods/principal_component_analysis_pca.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202016__sile_li&talk=2016__sile_li).

