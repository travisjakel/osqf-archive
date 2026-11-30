# wiki_index_exclude.R -- sections kept OUT of the search index (the `chunks`
# table of embeddings/notes.duckdb).
#
#   source("R/wiki_index_exclude.R")
#   ...in the chunk loop:   if (wiki_index_excluded(ch$section)) next
#   ...after `existing`:    n <- wiki_index_drop_excluded(con)
#
# WHY. These sections hold navigation or tags, never a statement: wikilinks
# ("See also"), file paths and URLs ("Source"), keyword lists ("Category",
# "Method family", "Related methods"). They took search slots without ever being
# the relevant passage.
#
# "Topics" is NOT on this list. For "find that talk" search the tag list IS the
# signal: on this archive's known-item eval (scripts eval_known_item.R, 25
# queries, talk-level MRR) dropping Topics took nomic 0.729 -> 0.559, and the
# gold talk's best chunk had been its Topics chunk in 15 of 24.
#
# KEPT on purpose: lists that NAME things a question can ask for -- "Code &
# tools", "Datasets used", "References cited". Measure on more than one question
# type (content AND known-item) before adding a name here.
#
# WIKI_INDEX_EXCLUDE=none switches the drop off for one run (A/B or rollback);
# the sections then come back on the next build as new chunk ids.
#
# Public copy of a helper the maintainer shares across several archives. The
# code below the header is kept identical to the shared file by the export.

WIKI_INDEX_EXCLUDE_SECTIONS <- c("See also", "Source", "Category",
                                 "Method family", "Related methods")

wiki_index_exclude_sections <- function() {
  if (identical(tolower(Sys.getenv("WIKI_INDEX_EXCLUDE", "")), "none")) character()
  else WIKI_INDEX_EXCLUDE_SECTIONS
}

wiki_index_excluded <- function(section) section %in% wiki_index_exclude_sections()

#' Delete excluded sections from a store's `chunks` table. An explicit,
#' section-named DELETE, deliberately NOT routed through a build script's stale
#' orphan cleanup: these are a third of most stores and would trip that
#' cleanup's ">40% looks stale -> skip" guard, which exists for a partial notes/
#' directory and must stay meaningful.
#' @param con a READ-WRITE DBI connection to notes.duckdb (vss loaded, HNSW
#'   persistence enabled, as every build script's connection already is)
#' @return number of rows deleted
wiki_index_drop_excluded <- function(con) {
  secs <- wiki_index_exclude_sections()
  if (!length(secs)) return(0L)
  n <- DBI::dbExecute(con, sprintf("DELETE FROM chunks WHERE section IN (%s)",
                                   paste(sprintf("'%s'", gsub("'", "''", secs)), collapse = ",")))
  if (n > 0L) wiki_index_rebuild_hnsw(con)
  n
}

#' Drop and recreate every index on `chunks` from its own stored definition.
#' A DELETE leaves the deleted rows' entries in a vss HNSW index, and
#' `PRAGMA hnsw_compact_index` does NOT clear them: an index-served top-20 query
#' returned fewer than 20 rows after delete + compact, and 20 only after a
#' rebuild.
wiki_index_rebuild_hnsw <- function(con) {
  idx <- DBI::dbGetQuery(con, "SELECT index_name, sql FROM duckdb_indexes() WHERE table_name = 'chunks'")
  for (i in seq_len(nrow(idx))) {
    DBI::dbExecute(con, sprintf('DROP INDEX "%s"', idx$index_name[i]))
    DBI::dbExecute(con, idx$sql[i])
  }
  invisible(nrow(idx))
}
