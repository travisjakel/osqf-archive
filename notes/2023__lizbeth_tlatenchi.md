---
type: Talk
title: "Emerging Markets: The Relationship Between Corruption and Governance Practices"
description: Examines relationships between corruption types and governance in emerging markets using WGI and V-Dem datasets
timestamp: "2026-12-28T00:00:00Z"
year: 2023
date: ~
speaker: Lizbeth Tlatenchi
speaker_slug: lizbeth_tlatenchi
talk_type: Talk
time_slot: "15:00 - 15:20"
file_format: pptx
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/LizbethTlatenchi.pptx"
file_local: "./_cache/files/2023/2023__lizbeth_tlatenchi.pptx"
slug: 2023__lizbeth_tlatenchi
status: archived
tags: [osqf, 2023, lizbeth_tlatenchi, lasso_regression]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Emerging Markets: The Relationship Between Corruption and Governance Practices

_2023 · Lizbeth Tlatenchi_

**Headline:** Examines relationships between corruption types and governance in emerging markets using WGI and V-Dem datasets

## Source
- File format: `pptx`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2023/LizbethTlatenchi.pptx>
- Local: `./_cache/files/2023/2023__lizbeth_tlatenchi.pptx`
- Talk type: Talk
- Time slot: 15:00 - 15:20

## Topics
- corruption in emerging markets
- governance practices
- statistical modeling
- data merging techniques
- policy implications

## Methods
- Lasso Regression
- dataset merging (WGI-V-Dem)
- correlation analysis

## Datasets used
- Worldwide Governance Indicators (WGI) 2011-2022
- Varieties of Democracy (V-Dem) 1789-2021

## Code & tools
- `glmnet`
- `zoo`
- `devtools`
- `vdemdata`
- `stargazer`
- `readxl`
- `kableExtra`

## Key findings
- Judicial corruption decision, political corruption index, and public sector corruption index showed strongest correlation with control of corruption  
  > Top performing variables from lasso model: Judicial corruption decision, Political Corruption Index, Public Sector Corruption Index
- Lasso regression identified three key corruption variables explaining governance outcomes  
  > Lasso Regression on corresponding years & ISO3 codes between both datasets
- Media and regime corruption variables had weaker correlations with control of corruption  
  > Media Corruption, Public Sector Corruption, Political Corruption * Would be the variables that have a high impact on the Control of Corruption variable

## Applications
- policy design for corruption mitigation
- governance reform strategies

## References cited
- Goldsmith (1999)
- Peyton (2012)
- Maria (2008)
- Coppedge et al. (2020)
- Kaufmann et al. (2010)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- Slapping the Grasping Hand. Arthur A. Goldsmith (1999), *The American Journal of Economics and Sociology*. <https://doi.org/10.1111/j.1536-7150.1999.tb03398.x>
- Measurements and markets: deconstructing the corruption perception index. William De Maria (2008), *International Journal of Public Sector Management*. <https://doi.org/10.1108/09513550810904569>
- Corruption in Emerging and Developing Economies: Evidence from a Pooled Cross-Section. Kyle Peyton, Ariel R. Belasen (2012), *Emerging Markets Finance and Trade*. <https://doi.org/10.2753/ree1540-496x480202>
- tmap: Thematic Maps in R. Martijn Tennekes (2018), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v084.i06>
- zoo: S3 Infrastructure for Regular and Irregular Time Series. Achim Zeileis, Gabor Grothendieck (2005), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v014.i06>
- Economic Freedom, Material Wellbeing, and the Good Capitalist Governance Index. Morris Altman (2013), *Journal of Economic Issues*. <https://doi.org/10.2753/jei0021-3624470111>
- Environmental, Social and Governance (ESG) Scores and Financial Performance of Multilatinas: Moderating Effects of Geographic International Diversification and Financial Slack. Eduardo Duque-Grisales, Javier Aguilera-Caracuel (2019), *Journal of Business Ethics*. <https://doi.org/10.1007/s10551-019-04177-w> (free copy: <https://digibug.ugr.es/bitstream/10481/89820/4/JBE%202021%20PROOFS.pdf>)
- Corruption, governance, investment and growth in emerging markets. Stephen S. Everhart, Jorge Martinez- Vazquez, Robert M. McNab (2009), *Applied Economics*. <https://doi.org/10.1080/00036840701439363>
- Corporate governance, life cycle, and payout precommitment: An emerging market study. Thomas Flavin, Abhinav Goyal, Thomas O'Connor (2021), *Journal of Financial Research*. <https://doi.org/10.1111/jfir.12238> (free copy: <https://onlinelibrary.wiley.com/doi/pdfdirect/10.1111/jfir.12238>)
- Corruption and Its Effects on FDI: Analysing the Interaction Between the Corruption Levels of the Home and Host Countries and Its Effects at the Decision-Making Level. Jose Godinez, Ling Liu (2016), *Journal of Business Ethics*. <https://doi.org/10.1007/s10551-016-3380-7> (free copy: <https://www.research.ed.ac.uk/en/publications/880984d3-498f-4950-aadd-2e4c86fc7e25>)
- Corruption, debt financing and corporate ownership. Tesfaye T. Lemma (2015), *Journal of Economic Studies*. <https://doi.org/10.1108/jes-02-2013-0029> (free copy: <https://papers.ssrn.com/sol3/papers.cfm?abstract_id=2193586>)
- Greedy State? The Effect of the Government Shareholder on the Dividend Payout Ratio and Smoothing Levels. (2017), *International Journal of Contemporary Management*. <https://doi.org/10.4467/24498939ijcm.17.041.8264> (free copy: <http://www.ejournals.eu/pliki/art/11325/>)
- Transnational Governance in Global Finance: The Principles for Stable Capital Flows and Fair Debt Restructuring in Emerging Markets1. Raymond Ritter (2010), *International Studies Perspectives*. <https://doi.org/10.1111/j.1528-3585.2010.00405.x> (free copy: <https://www.econstor.eu/bitstream/10419/154556/1/ecbop103.pdf>)
- corrplot: Visualization of a Correlation Matrix. Taiyun Wei, Viliam Simko (2010), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.corrplot> (free copy: <https://cran.r-project.org/web/packages/corrplot/corrplot.pdf>)
- Monetary Intelligence and Behavioral Economics: The Enron Effect—Love of Money, Corporate Ethical Values, Corruption Perceptions Index (CPI), and Dishonesty Across 31 Geopolitical Entities. Thomas Li-Ping Tang, Toto Sutarso, Mahfooz A. Ansari et al. (2016), *Journal of Business Ethics*. <https://doi.org/10.1007/s10551-015-2942-4> (free copy: <https://hdl.handle.net/20.500.12440/4256>)
- Does ESG Screening Enhance or Destroy Stock Portfolio Value? Evidence from China. Zhihao Wang, Kezhi Liao, Yu Zhang (2021), *Emerging Markets Finance and Trade*. <https://doi.org/10.1080/1540496x.2021.2014317>

## See also
- [`years/2023.md`](../wiki/years/2023.md)
- [`speakers/lizbeth_tlatenchi.md`](../wiki/speakers/lizbeth_tlatenchi.md)
- [`methods/lasso_regression.md`](../wiki/methods/lasso_regression.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=67% (2/3), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202023__lizbeth_tlatenchi&talk=2023__lizbeth_tlatenchi).

