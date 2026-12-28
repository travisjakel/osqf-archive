# Checking arguments, building filters, and how a result prints.

one_string <- function(x, what) {
  if (!is.character(x) || length(x) != 1L || is.na(x) || !nzchar(trimws(x)))
    stop("`", what, "` must be one non-empty character string.", call. = FALSE)
  trimws(x)
}

whole <- function(x, what) {
  if (!is.numeric(x) || length(x) != 1L || is.na(x) || x < 1 || x != round(x) || x > .Machine$integer.max)
    stop("`", what, "` must be one whole number of 1 or more.", call. = FALSE)
  as.integer(x)
}

# "Portfolio Optimization" and "portfolio-optimization" are both portfolio_optimization
slugify <- function(x) gsub("^_+|_+$", "", gsub("[^a-z0-9]+", "_", tolower(x)))

marks <- function(x) paste(rep("?", length(x)), collapse = ", ")

# the WHERE clauses for a table whose alias is `c` and that has slug, year, speaker, speaker_slug
talk_filter <- function(year, speaker, topic) {
  sql <- character(); params <- list()
  if (!is.null(year)) {
    if (!is.numeric(year) || !length(year) || anyNA(year) || any(year != round(year)))
      stop("`year` must be NULL or whole numbers, for example 2019 or 2017:2019.", call. = FALSE)
    sql <- c(sql, paste0("c.year IN (", marks(year), ")")); params <- c(params, as.list(as.integer(year)))
  }
  if (!identical(speaker, "")) {
    speaker <- one_string(speaker, "speaker")
    sql <- c(sql, "(c.speaker_slug = ? OR contains(lower(c.speaker), ?))")
    params <- c(params, list(slugify(speaker), tolower(speaker)))
  }
  if (!identical(topic, "")) {
    sql <- c(sql, "c.slug IN (SELECT slug FROM talk_tags WHERE tag_value = ?)")
    params <- c(params, list(slugify(one_string(topic, "topic"))))
  }
  list(sql = if (length(sql)) paste0(" AND ", paste(sql, collapse = " AND ")) else "", params = params)
}

# the query's words as the index holds them: the file's own word splitter, then Porter's stemmer
stems <- function(con, query) {
  w <- DBI::dbGetQuery(con, "SELECT DISTINCT unnest(fts_main_chunks.tokenize(?)) AS w", params = list(query))$w
  w <- w[!is.na(w) & nzchar(w)]
  if (length(w)) unique(SnowballC::wordStem(w, language = "porter")) else character()
}

no_such_talk <- function(con, slug) {
  all <- DBI::dbGetQuery(con, "SELECT slug, title FROM talks WHERE title <> ''")$slug
  key <- sub("^[0-9]{4}_+", "", slugify(slug))
  far <- utils::adist(tolower(slug), all)[1L, ]
  near <- unique(c(if (nzchar(key)) all[grepl(key, all, fixed = TRUE)], all[order(far)][sort(far) <= 6]))
  stop("No talk is called \"", slug, "\".",
       if (length(near)) paste0(" Did you mean ", paste(utils::head(near, 4L), collapse = ", "), "?"), call. = FALSE)
}

# what DuckDB says about a mistake, without the parts that name its own functions
first_line <- function(e) {
  m <- conditionMessage(e)
  m <- sub("(?s)^.*?\\b((?:Parser|Binder|Catalog|Conversion|Invalid Input|Invalid|IO|Not implemented|Out of Range|Serialization)[A-Za-z ]* Error: )", "\\1", m, perl = TRUE)
  trimws(sub("\n(i|\\*|Context:|Error type:).*$", "", m))
}

# A result is an ordinary data frame; the extra class only changes how it prints. `aside` names
# columns that are there but not printed, because they are long.
as_table <- function(d, aside = character()) {
  attr(d, "aside") <- aside
  class(d) <- c("osqf_table", "data.frame")
  d
}

#' @export
print.osqf_table <- function(x, ..., n = 20L) {
  if (!nrow(x)) {
    cat("no rows\n")
    return(invisible(x))
  }
  aside <- intersect(attr(x, "aside"), names(x))
  y <- utils::head(as.data.frame(x), n)
  y <- y[setdiff(names(y), aside)]
  text <- vapply(y, is.character, NA)
  y[text] <- lapply(y[text], function(v) {
    v <- gsub("[[:space:]]+", " ", v)
    ifelse(!is.na(v) & nchar(v) > 60L, paste0(substr(v, 1L, 57L), "..."), v)
  })
  print(y, right = FALSE, row.names = FALSE)
  if (nrow(x) > n) cat("... ", nrow(x) - n, " more rows\n", sep = "")
  if (length(aside)) cat("also in the table: ", paste(aside, collapse = ", "), "\n", sep = "")
  invisible(x)
}

#' @export
as.data.frame.osqf_table <- function(x, ...) {
  attr(x, "aside") <- NULL
  class(x) <- "data.frame"
  x
}
