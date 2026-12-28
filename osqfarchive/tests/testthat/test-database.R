# getting, finding, opening and closing the database; "downloads" come from a folder on disk
releases <- function(file = osqf_example(), at = "latest/download") {
  root <- tempfile("releases")
  dir.create(file.path(root, at), recursive = TRUE)
  file.copy(file, file.path(root, at, "notes.duckdb"))
  paste0("file://", if (.Platform$OS.type == "windows") "/", normalizePath(root, winslash = "/"))
}
with_dir <- function(code, ...) {
  old <- options(osqfarchive.dir = tempfile("data"), osqfarchive.db = NULL, ...)
  env <- Sys.getenv("OSQF_DB", NA); Sys.unsetenv("OSQF_DB")
  on.exit({ osqf_disconnect(); options(old); if (!is.na(env)) Sys.setenv(OSQF_DB = env) })
  force(code)
}

test_that("without a database every function says what to do", {
  with_dir({
    expect_error(osqf_search("garch"), "Run osqf_download() once", fixed = TRUE)
    expect_error(osqf_about(), "Run osqf_download() once", fixed = TRUE)
  })
})

test_that("osqf_download() fetches, checks and puts in place", {
  with_dir(osqfarchive.releases = releases(), {
    expect_message(p <- osqf_download(), "Saved to")
    expect_identical(p, osqf_path())
    expect_true(file.exists(p))
    expect_equal(nrow(osqf_browse()), 13L)
    expect_silent(osqf_download(quiet = TRUE))          # again, over a database that is open
    expect_equal(nrow(osqf_browse()), 13L)
    expect_identical(list.files(dirname(p)), "notes.duckdb")
  })
  with_dir(osqfarchive.releases = releases(at = "download/v0.3"), {
    expect_error(osqf_download(quiet = TRUE), "could not be downloaded")
    expect_silent(osqf_download("v0.3", quiet = TRUE))
  })
})

test_that("a download that is not the archive, or not whole, leaves the old one alone", {
  with_dir({
    options(osqfarchive.releases = releases())
    p <- osqf_download(quiet = TRUE)
    sum <- tools::md5sum(p)[[1]]
    junk <- tempfile(); writeLines("<html>not found</html>", junk)
    options(osqfarchive.releases = releases(junk))
    expect_error(osqf_download(quiet = TRUE), "not a DuckDB database")
    other <- tempfile(fileext = ".duckdb"); con <- DBI::dbConnect(duckdb::duckdb(), other)
    DBI::dbWriteTable(con, "x", data.frame(a = 1)); DBI::dbDisconnect(con, shutdown = TRUE)
    options(osqfarchive.releases = releases(other))
    expect_error(osqf_download(quiet = TRUE), "not an osqf-archive database")
    short <- tempfile(fileext = ".duckdb"); file.copy(osqf_example(), short)
    con <- DBI::dbConnect(duckdb::duckdb(), short)
    DBI::dbExecute(con, "DELETE FROM chunks WHERE slug = '2018__kris_boudt'"); DBI::dbDisconnect(con, shutdown = TRUE)
    options(osqfarchive.releases = releases(short))
    expect_error(osqf_download(quiet = TRUE), "not whole")
    expect_identical(tools::md5sum(p)[[1]], sum)
    expect_identical(list.files(dirname(p)), "notes.duckdb")
    expect_equal(nrow(osqf_browse()), 13L)
  })
})

test_that("the option comes before the environment variable, that before the downloaded file", {
  with_dir({
    expect_match(osqf_path(), "notes.duckdb$")
    Sys.setenv(OSQF_DB = "/tmp/from-env.duckdb")
    expect_identical(osqf_path(), "/tmp/from-env.duckdb")
    options(osqfarchive.db = osqf_example())
    expect_identical(osqf_path(), osqf_example())
    options(osqfarchive.db = "/nowhere/x.duckdb")
    expect_error(osqf_about(), "There is no file /nowhere/x.duckdb")
    Sys.unsetenv("OSQF_DB")
  })
})

test_that("one connection is kept, follows a change of file, and closes", {
  with_dir({
    options(osqfarchive.db = osqf_example())
    a <- osqf_connection()
    expect_identical(osqf_connection(), a)
    copy <- tempfile(fileext = ".duckdb"); file.copy(osqf_example(), copy)
    options(osqfarchive.db = copy)
    b <- osqf_connection()
    expect_false(DBI::dbIsValid(a))
    expect_true(DBI::dbIsValid(b))
    osqf_disconnect()
    expect_false(DBI::dbIsValid(b))
    expect_silent(osqf_disconnect())
    expect_true(file.remove(copy))                      # nothing holds the file any more
    options(osqfarchive.db = osqf_example())
    expect_equal(nrow(osqf_browse()), 13L)
  })
})
