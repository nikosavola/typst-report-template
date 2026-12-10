# typst-report-template

[![CI workflow status](https://github.com/nikosavola/typst-report-template/actions/workflows/ci.yml/badge.svg)](https://github.com/nikosavola/typst-report-template/actions/workflows/ci.yml)

`cycler-report` is a [Typst](https://typst.app) style for reports and homework: a serif body, light sans headings, a
three-part running header, and a six-color cycle that matches matplotlib figures and the
[cycler slides](https://github.com/nikosavola/typst-touying-template). This repo also has a
[Copier](https://copier.readthedocs.io) template that wraps the style in a full project: a `justfile`, pre-commit hooks,
CI, vendored fonts, and a Typst skill for coding agents.

See the [showcase PDF](https://nikosavola.github.io/typst-report-template/), also
[in Finnish](https://nikosavola.github.io/typst-report-template/showcase-fi.pdf), for everything it does, built from
[`example/showcase.typ`](https://github.com/nikosavola/typst-report-template/blob/main/example/showcase.typ) on every
push to main.

![Title page with abstract and outline](../example/images/title.svg)
![A Mermaid diagram and a CeTZ drawing, captioned in the section color](../example/images/figures.svg)

## Getting started

Create a project with Copier:

```sh
uvx copier copy gh:nikosavola/typst-report-template my-report
cd my-report
git init
just build
```

Copier asks for a layout (homework or report), title, author, course, language (English or Finnish) and font style, and
`uvx copier update` later pulls in template fixes without touching your text. `just --list` shows the recipes: `build`,
`watch`, `preview`, `site` for GitHub Pages, `plots`, `check-pdf` for PDF/A-2a, and more.

To use only the style, copy [`theme/cycler.typ`](../theme/cycler.typ) and
[`theme/ieee-ranges.csl`](../theme/ieee-ranges.csl) next to your document and import it from there. It imports
[urnest](https://github.com/nikosavola/urnest) from Typst Universe for the `urn` field.

## Usage

```typst
#import "theme/cycler.typ": *

#show: cycler-report.with(
  title: [Title],
  author: "Me",
  author-id: [123456],
  course: [Physics I],
  kind: [Homework *3*],
  // title-block: false, numbering: none,  // the homework layout
  bibliography: urn-bibliography(read("refs.bib")),
)

= Exercise 1
```

![Quantum mechanics with physica, a CeTZ Bloch sphere and a zero table](../example/images/physics.svg)

## Reference

- `cycler-report(..)`: the style. Front matter is `title`, `subtitle`, `author`, `author-id`, `course`, `kind`, `date`,
  `abstract` and `keywords`, which also go into the PDF metadata.
- Layout options: `title-block`, `outline: true` for a table of contents, `numbering` (`"1.1"` or `none`),
  `number-by-section: true` for figures and equations as 2.1 and (2.1), `chapter-pagebreak`, `lang` (`"en"` or `"fi"`),
  `paper`, `font-size`, `heading-color`, and `header-left`, `header-center`, `header-right` to replace parts of the
  header.
- Fonts: `font`, `sans-font`, `mono-font`, `math-font`.
- `#show: appendix`: A, A.1 numbering from there on, with figures and equations numbered per appendix.
- `appendices: include "appendix.typ"` in `cycler-report(..)`: the same numbering, but printed after the references, on
  a new page. Set and show rules from the body do not reach them, so repeat any the appendices need.
- `callout(color:, title:, icon:)[..]`: a tinted box with a colored rule, in the section color by default. `icon: "!"`
  draws a round badge, no icon font needed.
- `todo[..]`: a yellow marker for unfinished bits.
- Citations use IEEE, and adjacent ones collapse into ranges: `@a @b @c` prints `[1–3]`. Typst mishandles a page locator
  inside such a run of three or more: it can vanish or end up on the wrong number, as in `[1–4, p. 3]` for
  `@a @b @c @d[p.~3]`. Separate those with a comma or some text. Pass `style:` to your own `bibliography(..)` to use
  another style.
- `urn-bibliography(read("refs.bib"))`: a `bibliography` that understands a `urn` field, as in
  `urn = {URN:NBN:fi:aalto-202305213270}`, like
  [sphinxcontrib-bibtex-urn](https://github.com/nikosavola/sphinxcontrib-bibtex-urn) does for Sphinx. The entry gets a
  link to the national resolver (AT, CZ, FI, HR, HU, IT, NL, NO, SE, SI) or to nbn-resolving.org, and links to a
  resolver are shown as the URN. The URN replaces the entry's `url`. IEEE prints a `doi` instead of a link, so an entry
  with both shows only the DOI. Only `URN:NBN` identifiers are supported. Hayagriva ignores the `urn` field, so a plain
  `bibliography(..)` can't show it. Pass an array of texts to merge several files.
- `mermaid("..")` and `mermaid-profile`: a [Mermaid](https://mermaid.js.org) diagram in the cycle colors, also from a
  `mermaid` code block.
- `pd(f, x, n: 2)`, `dv(f, x)`, `dd` and `vb(F)`: math helpers from the LaTeX preamble this style grew out of.
- `eq(alt, $..$)`: an equation with the alternative text PDF/A-2a requires, e.g. `#eq("E sub J", $E_J$)`.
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

## PDF/A-2a

`just build` produces PDF 1.7 / PDF/A-2a, the accessible archival conformance level: the file is tagged, self-contained
and carries XMP metadata. That level requires a description for every image and equation, so give images `alt:` and
equations `#eq("..", $..$)`. A missing description stops the build, and `just check-pdf` validates the compiled PDF with
veraPDF; CI runs the same check.

## Fonts

Typst bundles Libertinus Serif, the body font. A Copier project vendors the rest, all under the OFL, in
[`fonts/`](https://github.com/nikosavola/typst-report-template/tree/main/fonts), and `just build` passes them with
`--font-path`. Elsewhere, install Montserrat, Roboto Mono and Libertinus Math yourself, or pass a folder with
`--font-path`. In the web app, upload them to your project. Without them Typst warns and falls back to its own fonts,
and the document still builds. For a document that needs no extra fonts, pass `sans-font: "Libertinus Serif"`,
`mono-font: "DejaVu Sans Mono"` and `math-font: "New Computer Modern Math"`.

## Figures

Matplotlib figures are drawn with 8 pt text on a canvas 8/11 of the 162 mm text width, so `width: 100%` scales them up
to 11 pt text, the body size. The style saves with the standard bounding box, since a tight box would change the width
and with it the scale.
[`theme/cycler_plot.py`](https://github.com/nikosavola/typst-report-template/blob/main/theme/cycler_plot.py) registers
the fonts, applies the style and returns a `Page`. `page.width(0.7)` gives the figure width for 70% of the text width,
and `page.save(fig, path)` writes an SVG that declares its size on the page, so `image("plot.svg")` needs no width at
all. Pass `body_pt` or `text_width_mm` to `setup()` if the report uses another font size or margins.
[`example/plots/resonance.py`](https://github.com/nikosavola/typst-report-template/blob/main/example/plots/resonance.py)
uses it.

For CeTZ drawings, import `cycle` and `ink` from the theme for the same colors, size labels in `em` so they follow the
body text, and set the canvas unit from the space available, as in
`layout(size => cetz.canvas(length: size.width / 16, body))` for a drawing 16 units wide, so it fills the column at any
text width.

## More in the repo

- [`example/showcase.typ`](https://github.com/nikosavola/typst-report-template/blob/main/example/showcase.typ) walks
  through everything the style does. In the repo, `just build` builds it, and CI publishes it to
  [GitHub Pages](https://nikosavola.github.io/typst-report-template/).
- [`theme/cycler.mplstyle`](https://github.com/nikosavola/typst-report-template/blob/main/theme/cycler.mplstyle) is a
  matplotlib style with the same colors and fonts. See [Figures](#figures).
- A Typst skill for coding agents comes as a git submodule under `.agents/`, which `just agent-skills` sets up.

See [CONTRIBUTING.md](https://github.com/nikosavola/typst-report-template/blob/main/CONTRIBUTING.md) to help out.

## License

MIT, except the starter report in `template/`, which is MIT-0 so you can use it without attribution. Fonts are under the
SIL Open Font License 1.1; see [`fonts/`](https://github.com/nikosavola/typst-report-template/tree/main/fonts). The
citation style `theme/ieee-ranges.csl` is based on the IEEE style from the
[Citation Style Language repository](https://github.com/citation-style-language/styles) and stays under CC BY-SA 3.0.
