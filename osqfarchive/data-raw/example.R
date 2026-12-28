# Builds inst/extdata/example.duckdb: a dozen talks of a full database, for examples and tests.
#
#   Rscript data-raw/example.R <notes.duckdb>
#
# Every table keeps its columns. The embedding vectors are left empty (they are most of the
# file), counts in about_info are set to what is there, and the keyword index is built anew by
# DuckDB's own fts extension, exactly as the full database's is.
library(DBI)
full <- commandArgs(trailingOnly = TRUE)[1]
stopifnot(!is.na(full), file.exists(full))
out <- file.path("inst", "extdata", "example.duckdb")
unlink(out)

talks <- c("2018__kris_boudt", "2019__kris_boudt", "2017__david_ardia", "2018__david_ardia", "2017__leopoldo_catania",
           "2017__keven_bluteau", "2018__r_douglas_martin", "2014__ross_bennett", "2015__ross_bennett",
           "2016__bernhard_pfaff", "2023__brian_peterson", "2009__dale_rosenthal", "2024__dale_rosenthal")

con <- dbConnect(duckdb::duckdb())
q <- function(...) dbExecute(con, sprintf(...))
q("INSTALL fts"); q("LOAD fts")
q("ATTACH '%s' AS f (READ_ONLY)", normalizePath(full, winslash = "/"))
q("ATTACH '%s' AS e (BLOCK_SIZE 16384)", out)       # small blocks for a small file
inside <- paste0("'", talks, "'", collapse = ", ")
stopifnot(dbGetQuery(con, sprintf("SELECT count(*) n FROM f.talks WHERE slug IN (%s)", inside))$n == length(talks))
ddl <- dbGetQuery(con, "SELECT table_name, sql FROM duckdb_tables() WHERE database_name = 'f' AND schema_name = 'main'")
q("USE e")
for (i in seq_len(nrow(ddl))) dbExecute(con, ddl$sql[i])
for (t in c("talks", "notes", "talk_tags", "paper_links")) q("INSERT INTO e.%1$s SELECT * FROM f.%1$s WHERE slug IN (%2$s)", t, inside)
q("INSERT INTO e.chunks SELECT * REPLACE (NULL AS embedding) FROM f.chunks WHERE slug IN (%s)", inside)
q("INSERT INTO e.related_talks SELECT * FROM f.related_talks WHERE slug IN (%1$s) AND related_slug IN (%1$s)", inside)
q("INSERT INTO e.experts SELECT * FROM f.experts WHERE speaker_slug IN (SELECT speaker_slug FROM e.talks)
   AND (entity LIKE 'topics/%%' OR entity LIKE 'tag/%%') AND replace(replace(entity, 'topics/', ''), 'tag/', '') IN (SELECT tag_value FROM e.talk_tags)")
q("INSERT INTO e.about_info SELECT * FROM f.about_info")
q("UPDATE e.about_info SET value = 'osqf-archive, the example that comes with the R package' WHERE key = 'product'")
q("UPDATE e.about_info SET value = '%d talks from the full archive' WHERE key = 'coverage'", length(talks))
for (k in list(c("n_talks_manifest", "talks"), c("n_notes", "notes"), c("n_chunks", "chunks"), c("n_paper_chunks", "paper_chunks"),
               c("n_tags", "talk_tags"), c("n_related", "related_talks"), c("n_experts", "experts")))
  q("UPDATE e.about_info SET value = (SELECT CAST(count(*) AS VARCHAR) FROM e.%s) WHERE key = '%s'", k[2], k[1])
q("PRAGMA create_fts_index('chunks', 'chunk_id', 'text', 'section', overwrite = 1)")
q("CHECKPOINT e")
print(dbGetQuery(con, "SELECT table_name, estimated_size FROM duckdb_tables() WHERE database_name = 'e' AND schema_name = 'main' ORDER BY 1"))
q("USE memory"); q("DETACH e"); q("DETACH f")
dbDisconnect(con, shutdown = TRUE)
cat(out, round(file.size(out) / 1024), "KB\n")
