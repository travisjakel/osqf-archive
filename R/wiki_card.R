# wiki_card.R -- one header-only "Card" chunk per note.
#
#   source("R/wiki_card.R")
#   card <- wiki_card_text(lines)      # lines = readLines(<note>.md); "" = no card
#   ...in the build script, after chunk_by_h2():
#   if (nzchar(card)) chunks <- c(chunks, list(list(section = "Card", text = card)))
#
# WHY. A note's content chunks are bare H2 sections, so a "find that talk"
# question has nothing naming the talk to match except the Topics list. One extra
# chunk holding just the note's title, people, venue, year and one-line
# description fixes that without touching the content chunks.
#
# A rebuild produces the identical text and text_hash and skips re-embedding.
# Changing the format changes every card's hash: the next build re-embeds them.
#
# Public copy of a helper the maintainer shares across several archives. The
# code below the header is kept identical to the shared file by the export.

.wiki_card_fields <- function(lines) {
  i <- which(trimws(lines) == "---")
  if (length(i) < 2L || i[1] != 1L) return(list())
  fm <- lines[(i[1] + 1L):(i[2] - 1L)]
  m <- regmatches(fm, regexec("^([A-Za-z_]+):[ \t]*(.*)$", fm))
  m <- m[lengths(m) == 3L]
  v <- vapply(m, `[`, "", 3L)
  v <- trimws(sub('^"(.*)"$', "\\1", trimws(v)))
  v <- gsub('\\\\"', '"', v)
  v[v %in% c("~", "null", "NA")] <- ""
  setNames(as.list(v), vapply(m, `[`, "", 2L))
}

.first <- function(f, keys) { for (k in keys) { x <- f[[k]] %||% ""; if (nzchar(x)) return(x) }; "" }

#' Card text for one note ("" when the note has no title and no description).
wiki_card_text <- function(lines) {
  f <- .wiki_card_fields(lines)
  title <- .first(f, "title"); desc <- .first(f, "description")
  if (!nzchar(title) && !nzchar(desc)) return("")
  people <- .first(f, c("speaker", "author", "authors"))
  au <- trimws(strsplit(people, ";", fixed = TRUE)[[1]])
  if (length(au) > 3L) people <- paste0(paste(au[1:3], collapse = "; "), " et al.")
  venue <- .first(f, c("venue", "event"))
  if (!nzchar(venue)) venue <- trimws(paste(f$body %||% "", f$task_force %||% ""))
  meta <- c(people, venue, .first(f, "year")); meta <- meta[nzchar(meta)]
  txt <- paste0(title, if (length(meta)) paste0(" (", paste(meta, collapse = ", "), ")") else "",
                if (nzchar(desc)) paste0(". ", desc) else "")
  trimws(txt)
}
