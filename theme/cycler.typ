// SPDX-License-Identifier: MIT
// Copyright (c) 2026 Niko Savola, https://github.com/nikosavola/typst-report-template
// cycler-report: a report and homework style sharing its colors with the cycler Touying theme.
#import "@preview/merman:0.3.0"

// Based on matplotlib's fivethirtyeight style:
// https://matplotlib.org/stable/gallery/style_sheets/fivethirtyeight.html
// Slots 3 and 4 (gold e5ae38, green 6d904f) are swapped for a brighter green 68dc9b and yellow ffdf54.
/// The six-color cycle, in matplotlib's `axes.prop_cycle` order.
#let cycle = (
  blue: rgb("#008fd5"),
  red: rgb("#fc4f30"),
  green: rgb("#68dc9b"),
  yellow: rgb("#ffdf54"),
  grey: rgb("#8b8b8b"),
  purple: rgb("#810f7c"),
)

/// Color `n` of the cycle, wrapping around like matplotlib does.
#let cycle-color(n) = cycle.values().at(calc.rem(n, cycle.len()))

// The theme's sans font, so helpers like `callout` can follow the `sans-font` option.
#let sans-font-state = state("cycler-sans-font", "Montserrat")

#let ink = rgb("#1a1a1a")
#let ink-light = rgb("#4d4d4d")
#let rule-color = rgb("#e6e6e6")

// Counts outlined level 1 headings, so accents can follow the color of the section they are in.
#let section-counter = counter("cycler-section")

// How much to darken each cycle color for text on white; green and yellow need the most.
#let text-darken = (12%, 12%, 45%, 52%, 20%, 0%)

/// A cycle color darkened enough to read as text, e.g. in captions and links.
#let text-color(c) = {
  let i = cycle.values().position(x => x == c)
  if i == none { c } else { c.darken(text-darken.at(i)) }
}

/// The color of the current section, or of the section `loc` is in. Blue before the first one.
#let section-color(loc: auto) = {
  let n = if loc == auto { section-counter.get().first() } else {
    section-counter.at(loc).first()
  }
  if n == 0 { cycle.blue } else { cycle-color(n - 1) }
}

/// A horizontal stripe with one segment per cycle color.
#let stripe(height: 3pt) = grid(
  columns: (1fr,) * cycle.len(),
  rows: height,
  ..cycle.values().map(c => rect(width: 100%, height: 100%, fill: c, stroke: none)),
)

/// A tinted box with a colored left rule, for asides and warnings. `icon` is any content, or a
/// short string like "i" or "!" that gets drawn as a round badge, so no icon font is needed.
#let callout(color: auto, title: none, icon: none, body) = context {
  let color = if color == auto { section-color() } else { color }
  let strong-color = if color in cycle.values() { text-color(color) } else { color.darken(25%) }
  block(
    width: 100%,
    inset: (x: 0.9em, y: 0.7em),
    fill: color.transparentize(88%),
    stroke: (left: 2.5pt + color),
    breakable: true,
    {
      set par(first-line-indent: 0em)
      let badge = if type(icon) == str {
        circle(radius: 0.6em, fill: strong-color, stroke: none, align(
          center + horizon,
          text(size: 0.8em, weight: "black", fill: white, icon),
        ))
      } else { icon }
      let heading = text(font: sans-font-state.get(), weight: "bold", fill: strong-color, title)
      if badge != none {
        // A grid rather than inline, so the badge centers on the title instead of its baseline.
        block(below: 0.6em, grid(
          columns: 2,
          column-gutter: 0.45em,
          align: horizon,
          badge, heading,
        ))
      } else if title != none {
        block(below: 0.6em, heading)
      }
      body
    },
  )
}

/// merman settings that draw Mermaid diagrams in the cycle colors instead of Mermaid's default
/// purple, with `color` for the nodes.
#let mermaid-profile-for(color) = merman.mermaid-profile(
  theme-name: "base",
  background: "transparent",
  theme: (
    primaryColor: color.lighten(88%).to-hex(),
    primaryBorderColor: text-color(color).to-hex(),
    primaryTextColor: ink.to-hex(),
    secondaryColor: cycle.red.lighten(85%).to-hex(),
    tertiaryColor: cycle.green.lighten(80%).to-hex(),
    lineColor: ink-light.to-hex(),
    // Sequence diagrams and pie charts don't derive these from the ones above.
    actorBkg: color.lighten(88%).to-hex(),
    actorBorder: text-color(color).to-hex(),
    actorLineColor: cycle.grey.to-hex(),
    signalColor: ink-light.to-hex(),
    noteBkgColor: cycle.yellow.lighten(70%).to-hex(),
    noteBorderColor: cycle.yellow.darken(20%).to-hex(),
    pieStrokeColor: "#ffffff",
    pieOuterStrokeColor: "#ffffff",
    ..cycle.values().enumerate().map(((i, c)) => ("pie" + str(i + 1), c.to-hex())).to-dict(),
  ),
)

#let mermaid-profile = mermaid-profile-for(cycle.blue)

/// A Mermaid diagram in the report's colors and body font, with nodes in the section's color. `mermaid` code blocks render the same
/// way, at full width; this one takes `width:` and the rest of merman's options.
#let mermaid(source, ..args) = context {
  set text(size: 0.9em)
  merman.mermaid(
    source,
    profile: mermaid-profile-for(section-color()),
    document-context: true,
    ..args,
  )
}

// Small math helpers carried over from the LaTeX homework preamble.
/// Upright differential, as in $dd(x)$; Typst's own `dif` works too.
#let dd = math.upright("d")
/// Partial derivative $partial^n f \/ partial x^n$.
#let pd(f, x, n: none) = if n == none { $(partial #f)/(partial #x)$ } else {
  $(partial^#n #f)/(partial #x^#n)$
}
/// Ordinary derivative $dd^n f \/ dd x^n$.
#let dv(f, x, n: none) = if n == none { $(dd#f)/(dd#x)$ } else {
  $(dd^#n#f)/(dd#x^#n)$
}
/// Bold upright vector.
#let vb(x) = math.bold(math.upright(x))

/// A small highlighted note for drafts, e.g. `#todo[check this]`. Search for it before handing in.
#let todo(body) = box(
  fill: cycle.yellow.transparentize(40%),
  inset: (x: 0.3em),
  outset: (y: 0.25em),
  radius: 1.5pt,
  text(fill: rgb("#1a1a1a"), [*TODO* ] + body),
)

// Whether figure and equation numbers restart at each level 1 heading, with its number in front.
#let by-section-state = state("cycler-by-section", false)
// Plain numbers when there is no numbered heading yet, e.g. in the homework layout, instead of 0.1.
#let by-section(pattern) = (..n) => {
  let h = counter(heading).get().first()
  // "(1.1)" becomes "(1)": drop the section's counter and its separator.
  if h == 0 { numbering(pattern.replace(regex("[1aAiI][^1aAiI]*"), "", count: 1), ..n) } else {
    numbering(pattern, h, ..n)
  }
}

/// Switch to appendix numbering (A, A.1, ...) for the rest of the document: `#show: appendix`.
/// Figures and equations follow as A.1, (A.1), ...
#let appendix(body) = {
  set heading(numbering: "A.1", supplement: context if text.lang == "fi" [Liite] else [Appendix])
  set figure(numbering: by-section("A.1"))
  set math.equation(numbering: by-section("(A.1)"))
  counter(heading).update(0)
  by-section-state.update(true)
  body
}

/// The cycler report style.
///
/// - title, subtitle (content, none): shown in the title block and the PDF metadata.
/// - author (str, none), author-id (content, none): the id, e.g. a student number, goes in bold
///   after the name in the header.
/// - authors (array), affiliations (array): article-style front matter, used instead of `author`.
///   Each author is a dictionary with a `name`, optional `affiliation` (an index into
///   `affiliations`, counting from 1, or an array of them) and optional `email`, which marks the
///   contact author. Names get superscript affiliation numbers and affiliations are listed below.
/// - course (content, none), kind (content, none): e.g. `[Physics I]` and `[Homework 3]`.
/// - date (datetime, content, none): shown in the title block; content is shown as it is, e.g. a
///   build stamp.
/// - abstract (content, none), keywords (array): abstract under the title, keywords in metadata too.
/// - title-block (bool): a title, stripe and byline on the first page. Without it, the running
///   header carries all the information, like a homework sheet.
/// - outline (bool): a table of contents after the title block.
/// - numbering (str, function, none): heading numbering, e.g. "1.1", or none for unnumbered.
/// - number-by-section (bool): number figures and equations per section, as 2.1 and (2.1).
/// - chapter-pagebreak (bool): start every level 1 heading on a new page.
/// - font, sans-font, mono-font, math-font (str, array): body, heading/header, code and math fonts.
/// - bibliography (bibliography, none): e.g. `bibliography("refs.bib")`, printed on a new page.
#let cycler-report(
  title: none,
  subtitle: none,
  author: none,
  author-id: none,
  authors: (),
  affiliations: (),
  course: none,
  kind: none,
  date: datetime.today(),
  abstract: none,
  keywords: (),
  title-block: true,
  outline: false,
  numbering: "1.1",
  number-by-section: false,
  chapter-pagebreak: false,
  lang: "en",
  region: none,
  paper: "a4",
  font: "Libertinus Serif",
  sans-font: "Montserrat",
  mono-font: "Roboto Mono",
  math-font: "Libertinus Math",
  font-size: 11pt,
  heading-color: rgb("#7f7f7f"),
  header-left: auto,
  header-center: auto,
  header-right: auto,
  bibliography: none,
  body,
) = {
  // `authors` wins over `author`; both end up as one list of names.
  let names = if authors.len() > 0 { authors.map(a => a.name) } else if author != none {
    (author,)
  } else { () }
  let plain(it) = if it == none { none } else if type(it) == str { it } else {
    // PDF metadata wants a string; content like [Homework *3*] still has its text.
    let t(c) = if type(c) == str { c } else if c.has("text") { c.text } else if c.has("children") {
      c.children.map(t).join()
    } else if c.has("body") { t(c.body) } else if c == [ ] { " " } else if c.func() == smartquote {
      if c.double { "\"" } else { "'" }
    } else { "" }
    t(it)
  }
  set document(
    title: plain(title),
    author: names.map(plain),
    description: plain(if subtitle != none { subtitle } else { abstract }),
    keywords: keywords,
    date: if type(date) == datetime { date } else { auto },
  )

  let sans = text.with(font: sans-font)
  sans-font-state.update(sans-font)
  let date-text = if type(date) != datetime { date } else if lang == "fi" {
    date.display("[day padding:none].[month padding:none].[year]")
  } else { date.display("[day padding:none] [month repr:long] [year]") }

  let header-left = if header-left == auto { kind } else { header-left }
  let header-center = if header-center == auto { course } else { header-center }
  let header-right = if header-right == auto {
    if authors.len() > 2 { [#names.first() et al.] } else if authors.len() > 0 {
      names.join(", ")
    } else if author != none { author }
    if author-id != none { [ *#author-id*] }
  } else { header-right }

  set page(
    paper: paper,
    // Drawn by the footer below, but set so page references and PDF page labels work.
    numbering: "1",
    margin: (x: 2.4cm, top: 3cm, bottom: 2.6cm),
    header-ascent: 35%,
    header: {
      set text(size: 0.9em)
      // Without a centre part, a long title on the left can use the whole width.
      sans(if header-center == none {
        grid(
          columns: (1fr, auto),
          column-gutter: 1em,
          align: (left + bottom, right + bottom),
          header-left, header-right,
        )
      } else {
        grid(
          columns: (1fr, auto, 1fr),
          align: (left + bottom, center + bottom, right + bottom),
          header-left, header-center, header-right,
        )
      })
      v(-0.15em)
      line(length: 100%, stroke: 0.5pt + heading-color)
    },
    footer: context {
      set text(size: 0.9em, fill: ink-light)
      sans(align(right, counter(page).display()))
    },
  )

  set text(font: font, size: font-size, lang: lang, region: region, fill: ink)
  set par(justify: true, leading: 0.7em, spacing: 0.7em, first-line-indent: 1.2em)
  set strong(delta: 200)
  show math.equation: set text(font: math-font)
  set math.equation(numbering: if number-by-section { by-section("(1.1)") } else { "(1)" })
  set figure(numbering: if number-by-section { by-section("1.1") } else { "1" })
  by-section-state.update(number-by-section)
  // Accents follow the color of the section they are in. Drawn, so the marker never depends on a
  // glyph the font may lack.
  set list(marker: (
    context box(width: 0.3em, height: 0.3em, baseline: -0.2em, fill: text-color(section-color())),
    [–],
  ))
  set enum(numbering: n => context text(
    fill: text-color(section-color()),
    weight: "bold",
    str(n) + ".",
  ))
  // Only URLs; internal links like outline entries stay ink.
  show link: it => if type(it.dest) == str {
    context text(fill: text-color(section-color()), it)
  } else { it }
  // A reference takes the color of the section its target is in, so Figure 2.1 looks the same
  // wherever it is cited. Citations have no element and follow the current section.
  show ref: it => context {
    let el = it.element
    let color = if el == none { section-color() } else if (
      el.func() == heading and el.level == 1 and el.outlined
    ) {
      cycle-color(query(heading.where(level: 1, outlined: true).before(el.location())).len() - 1)
    } else { section-color(loc: el.location()) }
    text(fill: text-color(color), it)
  }
  show footnote: it => context text(fill: text-color(section-color()), it)

  // Headings: sans and grey, as in the LaTeX template. Level 1 numbers step through the cycle.
  set heading(numbering: numbering)
  show heading: set text(font: sans-font, weight: "regular", fill: heading-color)
  show heading: set block(above: 1.6em, below: 0.9em)
  show heading.where(level: 1): set text(size: 1.75em)
  show heading.where(level: 2): set text(size: 1.3em)
  show heading.where(level: 3): set text(size: 1.05em, weight: "medium")
  show heading.where(level: 1): it => {
    if by-section-state.get() and it.numbering != none {
      counter(math.equation).update(0)
      // Every kind in use, so custom ones like "algorithm" restart too.
      for kind in query(figure).map(f => f.kind).dedup() {
        counter(figure.where(kind: kind)).update(0)
      }
    }
    // Counted, not numbered, so unnumbered homework exercises step through the cycle too.
    let n = query(heading.where(level: 1, outlined: true).before(here())).len()
    // Not before the first section, so it stays on the title page.
    if chapter-pagebreak and n > 1 { pagebreak(weak: true) }
    let color = if it.outlined { cycle-color(n - 1) } else { cycle.blue }
    if it.outlined { section-counter.step() }
    block(sticky: true, {
      if it.numbering != none {
        text(fill: color, weight: "medium", counter(heading).display(it.numbering))
        h(0.5em)
      }
      it.body
      block(above: 0.35em, box(width: 2.5em, height: 2pt, fill: color))
    })
  }

  // Figures: captions led by a bold label in the section's color. Table captions sit above the table.
  show figure.caption: it => {
    set text(size: 0.9em)
    set par(justify: false)
    context text(weight: "bold", fill: text-color(section-color()), {
      it.supplement
      if it.numbering != none { [ ] + it.counter.display(it.numbering) }
    })
    it.separator
    it.body
  }
  set figure.caption(separator: [ ~ ])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: true)
  // Breakable, so long tables can span pages; sticky, so the caption still stays with its table.
  show figure.caption.where(position: top): it => block(sticky: true, it)
  show figure: set block(spacing: 1.5em)

  // Booktabs-style rules, like the axes lines in the matplotlib style.
  set table(
    stroke: (x, y) => (
      top: if y == 0 { 1pt } else if y == 1 { 0.5pt } else { 0pt },
      bottom: 1pt,
    ),
    inset: (x: 0.6em, y: 0.45em),
  )
  show table.cell.where(y: 0): set text(weight: "semibold")
  show table: set par(justify: false)

  // Code: rules above and below with line numbers, like the minted setup it replaces.
  show raw: set text(font: mono-font)
  show raw.where(block: false): box.with(
    fill: rgb("#f4f5f6"),
    inset: (x: 0.25em),
    outset: (y: 0.25em),
    radius: 1.5pt,
  )
  show raw.where(block: true): set text(size: 0.82em)
  show raw.where(block: true): set par(justify: false)
  show raw.where(block: true): it => block(
    width: 100%,
    above: 1.2em,
    below: 1.2em,
    inset: (x: 0.8em, y: 0.65em),
    fill: rgb("#f8f9fa"),
    stroke: (top: 0.8pt + cycle.grey, bottom: 0.8pt + cycle.grey),
    {
      // Figures center their body; listings should still read from the left.
      set align(left)
      show raw.line: l => {
        box(width: 0em, move(dx: -2.2em, box(width: 1.6em, align(right, text(
          fill: cycle.grey,
          str(l.number),
        )))))
        l.body
      }
      pad(left: 1.6em, it)
    },
  )
  // After the raw-block styling, so a mermaid fence becomes a diagram rather than a code panel.
  // Through `mermaid`, so both look the same and a broken diagram fails the build.
  show raw.where(lang: "mermaid", block: true): it => mermaid(it.text, width: 100%)

  show quote.where(block: true): it => context block(
    width: 100%,
    inset: (left: 1em, y: 0.2em),
    stroke: (left: 2.5pt + section-color()),
    {
      set par(first-line-indent: 0em)
      text(style: "italic", it.body)
      if it.attribution != none {
        block(above: 0.6em, sans(text(size: 0.85em, fill: ink-light, [--- ] + it.attribution)))
      }
    },
  )

  set footnote.entry(separator: line(length: 25%, stroke: 0.5pt + cycle.grey))
  show footnote.entry: set text(size: 0.85em)

  // Level 1 headings in sans without dot leaders, the rest with dots, at a fixed indent so
  // "A" and "1.2" prefixes line up. Lists of figures and tables keep the dots.
  show std.outline.entry: set text(fill: ink)
  show std.outline.entry.where(level: 1): it => {
    if it.element.func() != heading { return it }
    set block(above: 1.1em)
    sans(text(weight: "medium", fill: ink, link(it.element.location(), it.indented(
      it.prefix(),
      it.body() + box(width: 1fr) + it.page(),
    ))))
  }
  set std.outline(indent: 1.5em)

  show std.bibliography: set text(size: 0.9em)
  show std.bibliography: set par(justify: false, first-line-indent: 0em)

  if title-block and title != none {
    block(width: 100%, below: 2em, {
      sans(text(size: 2.2em, weight: "bold", fill: ink, title))
      if subtitle != none {
        block(above: 0.6em, sans(text(size: 1.2em, fill: ink-light, subtitle)))
      }
      v(0.4em)
      stripe()
      v(0.3em)
      set text(size: 0.95em, fill: ink-light)
      // Superscript affiliation numbers, and a star for the contact author.
      let byline-name(a) = {
        let affs = a.at("affiliation", default: ())
        let marks = (if type(affs) == int { (affs,) } else { affs }).map(str)
        if a.at("email", default: none) != none { marks.push("*") }
        text(weight: "medium", fill: ink, a.name)
        if marks.len() > 0 { super(marks.join(",")) }
      }
      let byline-author = if authors.len() > 0 {
        authors.map(byline-name).join(", ")
      } else if author != none { text(weight: "medium", fill: ink, author) }
      sans(
        (
          byline-author,
          author-id,
          course,
          date-text,
        )
          .filter(x => x != none)
          .join(h(0.6em) + text(fill: cycle.grey, sym.bar.v) + h(0.6em)),
      )
      let contacts = authors.filter(a => a.at("email", default: none) != none)
      if affiliations.len() > 0 or contacts.len() > 0 {
        block(above: 1em, {
          set text(size: 0.85em, font: sans-font, fill: ink-light)
          set par(first-line-indent: 0em, justify: false, spacing: 0.5em)
          for (i, aff) in affiliations.enumerate() { par[#super(str(i + 1))#aff] }
          for a in contacts { par[#super[\*]Contact: #link("mailto:" + a.email, a.email)] }
        })
      }
    })
    if abstract != none {
      pad(x: 1.5em, bottom: 1.5em, {
        set text(size: 0.92em)
        set par(first-line-indent: 0em)
        sans(text(weight: "bold", fill: heading-color, if lang == "fi" [Tiivistelmä] else [
          Abstract
        ]))
        h(0.6em)
        abstract
        if keywords.len() > 0 {
          block(above: 0.8em, {
            sans(text(weight: "bold", fill: heading-color, if lang == "fi" [Avainsanat] else [
              Keywords
            ]))
            h(0.6em)
            keywords.join(", ")
          })
        }
      })
    }
  }
  if outline {
    std.outline()
    v(1em)
  }

  body

  if bibliography != none {
    pagebreak(weak: true)
    set std.bibliography(title: if lang == "fi" [Lähteet] else [References])
    set heading(numbering: none)
    bibliography
  }
}
