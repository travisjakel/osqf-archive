# Helping with osqf-archive

A language model wrote the notes here from each talk's slides, so some of them
are wrong. If you gave a talk, were in the room, or know the paper behind one,
you can put it right.

## Tell us

Every talk's page in `notes/` ends with a link that opens a short form with the
talk already filled in. You need a GitHub account.

What helps most:

- **Slides.** About 100 talks have a page but no slides.
- **Papers that came out of talks.** The archive does not name any yet. If your
  talk became a paper, its DOI is enough.
- **Wrong papers.** The lists of papers the slides cite were matched
  automatically, and about 1 in 10 is wrong.

## Or change a table

All corrections live in two small tables, [`corrections/talks.csv` and
`corrections/papers.csv`](corrections/README.md), one correction to a line.
Edit one and open a pull request. A check reads your lines and says what is
wrong with them, if anything. To run it yourself: `python corrections/check.py`.

Please do not edit the pages in `notes/` and `wiki/`. They are rebuilt from the
slides and the tables, so an edit there would be lost.

## Code

Pull requests are welcome. This repository is published from the maintainer's
own copy, so a change you make is taken into that copy as well. The step that
publishes refuses to run while it would undo somebody's merged change.

## Licence

Corrections are published with the notes under CC BY 4.0, and code under the
Apache License 2.0. By sending either you agree to that. `NOTICE.md` has the
details.
