"""Check the correction tables. Needs Python 3.8 or newer and nothing else.

    python corrections/check.py [folder]

Reads talks.csv and papers.csv next to this file (or in the folder given), prints one line per
problem and exits 1 if there is any. The archive's build runs the same check before it uses the tables, and GitHub
runs it on every pull request.
"""
import csv
import datetime
import io
import os
import re
import sys
from pathlib import Path

NOTES = Path(__file__).resolve().parent.parent / "notes"
HERE = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parent
TALKS = ["talk", "field", "value", "by", "source", "note"]
PAPERS = ["talk", "paper", "verdict", "by", "source", "note", "title", "authors", "year"]
SLIDE_TYPES = (".pdf", ".pptx", ".pptm", ".ppt", ".html", ".htm")

DOI = re.compile(r"10\.\d{4,9}/[^\s<>\"]+")
ARXIV = re.compile(r"arXiv:(\d{4}\.\d{4,5}|[a-z-]+(\.[A-Z]{2})?/\d{7})")
LINK = re.compile(r"https://[A-Za-z0-9.-]+\.[A-Za-z]{2,}(:\d+)?(/[^\s<>\"'`\\]*)?")
BY = re.compile(r"[^\W_][\w .'-]{0,59}")

problems = []


def problem(name, line, text):
    problems.append((name, line, text))


def shown(value):
    """A value as it may be printed: one line, short, no control characters."""
    s = ascii(value)
    return s if len(s) <= 80 else s[:77] + "..."


def read(name, columns):
    """[(line number, {column: value})]; problems with the file itself are recorded."""
    path = HERE / name
    if not path.is_file():
        problem(name, 1, "the file is missing")
        return []
    try:
        text = path.read_bytes().decode("utf-8-sig")
    except UnicodeDecodeError:
        problem(name, 1, "the file is not UTF-8 text; save it as 'CSV UTF-8'")
        return []
    reader = csv.reader(io.StringIO(text, newline=""))
    rows, header = [], None
    for cells in reader:
        if header is None:
            header = [c.strip() for c in cells]
            if header != columns:
                problem(name, 1, "the first line must be: " + ",".join(columns))
                return []
            continue
        if not any(c.strip() for c in cells):
            if len(cells) > 1:
                problem(name, reader.line_num, "a row with nothing in it; delete the line")
            continue
        if len(cells) != len(columns):
            problem(name, reader.line_num, "%d columns, expected %d (put a value that holds a comma in double quotes)"
                    % (len(cells), len(columns)))
            continue
        row = dict(zip(columns, cells))
        for col, v in row.items():
            if v != v.strip():
                problem(name, reader.line_num, "%s starts or ends with a space" % col)
            if any(ord(ch) < 32 or ord(ch) == 127 for ch in v):
                problem(name, reader.line_num, "%s holds a line break or a control character" % col)
        rows.append((reader.line_num, row))
    return rows


def plain(name, line, col, v, limit):
    """Text that is printed on pages: no markup, no spreadsheet formula, not too long."""
    if len(v) > limit:
        problem(name, line, "%s is longer than %d characters" % (col, limit))
    if re.search(r"[<>`\\]|\]\(|https?://", v):
        problem(name, line, "%s must be plain text, without links or markup: %s" % (col, shown(v)))
    if v[:1] in "=+@-":
        problem(name, line, "%s may not start with %s" % (col, v[:1]))


def common(name, line, row, slugs):
    if slugs is not None and row["talk"] not in slugs:
        problem(name, line, "no talk is called %s (a talk's id is the name of its page in notes/)" % shown(row["talk"]))
    if not BY.fullmatch(row["by"]):
        problem(name, line, "by must say who made the correction: a GitHub name, or 'model'")
    if row["source"] and not LINK.fullmatch(row["source"]):
        problem(name, line, "source must be a link that starts with https://, or empty")
    if row["note"]:
        plain(name, line, "note", row["note"], 300)


def once(name, seen, line, key, what):
    if key in seen:
        problem(name, line, "%s is already corrected in line %d" % (what, seen[key]))
    else:
        seen[key] = line


def check_talks(rows, slugs):
    seen = {}
    for line, r in rows:
        common("talks.csv", line, r, slugs)
        v = r["value"]
        if r["field"] in ("title", "speaker"):
            plain("talks.csv", line, r["field"], v, 300 if r["field"] == "title" else 120)
            if not re.search(r"[^\W\d_]", v):
                problem("talks.csv", line, "the %s is empty" % r["field"])
        elif r["field"] == "slides":
            if not LINK.fullmatch(v) or len(v) > 500:
                problem("talks.csv", line, "slides must be a link that starts with https://")
            elif not re.split(r"[?#]", v)[0].lower().endswith(SLIDE_TYPES):
                problem("talks.csv", line, "slides must link to the file itself (%s)" % ", ".join(SLIDE_TYPES))
        else:
            problem("talks.csv", line, "field must be title, speaker or slides, not %s" % shown(r["field"]))
        once("talks.csv", seen, line, (r["talk"], r["field"], r["by"] == "model"), "this talk's " + shown(r["field"]))


def check_papers(rows, slugs):
    seen = {}
    for line, r in rows:
        common("papers.csv", line, r, slugs)
        p, is_link = r["paper"], False
        if re.match(r"(https?://)?(dx\.)?doi\.org/|doi:", p, re.I):
            problem("papers.csv", line, "write the DOI alone, from the 10. on: %s" % shown(re.sub(r"^.*?(?=10\.)", "", p)))
        elif re.match(r"https?://(export\.)?arxiv\.org/|\d{4}\.\d{4,5}|arxiv:", p, re.I) and not ARXIV.fullmatch(p):
            problem("papers.csv", line, "write an arXiv paper as arXiv:1234.56789, without a version")
        elif not (DOI.fullmatch(p) or ARXIV.fullmatch(p)):
            is_link = bool(LINK.fullmatch(p)) and len(p) <= 500
            if not is_link:
                problem("papers.csv", line, "paper must be a DOI, an arXiv number or an https:// link, not %s" % shown(p))
        if r["verdict"] not in ("cited", "not_cited", "own"):
            problem("papers.csv", line, "verdict must be cited, not_cited or own, not %s" % shown(r["verdict"]))
        if r["verdict"] == "own" and r["by"] == "model":
            problem("papers.csv", line, "own needs a person: a model may not say that a paper came out of a talk")
        for col, limit in (("title", 300), ("authors", 300)):
            if r[col]:
                plain("papers.csv", line, col, r[col], limit)
        if r["year"] and not (re.fullmatch(r"\d{4}", r["year"]) and 1700 <= int(r["year"]) <= datetime.date.today().year + 1):
            problem("papers.csv", line, "year is not a year: %s" % shown(r["year"]))
        given = [c for c in ("title", "authors", "year") if r[c]]
        if is_link and r["verdict"] != "not_cited" and len(given) < 3:
            problem("papers.csv", line, "a paper given as a link needs its title, authors and year")
        if not is_link and 0 < len(given) < 3:
            problem("papers.csv", line, "fill in title, authors and year together, or leave all three empty")
        once("papers.csv", seen, line, (r["talk"], p.lower(), r["by"] == "model"), "this paper")


def main():
    slugs = {p.stem for p in NOTES.glob("*.md")} if NOTES.is_dir() else None
    if not slugs:
        problem("talks.csv", 1, "the notes/ folder was not found next to corrections/, so talk ids cannot be checked")
        slugs = None
    talks, papers = read("talks.csv", TALKS), read("papers.csv", PAPERS)
    check_talks(talks, slugs)
    check_papers(papers, slugs)
    for name, line, text in problems:
        if os.environ.get("GITHUB_ACTIONS") == "true":   # shows the message on the line in the pull request
            print("::error file=corrections/%s,line=%d::%s" % (name, line, text.replace("%", "%25")))
        else:
            print("corrections/%s:%d: %s" % (name, line, text))
    people = sum(r["by"] != "model" for _, r in talks + papers)
    print("%d talk rows, %d paper rows, %d of them from people; %s"
          % (len(talks), len(papers), people, "%d problems" % len(problems) if problems else "no problems"))
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
