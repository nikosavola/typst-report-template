#import "@preview/cycler-report:0.1.0": *

#show: cycler-report.with(
  title: [My report],
  subtitle: [A subtitle],
  author: "Your Name",
  author-id: [123456],
  course: [Course name],
  kind: [Report],
  keywords: ("report",),
  // For a homework sheet: running header only, unnumbered exercises.
  // title-block: false,
  // numbering: none,
  bibliography: urn-bibliography(read("refs.bib")),
)

= Introduction

#lorem(80)

This report is typeset with Typst @typst. #todo[Write the introduction.]

= Methods

#lorem(50)

$ Delta(L) = sqrt(alpha (1 / sqrt(L) - 1 / sqrt(L_0))^2 + (2 tilde(g))^2) $ <eq:gap>

@eq:gap gives the gap as a function of length.

= Results

#figure(
  table(
    columns: 3,
    table.header[$L$][$Delta$][Note],
    [1], [0.42], [measured],
    [2], [0.37], [fitted],
  ),
  caption: [Results.],
) <tab:results>

#callout(title: [Summary], icon: "i")[@tab:results lists the results.]
