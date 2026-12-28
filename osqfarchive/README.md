# osqfarchive

The talks of R/Finance and osQF, 2009 to 2025, as data, from R. The archive is one
DuckDB file. Download it once and everything here works offline, with no
language model and no server.

## Install

```r
# install.packages("pak")
pak::pak("travisjakel/osqf-archive/osqfarchive")

library(osqfarchive)
osqf_download()       # once, about 35 MB
```

To look around first, a small database with 13 talks comes with the package:
`options(osqfarchive.db = osqf_example())`.

## Use

```r
osqf_search("regime switching volatility", k = 4)
#>  slug                year speaker       title                                                        section score
#>  2013__kris_boudt    2013 Kris Boudt    Regime Switches in Volatility and Correlation of Financia... Card    6.847
#>  2009__yohan_chalabi 2009 Yohan Chalabi Econometrics and Practice: Mind the Gap                      Topics  6.142
#>  2013__kris_boudt    2013 Kris Boudt    Regime Switches in Volatility and Correlation of Financia... Topics  5.993
#>  2010__wang          2010 Wang          Strategic Asset Allocation using Markov Switching            Topics  5.070
#> also in the table: snippet, file_url

cat(osqf_talk("2013__kris_boudt")$note)     # the notes on one talk
```

| function | what it gives |
|---|---|
| `osqf_search(query, k, year, speaker, topic)` | the pieces of the archive that match a query best |
| `osqf_talk(slug)` | one talk: who, when, a link to the slides, tags, the notes |
| `osqf_related(slug)` | talks that share its rarer topics and speakers |
| `osqf_experts(topic)` | who has presented most on a topic |
| `osqf_browse(year, speaker)` | the programme, talks without slides included |
| `osqf_sql(sql)` | any question SQL can ask |

Every result is a data frame. The names, arguments and columns are the ones of
the archive's online console, so a line written there runs here; only its column
`in_lab` is missing.

Search goes by words, not by meaning: "volatilities" finds "volatility", but
not a talk that only ever says "variance".

## Build on it

`osqf_sql()` reaches all of it. Which packages do the talks name?

```r
osqf_sql("
  SELECT package, count(DISTINCT slug) AS talks, min(year) AS first, max(year) AS last
  FROM (SELECT slug, year, unnest(regexp_extract_all(text, '`([^`]+)`', 1)) AS package
        FROM chunks WHERE section = 'Code & tools')
  GROUP BY package ORDER BY talks DESC, package LIMIT 5")
#>  package              talks first last
#>  xts                  36    2009  2023
#>  Rcpp                 32    2009  2025
#>  quantmod             32    2009  2025
#>  PerformanceAnalytics 30    2010  2025
#>  data.table           25    2009  2025
```

`osqf_connection()` is the DBI connection itself, for dbplyr or many queries in
a row. `osqf_sql("SHOW TABLES")` lists the tables, `?osqf_sql` says what is in
them.

## Good to know

- A language model wrote the notes from each talk's slides. Check what matters
  against the slides; `file_url` leads to them.
- The papers a talk cites are part of the archive, so a paper's title finds the
  talks that cite it. They were matched automatically, and about 1 in 10 is wrong.
- Something wrong? [CONTRIBUTING.md](../CONTRIBUTING.md) says how to put it right.
- The code is under the Apache License 2.0, the notes under CC BY 4.0. Quotations
  and slides stay with the speakers: when you rely on what a talk says, cite the
  talk. `citation("osqfarchive")` cites the archive.
- An independent project, not affiliated with the conference.
