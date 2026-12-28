# everything here runs on the example database that comes with the package
local_example <- function(env = parent.frame()) {
  old <- options(osqfarchive.db = osqf_example())
  do.call(on.exit, list(bquote({ osqf_disconnect(); options(.(old)) }), add = TRUE), envir = env)
}

test_that("search ranks by the query's words and returns the documented columns", {
  local_example()
  r <- osqf_search("robust covariance", k = 5)
  expect_s3_class(r, "data.frame")
  expect_named(r, c("slug", "year", "speaker", "title", "section", "score", "snippet", "file_url"))
  expect_identical(r$slug[1], "2018__kris_boudt")
  expect_equal(nrow(r), 5L)
  expect_false(is.unsorted(rev(r$score)))
  expect_true(all(nchar(r$snippet) <= 400))
})

test_that("search finds a talk by a paper its slides cite", {
  local_example()
  r <- osqf_search("The Deflated Sharpe Ratio", k = 1)
  expect_identical(r$slug, "2023__brian_peterson")
  expect_match(r$section, "^Papers the slides cite")
})

test_that("search matches word stems, whatever the case, accents or punctuation", {
  local_example()
  a <- osqf_search("volatility models")
  expect_identical(osqf_search("VOLATILITIES, modelling!")$slug, a$slug)
  expect_identical(osqf_search("volatility   módels"), a)
})

test_that("search's filters narrow, alone and together", {
  local_example()
  expect_setequal(unique(osqf_search("garch", k = 50, year = 2017)$year), 2017)
  expect_setequal(unique(osqf_search("covariance", k = 50, year = 2018:2019)$year), c(2018, 2019))
  expect_setequal(unique(osqf_search("garch", k = 50, speaker = "Boudt")$speaker), "Kris Boudt")
  expect_identical(osqf_search("garch", speaker = "kris_boudt"), osqf_search("garch", speaker = "kris boudt"))
  tag <- osqf_sql("SELECT tag_value, count(*) AS n FROM talk_tags GROUP BY 1 ORDER BY 2 DESC, 1 LIMIT 1")$tag_value
  with_tag <- osqf_sql(sprintf("SELECT slug FROM talk_tags WHERE tag_value = '%s'", tag))$slug
  r <- osqf_search("portfolio risk model", k = 50, topic = gsub("_", " ", tag))
  expect_gt(nrow(r), 0)
  expect_true(all(r$slug %in% with_tag))
  expect_equal(nrow(osqf_search("garch", year = 1999)), 0L)
})

test_that("a query without usable words gives no rows, not an error", {
  local_example()
  expect_message(r <- osqf_search("2019 !!"), "no words")
  expect_equal(nrow(r), 0L)
  expect_equal(nrow(osqf_search("zzyzx")), 0L)
})

test_that("a query is data: quotes and SQL in it do nothing", {
  local_example()
  expect_silent(osqf_search("O'Neill \"; DROP TABLE talks; --"))
  expect_equal(nrow(osqf_browse(speaker = "x' OR '1'='1")), 0L)
  expect_equal(nrow(osqf_browse(speaker = "%")), 0L)
  expect_equal(osqf_sql("SELECT count(*) AS n FROM talks")$n, 13)
})

test_that("a talk comes with its note, readable from its first line", {
  local_example()
  d <- osqf_talk("2018__kris_boudt")
  expect_equal(nrow(d), 1L)
  expect_named(d, c("slug", "year", "speaker", "title", "talk_type", "file_url", "tags", "note"))
  expect_match(d$note, "^# The Minimum Regularized Covariance Determinant Estimator\n")
  expect_match(d$note, "## Key findings", fixed = TRUE)
  expect_no_match(d$note, "](../", fixed = TRUE)
  expect_match(osqf_talk("2018__david_ardia")$note, "No file was attached")
})

test_that("a wrong id is an error that names the right one", {
  local_example()
  expect_error(osqf_talk("2018__boudt"), "Did you mean 2018__kris_boudt")
  expect_error(osqf_related("kris boudt"), "2018__kris_boudt")
  expect_error(osqf_talk("xx"), "No talk is called")
})

test_that("related talks, experts and browse", {
  local_example()
  r <- osqf_related("2018__kris_boudt")
  expect_named(r, c("rank", "slug", "year", "speaker", "title", "lift", "file_url"))
  expect_false("2018__kris_boudt" %in% r$slug)
  expect_equal(nrow(osqf_related("2018__kris_boudt", k = 1)), 1L)
  e <- osqf_experts("Portfolio Optimization")
  expect_named(e, c("rank", "speaker", "speaker_slug", "score", "n_talks"))
  expect_gt(nrow(e), 0)
  expect_message(none <- osqf_experts("portfolio stuff"), "Close: .*portfolio optimization")
  expect_equal(nrow(none), 0L)
  b <- osqf_browse(year = 2018)
  expect_named(b, c("slug", "year", "speaker", "title", "talk_type", "file_ext", "file_url"))
  expect_true("2018__david_ardia" %in% b$slug && is.na(b$file_ext[b$slug == "2018__david_ardia"]))
  expect_equal(nrow(osqf_browse(limit = 3)), 3L)
  expect_false(is.unsorted(rev(osqf_browse()$year)))
})

test_that("SQL reads anything and writes nothing", {
  local_example()
  expect_equal(osqf_sql("SELECT 1 AS one")$one, 1)
  expect_true("title" %in% osqf_sql("DESCRIBE talks")$column_name)
  expect_false("embedding" %in% names(osqf_sql("SELECT * FROM chunks LIMIT 1")))
  expect_error(osqf_sql("SELECT nope FROM talks"), "^Binder Error: .*nope")
  expect_error(osqf_sql("SELEC 1"), "^Parser Error")
  expect_error(osqf_sql("DELETE FROM talks"), "read-only")
  expect_error(osqf_sql("CREATE TABLE x AS SELECT 1"), "read-only")
})

test_that("arguments are checked in words", {
  local_example()
  expect_error(osqf_search(""), "`query` must be one non-empty character string")
  expect_error(osqf_search(c("a", "b")), "`query`")
  expect_error(osqf_search("a", k = 0), "`k` must be one whole number")
  expect_error(osqf_search("a", k = 1.5), "`k`")
  expect_error(osqf_search("a", year = "2019"), "`year` must be NULL or whole numbers")
  expect_error(osqf_browse(limit = NA), "`limit`")
})

test_that("a result prints within the screen and stays a data frame", {
  local_example()
  r <- osqf_search("portfolio", k = 30)
  out <- capture.output(print(r))
  expect_match(out[length(out)], "^also in the table: snippet, file_url$")
  expect_match(out[length(out) - 1L], "10 more rows")
  expect_false(any(grepl("https://", out)))
  expect_output(print(r[0, ]), "no rows")
  expect_identical(class(as.data.frame(r)), "data.frame")
  expect_identical(class(r[["slug"]]), "character")
  expect_equal(nrow(merge(r, osqf_browse(), by = "slug")), nrow(r))
})
