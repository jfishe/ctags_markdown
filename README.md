# ctags_markdown

[Universal Ctags] parser for Markdown tags in various formats.

Commas are not allowed because they separate array elememts.
`[a-zA-Z0-9]` may start a tag.
`[-._]` are also allowed after the first character.
VimWiki syntax tags start with letters.

```markdown
---
tags: [a, b, 123, a-._]
---
```

```markdown
---
tags:
  - a
  - b
  - 1-._
  - a-._
---
```

```markdown
:abc:a123-._:
```

- Start from
  [Michał Góral's Ctags For Markdown Notes](https://goral.net.pl/post/ctags-for-notes/).
- Extend the default Markdown `langdef` with `notes`.
- Enable `guest` parser to tag `YAML` titles.
- Notes parser allows:
  - Tags with hyphen, period and underscore, after first letter.
  - Vimwiki colon-separated inline-tags.
- The default Markdown parser tags hashtags.
  It stops at a period, so `#tag-x.y` becomes `tag-x`.
- Ignore tags in fenced code blocks and inline code.
- Ignore Vimwiki colon-separated tags shorter than 3 characters to prevent
  tagging URL fragments and Windows drive letters.
- The notes parser does not run for Quarto (`.qmd`)
  or R Markdown (`.rmd`) files.
  They have only the default tags.

```bash
ctags --list-kinds-full=Markdown
ctags --list-kinds-full=FrontMatter
ctags --list-kinds-full=notes
```

| LETTER | NAME          | ENABLED | REFONLY | NROLES | MASTER | DESCRIPTION |
| ------ | ------------- | ------- | ------- | ------ | ------ | ----------- |
| S      | subsection    | yes     | no      | 0      | NONE   | level 2     |
|        |               |         |         |        |        | sections    |
| T      | l4subsection  | yes     | no      | 0      | NONE   | level 4     |
|        |               |         |         |        |        | sections    |
| c      | chapter       | yes     | no      | 0      | NONE   | chapters    |
| h      | hashtag       | yes     | no      | 0      | NONE   | hashtags    |
| n      | footnote      | yes     | no      | 0      | NONE   | footnotes   |
| s      | section       | yes     | no      | 0      | NONE   | sections    |
| t      | subsubsection | yes     | no      | 0      | NONE   | level 3     |
|        |               |         |         |        |        | sections    |
| u      | l5subsection  | yes     | no      | 0      | NONE   | level 5     |
|        |               |         |         |        |        | sections    |
| t      | title         | yes     | no      | 0      | NONE   | titles      |
| d      | doctag        | yes     | no      | 0      | NONE   | doctags     |
| e      | tag           | yes     | no      | 0      | NONE   | tags        |

Titles is not available in earlier versions of [Universal Ctags].

## Universal ctags configuration

```text
ctags.d
└── markdown.ctags
```

## markdown.ctags

- Enable `FrontMatter` by adding the `guest` extra.
  The `subparser` extra, which the notes parser needs, is enabled by default.
- Add language field because Markdown and `FrontMatter` re-use LETTER "t".
- Concatenate the line number and pattern with a semicolon in between,
  similar to [Vimwiki Tags](https://github.com/vimwiki/vimwiki).

### Global effects

The notes parser adds tags and does not change the default Markdown tags.
These options apply to all languages because `ctags` cannot limit them to one:

| OPTION                 | EFFECT                          | UNDO                   |
| ---------------------- | ------------------------------- | ---------------------- |
| `--extras=+{guest}`    | Tag embedded languages, e.g.,   | `--extras=-{guest}`    |
|                        | CSS and JavaScript in HTML      |                        |
| `--fields=+{language}` | Add `language:` to each tag     | `--fields=-{language}` |
| `--excmd=combine`      | Use `line;/pattern/` addresses  | `--excmd=mix`          |

To undo an option, set it on the command line or in a file that `ctags` loads
after `markdown.ctags`.
Without `guest`, YAML titles are not tagged.

### Parser, fields and extras

```bash
ctags --list-subparsers=Markdown
```

| NAME  | BASEPARSER | DIRECTIONS            |
| ----- | ---------- | --------------------- |
| notes | Markdown   | base => sub \{shared} |

```bash
ctags --list-fields
```

| LETTER | NAME     | ENABLED | LANGUAGE | JSTYPE | FIXED | OP  | DESCRIPTION   |
| ------ | -------- | ------- | -------- | ------ | ----- | --- | ------------- |
| l      | language | yes     | NONE     | s--    | no    | --  | Language of   |
|        |          |         |          |        |       |     | input file    |
|        |          |         |          |        |       |     | containing    |
|        |          |         |          |        |       |     | tag           |

```bash
ctags --list-extras
```

| LETTER | NAME      | ENABLED | LANGUAGE | FIXED | DESCRIPTION            |
| ------ | --------- | ------- | -------- | ----- | ---------------------- |
| g      | guest     | yes     | NONE     | no    | Include tags generated |
|        |           |         |          |       | by guest parsers       |
| s      | subparser | yes     | NONE     | no    | Include tags generated |
|        |           |         |          |       | by subparsers          |

## Installation

- Download archive, `release.tar.gz` or `release.zip`,
  from [GitHub Releases](https://github.com/jfishe/ctags_markdown/releases).
- Extract the contents of the archive folder `ctags.d` to one of the locations
  expected by [Universal Ctags], e.g., `~/.ctags.d` or
  `<project root>/.ctags.d`.

### Upgrade

Earlier releases included `A.ctags`, which changed settings for all languages.
Delete the installed copy.
To keep its behavior, set the options in a personal file, e.g.,
`~/.ctags.d/default.ctags`:

```text
--recurse=yes
--tag-relative=always
--exclude=.ctags
--exclude=.ctags.d
--exclude=ctags.d
```

`markdown.ctags` no longer sets `--input-encoding` and `--output-encoding`.
`ctags` copies text without conversion,
and tags files do not have the `!_TAG_FILE_ENCODING` header.

## Testing

The tests ignore personal ctags configuration
and pass with [Universal Ctags] v6.1.0 and v6.2.x.
Both scripts return a failing exit code when tags differ.

To compare against expected output:

```powershell
.\Invoke-Test.ps1
```

or

```bash
./runtests.sh action1
```

To update the expected output:

```powershell
.\Update-TestExpected.ps1
```

or

```bash
./runtests.sh action2
```

[universal ctags]: https://ctags.io/
