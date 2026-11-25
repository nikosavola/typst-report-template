# typst-report-template

[![CI workflow status](https://github.com/nikosavola/typst-report-template/actions/workflows/ci.yml/badge.svg)](https://github.com/nikosavola/typst-report-template/actions/workflows/ci.yml)
[![Package workflow status](https://github.com/nikosavola/typst-report-template/actions/workflows/package.yml/badge.svg)](https://github.com/nikosavola/typst-report-template/actions/workflows/package.yml)

`cycler-report` is a [Typst](https://typst.app) style for reports and homework: a serif body, light sans headings, a
three-part running header, and a six-color cycle that matches matplotlib figures and the
[cycler slides](https://github.com/nikosavola/typst-touying-template). This repo also has a
[Copier](https://copier.readthedocs.io) template that wraps the style in a full project: a `justfile`, pre-commit hooks,
CI, vendored fonts, and a Typst skill for coding agents.

See the [showcase PDF](https://nikosavola.github.io/typst-report-template/), also
[in Finnish](https://nikosavola.github.io/typst-report-template/showcase-fi.pdf), for everything it does, built from
[`example/showcase.typ`](https://github.com/nikosavola/typst-report-template/blob/v0.1.0/example/showcase.typ) on every
push to main.

![Title page with abstract and outline](../example/images/title.svg)
![A Mermaid diagram and a CeTZ drawing, captioned in the section color](../example/images/figures.svg)

## Getting started

The style and a starter report, from Typst Universe:

```sh
typst init @preview/cycler-report:0.1.0
```

Or a full project with Copier:

```sh
uvx copier copy gh:nikosavola/typst-report-template my-report
cd my-report
git init
just build
```

Copier asks for a layout (homework or report), title, author, course, language (English or Finnish) and font style, and
`uvx copier update` later pulls in template fixes without touching your text. `just --list` shows the recipes: `build`,
`watch`, `preview`, `site` for GitHub Pages, `plots`, `check-pdf` for PDF/A, and more.

## Usage

```typst
#import "@preview/cycler-report:0.1.0": *

#show: cycler-report.with(
  title: [Title],
  author: "Me",
  author-id: [123456],
  course: [Physics I],
  kind: [Homework *3*],
  // title-block: false, numbering: none,  // the homework layout
  bibliography: bibliography("refs.bib"),
)

= Exercise 1
```

![Quantum mechanics with physica, a CeTZ Bloch sphere and a zero table](../example/images/physics.svg)

## Reference

- `cycler-report(..)`: the style. Front matter is `title`, `subtitle`, `author`, `author-id`, `course`, `kind`, `date`,
  `abstract` and `keywords`, which also go into the PDF metadata. `date` can also be content, such as a build stamp.

- Article-style authors: `authors` takes dictionaries with `name`, an `affiliation` index or array of indices into
  `affiliations` (from 1), and an optional `email` for the contact author. Names get superscript numbers and the
  affiliations are listed under the byline:

  ```typst
  authors: (
    (name: "Ada Lovelace", affiliation: (1, 2), email: "ada@example.org"),
    (name: "Charles Babbage", affiliation: 2),
  ),
  affiliations: ([Department of Physics, Example University], [Analytical Engines Ltd]),
  ```

- Layout options: `title-block`, `outline: true` for a table of contents, `numbering` (`"1.1"` or `none`),
  `number-by-section: true` for figures and equations as 2.1 and (2.1), `chapter-pagebreak`, `lang` (`"en"` or `"fi"`),
  `paper`, `font-size`, `heading-color`, and `header-left`, `header-center`, `header-right` to replace parts of the
  header.

- Fonts: `font`, `sans-font`, `mono-font`, `math-font`.

- `#show: appendix`: A, A.1 numbering from there on, with figures and equations numbered per appendix.

- `callout(color:, title:, icon:)[..]`: a tinted box with a colored rule, in the section color by default. `icon: "!"`
  draws a round badge, no icon font needed.

- `todo[..]`: a yellow marker for unfinished bits.

- `mermaid("..")` and `mermaid-profile`: a [Mermaid](https://mermaid.js.org) diagram in the cycle colors, also from a
  `mermaid` code block.

- `pd(f, x, n: 2)`, `dv(f, x)`, `dd` and `vb(F)`: math helpers from the LaTeX preamble this style grew out of.

- `cycle`, `cycle-color(n)`, `stripe()`: the six colors by name, color `n` with wrap-around, and a stripe of all six.

- `section-color()` and `text-color(c)`: the current section's color, and a cycle color darkened to read as text.

The colors come from matplotlib's
[fivethirtyeight style](https://matplotlib.org/stable/gallery/style_sheets/fivethirtyeight.html), with slots 3 and 4
swapped for a brighter green `#68dc9b` and yellow `#ffdf54`. Level 1 headings step through them, and the accents in each
section follow its color: caption labels, links, list markers, callouts and Mermaid diagrams. A reference like "Figure
2.1" takes the color of the section the figure is in.

Also styled: lists, tables with booktabs rules and captions on top, code blocks with line numbers, block quotes,
footnotes and the outline. Mermaid is rendered by [`merman`](https://github.com/Latias94/merman) inside Typst, so there
is no browser or Node.js dependency. [subpar](https://typst.app/universe/package/subpar) for subfigures,
[zero](https://typst.app/universe/package/zero) for numbers, units and aligned table columns, and
[physica](https://typst.app/universe/package/physica) for derivatives and Dirac notation pair well with it; import
physica after the style so its `dv`, `dd` and `vb` replace the style's simpler ones.

## Fonts

Typst bundles Libertinus Serif, the body font, but packages can't ship fonts, so install Montserrat, Roboto Mono and
Libertinus Math yourself, or pass the folder with `--font-path`. In the web app, upload them to your project. Without
them Typst warns and falls back to its own fonts, and the document still builds. For a document that needs no extra
fonts, pass `sans-font: "Libertinus Serif"`, `mono-font: "DejaVu Sans Mono"` and
`math-font: "New Computer Modern Math"`. The Copier template vendors all of them (OFL) in
[`fonts/`](https://github.com/nikosavola/typst-report-template/tree/v0.1.0/fonts).

## More in the repo

- [`example/showcase.typ`](https://github.com/nikosavola/typst-report-template/blob/v0.1.0/example/showcase.typ) walks
  through everything the style does. In the repo, `just build` builds it, and CI publishes it to
  [GitHub Pages](https://nikosavola.github.io/typst-report-template/).
- [`theme/cycler.mplstyle`](https://github.com/nikosavola/typst-report-template/blob/v0.1.0/theme/cycler.mplstyle) is a
  matplotlib style with the same colors and fonts, sized to the text width.
- A Typst skill for coding agents comes as a git submodule under `.agents/`, which `just agent-skills` sets up. It is
  not part of the Universe package.

See [CONTRIBUTING.md](https://github.com/nikosavola/typst-report-template/blob/v0.1.0/CONTRIBUTING.md) to help out.

## License

MIT, except the starter report in `template/`, which is MIT-0 so you can use it without attribution. Fonts are under the
SIL Open Font License 1.1; see [`fonts/`](https://github.com/nikosavola/typst-report-template/tree/v0.1.0/fonts).
