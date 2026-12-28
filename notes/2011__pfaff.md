---
type: Talk
title: "Interfacing NEOS from R: The rneos Package"
description: "The R package rneos provides an XML-RPC client-side API to interface with the NEOS optimization server, enabling remote solving of mathematical programs."
timestamp: "2026-12-28T00:00:00Z"
year: 2011
date: ~
speaker: Pfaff
speaker_slug: pfaff
talk_type: Talk
time_slot: "16:10 - 16:30"
file_format: pdf
file_url: "https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/BernhardPfaff.pdf"
file_local: "./_cache/files/2011/2011__pfaff.pdf"
slug: 2011__pfaff
status: archived
tags: [osqf, 2011, pfaff]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T19:25:12Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Interfacing NEOS from R: The rneos Package

_2011 · Pfaff (Invesco Asset Management Deutschland GmbH, Frankfurt am Main)_

**Headline:** The R package rneos provides an XML-RPC client-side API to interface with the NEOS optimization server, enabling remote solving of mathematical programs.

## Source
- File format: `pdf`
- URL: <https://rinfinance.s3.amazonaws.com/past.rinfinance.com/agenda/2011/BernhardPfaff.pdf>
- Local: `./_cache/files/2011/2011__pfaff.pdf`
- Talk type: Talk
- Time slot: 16:10 - 16:30

## Topics
- optimization
- R package
- NEOS server
- API implementation

## Methods
- XML-RPC client-side API
- S4 classes and methods

## Datasets used
*(none extracted)*

## Code & tools
- `XMLRPC`
- `RCurl`
- `XML`
- `rneos`

## Key findings
- rneos implements an XML-RPC client for NEOS with S4 classes  
  > • Implementation of XML-RPC client-side API
• Employs S4 classes and methods (NAMESPACE)
- NEOS supports 15+ optimization problem categories  
  > Bound Constrained Optimization
Combinatorial Optimization and Integer Programming
... 
Unconstrained Optimization
- Example workflow demonstrates two-stage stochastic programming  
  > Workflow: Two-Stage in GMS
$TITLE Stochastic Two-stage program
* TwoStageStochastic.gms: Stochastic Two-stage program.
- API functions are prefixed with 'N'  
  > Nota bene: API functions are prefixed with 'N', hence Nfoo() designates the API function foo.

## Applications
- remote optimization problem solving
- stochastic programming

## References cited
- Czyzyk, J., M. Mesnier, and J. Moré (1998). The neos server.
- Dolan, E. (2001). The neos server 4.0 administrative guide.
- Gropp, W. and J. Moré (1997). Optimization Environments and the NEOS Server.
- Lang, D. (2010). RCurl, XML, XMLRPC R packages

## Papers the slides cite
*Each reference on the slides was looked up in Crossref and arXiv and matched by a fixed rule. On a checked sample about 9 in 10 matches were the paper the slide names; the check was a language model's reading, not a person's.*

- The NEOS Server. J. Czyzyk, M.P. Mesnier, J.J. More (1998), *IEEE Computational Science and Engineering*. <https://doi.org/10.1109/99.714603>
- NEOS server 4.0 administrative guide. E D Dolan (2001). <https://doi.org/10.2172/822567> (free copy: <https://arxiv.org/pdf/cs/0107034>)
- RCurl: General Network (HTTP/FTP/...) Client Interface for R. Duncan Temple Lang (2004), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.rcurl> (free copy: <https://cran.r-project.org/web/packages/RCurl/RCurl.pdf>)
- XML: Tools for Parsing and Generating XML Within R and S-Plus. Duncan Temple Lang (2000), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.xml> (free copy: <https://cran.r-project.org/web/packages/XML/XML.pdf>)
- rneos: XML-RPC Interface to NEOS. Bernhard Pfaff (2011), *CRAN: Contributed Packages*. <https://doi.org/10.32614/cran.package.rneos> (free copy: <https://cran.r-project.org/web/packages/rneos/rneos.pdf>)

## See also
- [`years/2011.md`](../wiki/years/2011.md)
- [`speakers/pfaff.md`](../wiki/speakers/pfaff.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (4/4), source=ocr(paddle)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202011__pfaff&talk=2011__pfaff).

