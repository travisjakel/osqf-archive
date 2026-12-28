# Corrections

Every correction to the archive is a line in one of these two tables. The build
reads them last, so the pages, the search and the workbench show what is
written here.

The easy way in is the form behind "Tell us" at the end of a talk's page. To
change a table yourself, edit it and open a pull request.

## talks.csv

| column | what goes in it |
|---|---|
| `talk` | the talk's id: the name of its page in `notes/`, such as `2019__kris_boudt` |
| `field` | `title`, `speaker` or `slides` |
| `value` | the right title or name, or a link straight to the slide file |
| `by` | your GitHub name |
| `source` | a link that shows it, if there is one |
| `note` | anything worth saying, in a few words |

## papers.csv

| column | what goes in it |
|---|---|
| `talk` | as above |
| `paper` | the DOI (`10.1257/aer.20181735`), the arXiv number (`arXiv:1804.07780`), or a link if it has neither |
| `verdict` | `cited`: the slides cite it. `not_cited`: it is listed, but the slides do not cite it. `own`: the talk was published as this paper |
| `by`, `source`, `note` | as above |
| `title`, `authors`, `year` | only for a paper given as a link. Otherwise leave them empty and they are looked up |

## Who made a correction

`by` is a person, or `model` for a correction a language model made from the
slides. Where both corrected the same thing, the person's line is the one used,
so you can leave the model's line as it is. Only a person can say that a paper
came out of a talk.

## Check your lines

```
python corrections/check.py
```

It needs nothing but Python and names the line and the problem. The same check
runs on every pull request.
