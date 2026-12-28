---
type: Talk
title: Distributed Text Mining with tm
description: "The talk presents distributed text mining techniques using R's tm package, leveraging Hadoop for scalability."
timestamp: "2026-12-28T00:00:00Z"
year: 2010
date: ~
speaker: Theussl
speaker_slug: theussl
talk_type: Talk
time_slot: "10:00 - 10:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Theussl%2BFeinerer%2BHornik.pdf"
file_local: "./_cache/files/2010/2010__theussl.pdf"
slug: 2010__theussl
status: archived
tags: [osqf, 2010, theussl, text_mining]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Distributed Text Mining with tm

_2010 · Theussl (WU Vienna, Technische Universitaet Wien)_

**Headline:** The talk presents distributed text mining techniques using R's tm package, leveraging Hadoop for scalability.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2010/Theussl%2BFeinerer%2BHornik.pdf>
- Local: `./_cache/files/2010/2010__theussl.pdf`
- Talk type: Talk
- Time slot: 10:00 - 10:30

## Topics
- text mining
- distributed computing
- R programming
- Hadoop
- sentiment analysis

## Methods
- tm_map()
- stemDocument()
- Hadoop
- MapReduce
- Hive

## Datasets used
- Reuters-21578
- NSF Research Award Abstracts
- RCV1
- New York Times Annotated Corpus (NYT)

## Code & tools
- `tm`
- `tm.plugin.dc`
- `slam`
- `Hadoop`
- `Hive`

## Key findings
- Distributed text mining reduces memory usage by 99% compared to local processing  
  > print(object.size(dc), units = "Mb")
0.6 Mb
- Hadoop enables parallel processing of text transformations  
  > Parallelization of transformations via tm_map()
- TF-IDF weighting improves term relevance in document-term matrices  
  > tf -idfi,j = tfi,j × idfi
- Sentiment analysis can be performed on news data using General Inquirer tags  
  > Compute sentiment scores based on e.g., daily news

## Applications
- sentiment analysis
- time series construction from news data

## References cited
- Scharl and Weichselbraun (2008)
- Dean and Ghemawat (2004)
- Hornik et al. (2010)

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- An Automated Approach to Investigating the Online Media Coverage of U.S. Presidential Elections. Arno Scharl, Albert Weichselbraun (2008), *Journal of Information Technology & Politics*. <https://doi.org/10.1080/19331680802149582> (free copy: <https://eprints.weblyzard.com/7/4/JITP-2008.pdf>)
- Text Mining Infrastructure in R. Ingo Feinerer, Kurt Hornik, David Meyer (2008), *Journal of Statistical Software*. <https://doi.org/10.18637/jss.v025.i05>
- slam: Sparse Lightweight Arrays and Matrices. Kurt Hornik, David Meyer, Christian Buchta (2009), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.slam> (free copy: <https://cran.r-project.org/web/packages/slam/slam.pdf>)
- An algorithm for suffix stripping. M.F. Porter (1980), *Program*. <https://doi.org/10.1108/eb046814>
- The Google file system. Sanjay Ghemawat, Howard Gobioff, Shun-Tak Leung (2003), *ACM SIGOPS Operating Systems Review*. <https://doi.org/10.1145/1165389.945450>

## See also
- [`years/2010.md`](../wiki/years/2010.md)
- [`speakers/theussl.md`](../wiki/speakers/theussl.md)
- [`topics/text_mining.md`](../wiki/topics/text_mining.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (4/4)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202010__theussl&talk=2010__theussl).

