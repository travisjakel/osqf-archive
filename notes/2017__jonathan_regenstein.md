---
type: Talk
title: "Reproducible Finance with R: A Global ETF Map"
description: Creating an interactive global ETF map using R with Shiny and Leaflet for reproducible finance analysis.
timestamp: "2026-12-28T00:00:00Z"
year: 2017
date: ~
speaker: Jonathan Regenstein
speaker_slug: jonathan_regenstein
talk_type: Talk
time_slot: "13:55 - 14:15"
file_format: html
file_url: "https://web.archive.org/web/20170606001117/http://past.rinfinance.com/agenda/2017/talk/JonathonRegenstein.html"
file_local: "./_cache/files/2017/2017__jonathan_regenstein.html"
slug: 2017__jonathan_regenstein
status: archived
tags: [osqf, 2017, jonathan_regenstein]
generated: { by: process:osqf_wiki/scripts/04_render_pages.R, at: 2026-12-28T23:02:31Z }
verified:
  - by: machine:dream
    at: 2026-11-10T16:56:14Z
    checked: [links]
---

# Reproducible Finance with R: A Global ETF Map

_2017 · Jonathan Regenstein_

**Headline:** Creating an interactive global ETF map using R with Shiny and Leaflet for reproducible finance analysis.

## Source
- File format: `html`
- URL: <https://web.archive.org/web/20170606001117/http://past.rinfinance.com/agenda/2017/talk/JonathonRegenstein.html>
- Local: `./_cache/files/2017/2017__jonathan_regenstein.html`
- Talk type: Talk
- Time slot: 13:55 - 14:15

## Topics
- Reproducible Finance
- ETF Mapping
- Interactive Data Visualization
- Geospatial Analysis

## Methods
- Shiny App Development
- Leaflet for Interactive Maps
- Data Wrangling with R
- Geospatial Data Merging

## Datasets used
- etf_ticker_country (constructed data frame with tickers, country names, and YTD returns)

## Code & tools
- `quantmod`
- `purrr`
- `rnaturalearth`
- `sf`
- `leaflet`
- `flexdashboard`
- `shiny`

## Key findings
- The Shiny app uses Leaflet to visualize ETF performance by country with color-coded GDP and YTD returns.  
  > leaflet(world_etf) %>% addProviderTiles("CartoDB.Positron") %>% addPolygons(...)
- ETF data is merged with geospatial country data from rnaturalearth for visualization.  
  > world_etf <- merge(world, etf_ticker_country, by = "name")
- User interaction selects ETF tickers, which are then fetched via quantmod and displayed with dygraphs.  
  > etf <- getSymbols(as.character(clickedCountry()), auto.assign = FALSE)

## Applications
- Interactive Financial Data Visualization
- Reproducible Research in Finance
- Geospatial ETF Analysis

## References cited
*(none extracted)*

## See also
- [`years/2017.md`](../wiki/years/2017.md)
- [`speakers/jonathan_regenstein.md`](../wiki/speakers/jonathan_regenstein.md)

---
*Extraction: model=qwen3:14b, evidence_quote pass rate=100% (3/3)*

Something wrong or missing on this page? [Tell us](https://github.com/travisjakel/osqf-archive/issues/new?template=correction.yml&title=Correction%3A%202017__jonathan_regenstein&talk=2017__jonathan_regenstein).

