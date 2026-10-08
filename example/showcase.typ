// A tour of everything the cycler report style does. `just build` in this repo compiles it.
#import "@preview/subpar:0.2.2"
#import "@preview/zero:0.7.1": num, quan, set-num, zi, ztable
#import "../theme/cycler.typ": *
// After the theme, so physica's dd, dv and vb take over from the theme's simpler ones.
#import "@preview/physica:0.9.8": *
#import "figures/bloch.typ": bloch
#import "figures/transmon.typ": transmon

#show: cycler-report.with(
  title: [cycler for reports],
  subtitle: [A Typst report and homework template with batteries included],
  author: "Ada Lovelace",
  author-id: [1815],
  course: [Analytical Engines 101],
  kind: [Showcase],
  abstract: [
    This document walks through the cycler report style: a running header in the spirit of a LaTeX
    homework sheet, sans headings over a serif body, and the six-color cycle shared with the
    cycler slide theme and its matplotlib style.
  ],
  keywords: ("Typst", "report template", "homework", "cycler"),
  outline: true,
  number-by-section: true,
  bibliography: bibliography("refs.bib"),
)

#outline(title: [List of figures], target: figure.where(kind: image))
#outline(title: [List of tables], target: figure.where(kind: table))

= Text <sec:text>

Body text is Libertinus Serif, justified with first-line indents, as in the LaTeX template this
style grew out of. Headings and the header are Montserrat; captions, tables and diagrams stay in the body font. *Bold*, _italic_, `inline code`,
#link("https://typst.app")[links] and footnotes#footnote[Like this one.] all work as usual.
#lorem(45)

#lorem(60)

== Lists

- Bullets get a small square in the section's color
  - and nested ones a dash
- Numbered lists count in the same color:
  + first
  + second

Term lists suit definitions and nomenclature:

/ Mill: the part of the engine that does the arithmetic.
/ Store: the part that holds the numbers, 1000 of them in the Analytical Engine.

== Quotes and asides

#quote(block: true, attribution: [Ada Lovelace @lovelace1843])[
  The Analytical Engine has no pretensions whatever to originate anything. It can do whatever we
  know how to order it to perform.
]

#callout(title: [Note], icon: "i")[
  `callout` draws a tinted box with a rule in the section's color, or any `color:` you pick. An
  `icon:` string becomes a round badge, so no icon font is needed.
]

#callout(color: cycle.red, title: [Warning], icon: "!")[Due Friday at noon.]

While drafting, #todo[cite the original paper] marks what is left to do.

== Cross-references and citations <sec:refs>

Labels work on anything numbered: @sec:figures covers figures, @tab:engines is a table and
@eq:gap an equation. The plot in @fig:resonance is on page #ref(<fig:resonance>, form: "page").
Accents follow the color of the section they are in, so list markers, links and callouts here are
blue. A reference takes the color of its target's section instead, so @fig:resonance is red even
when cited from here.

Citations use the IEEE style. They can carry a page @lovelace1843[p.~691] or come in groups
@pozar2011 @knuth1997, and the bibliography at the end lists only what is cited.

= Figures <sec:figures>

== Plots

Matplotlib figures pick up the same colors and fonts from `theme/cycler.mplstyle` @hunter2007.
The figure is sized to the text width, so its labels match the body text in @fig:resonance.

#figure(
  image("plots/resonance.svg", width: 100%),
  caption: [Transmission through a resonator for three quality factors, drawn with
    `example/plots/resonance.py`.],
) <fig:resonance>

== Subfigures

#subpar.grid(
  figure(
    rect(width: 100%, height: 6em, fill: cycle.blue.lighten(70%), stroke: cycle.blue),
    caption: [Left.],
  ),
  <fig:left>,

  figure(
    rect(width: 100%, height: 6em, fill: cycle.red.lighten(70%), stroke: cycle.red),
    caption: [Right.],
  ),
  <fig:right>,

  columns: (1fr, 1fr),
  numbering: by-section("1.1"),
  numbering-sub-ref: by-section("1.1a"),
  caption: [Two panels side by side with #link("https://typst.app/universe/package/subpar")[subpar].],
  label: <fig:panels>,
)

Panels are referenced on their own, as @fig:left, or together as @fig:panels.

== Figures beside text

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5em,
  [
    #set par(first-line-indent: 0em)
    A `grid` puts a small figure next to the text that discusses it, which saves space in a short
    report. @fig:pie shows how the pages of a typical report get spent, with a Mermaid pie chart
    in the cycle colors. #lorem(30)
  ],
  [
    #figure(
      mermaid(
        ```
        pie
          "Writing" : 45
          "Figures" : 25
          "Formatting" : 20
          "References" : 10
        ```.text,
      ),
      caption: [Where the time goes.],
    ) <fig:pie>
  ],
)

== Diagrams

`mermaid(...)` renders a #link("https://mermaid.js.org")[Mermaid] diagram with no browser
involved, as in @fig:flow. The nodes take the section's color. A `mermaid` code block works too,
at full width.

#figure(
  mermaid(
    ```
    flowchart LR
      A[Problem] --> B{Solved?}
      B -- no --> C[Think harder]
      C --> B
      B -- yes --> D[Write it up]
    ```.text,
    width: 70%,
  ),
  caption: [How homework gets done.],
) <fig:flow>

== Drawings

#link("https://typst.app/universe/package/cetz")[CeTZ] draws schematics and sketches in Typst
itself, so they share the document's fonts, colors and math, as in @fig:transmon. Each drawing
lives in its own file under `example/figures/` and is imported like a function.

#figure(
  transmon,
  caption: [A transmon: a Josephson junction $E_J$ shunted by a capacitance $C_Sigma$ (left) has
    a cosine potential whose levels get closer together going up (right), unlike those of the
    harmonic approximation (dashed). The lowest two levels form the qubit.],
) <fig:transmon>

= Tables <sec:tables>

== Numbers and units

Tables get booktabs-style rules and their caption above, as in @tab:engines. Numbers and units
are set with #link("https://typst.app/universe/package/zero")[zero], the `siunitx` of Typst,
which also handles uncertainties like #num[1.602+-0.004e-19].

#figure(
  table(
    columns: 3,
    align: (left, right, right),
    table.header[Engine][Storage][Speed],
    [Difference Engine], [#num[31] digits], zi.s(1),
    [Analytical Engine], [#num[1000] numbers], zi.s(3),
    [Modern laptop], [#num[1.6e10] bytes], zi.s("3.3e-10"),
  ),
  caption: [Some engines and how they compare.],
) <tab:engines>

== Grouped columns and notes

Cells can span columns to group a header, and a short note under the table explains the marks,
as in @tab:runs. Longer tables break across pages and repeat their header, like
@tab:data in @sec:data.

#figure(
  table(
    columns: 5,
    align: (left, right, right, right, right),
    table.header(
      table.cell(rowspan: 2, align: horizon)[Run],
      table.cell(colspan: 2, align: center)[Length (mm)],
      table.cell(colspan: 2, align: center)[Gap (GHz)],
      [Design], [Measured], [Model], [Measured],
    ),
    [A], [1.00], [1.02], [0.42], [0.43],
    [B], [2.00], [1.97], [0.37], [0.36],
    [C#super[a]], [4.00], [4.11], [0.31], [0.35],
    table.footer(
      table.cell(colspan: 5, align: left, text(size: 0.85em)[
        #super[a] Cooled down twice; the second run is shown.
      ]),
    ),
  ),
  caption: [Three runs against the model in @eq:gap.],
) <tab:runs>

= Code and math

== Code

Code blocks get line numbers and rules above and below, like the `minted` setup they replace.
Wrapped in a `figure`, a block becomes a numbered listing, as in @lst:bernoulli.

#figure(
  ```python
  def bernoulli(n: int) -> list[float]:
      """The first n Bernoulli numbers, via the Akiyama-Tanigawa algorithm."""
      a, out = [0.0] * (n + 1), []
      for m in range(n + 1):
          a[m] = 1 / (m + 1)
          for j in range(m, 0, -1):
              a[j - 1] = j * (a[j - 1] - a[j])
          out.append(a[0])
      return out
  ```,
  caption: [Bernoulli numbers in Python.],
) <lst:bernoulli>

A figure of any other `kind` gets its own counter, so pseudocode can be numbered as an algorithm,
like @alg:bernoulli, which computes the numbers Lovelace's Note G was after.

#figure(
  kind: "algorithm",
  supplement: [Algorithm],
  ```
  for m = 0 to n:
      a[m] = 1 / (m + 1)
      for j = m down to 1:
          a[j - 1] = j * (a[j - 1] - a[j])
      B[m] = a[0]
  return B
  ```,
  caption: [The Akiyama--Tanigawa algorithm.],
) <alg:bernoulli>

== Math

Equations are numbered per section here, since the document sets `number-by-section: true`. The
math font is Libertinus Math, matching the body.

$ Delta(L) = sqrt(alpha (1 / sqrt(L) - 1 / sqrt(L_0))^2 + (2 tilde(g))^2) $ <eq:gap>

#link("https://typst.app/universe/package/physica")[physica] adds the notation physics needs:
derivatives like $dv(y, t)$ and $pdv(f, x, 2)$, bold vectors $vb(F) = m vb(a)$, $grad$, $curl$
and Dirac notation, so that

$ dv(vb(p), t) = vb(F), quad pdv(u, t) = c^2 pdv(u, x, 2). $ <eq:wave>

The theme's own `pd`, `dv`, `dd` and `vb` cover the basics without it; importing physica after the
theme replaces them. Multi-line equations align at `&`, and get one number for the block:

$
   div vb(E) & = rho / epsilon_0, &  quad div vb(B) & = 0, \
  curl vb(E) & = -pdv(vb(B), t),  & quad curl vb(B) & = mu_0 vb(J) + mu_0 epsilon_0 pdv(vb(E), t).
$ <eq:maxwell>

Matrices and cases need no extra packages, and an equation can opt out of numbering:

#math.equation(block: true, numbering: none)[
  $
    H = mat(epsilon, Delta; Delta, -epsilon), quad
    theta(x) = cases(1 & "if" x >= 0, 0 & "otherwise")
  $
]

@eq:gap, @eq:wave and @eq:maxwell are referenced like any figure, and citations use the IEEE
style @pozar2011 @typst.

== Quantum mechanics

A state evolves under the Schrödinger equation,

$ i hbar pdv(, t) ket(psi(t)) = hat(H) ket(psi(t)), $ <eq:schrodinger>

#grid(
  columns: (1fr, auto),
  column-gutter: 1.5em,
  align: horizon,
  [
    #set par(first-line-indent: 0em)
    and a qubit state is a superposition of the two basis states, normalised so that
    $braket(psi) = 1$:

    $ ket(psi) = cos theta / 2 ket(0) + e^(i phi) sin theta / 2 ket(1). $ <eq:qubit>

    The angles place the state on the Bloch sphere of @fig:bloch, with $ket(0)$ and $ket(1)$
    at the poles.
  ],
  [#figure(bloch(), caption: [The Bloch sphere.]) <fig:bloch>],
)

A transmon coupled to a resonator mode $a$ is described by the Jaynes--Cummings Hamiltonian

$
  hat(H)_"JC" = hbar omega_r a^dagger a + (hbar omega_q) / 2 sigma_z
  + hbar g (a^dagger sigma_- + a sigma_+),
$ <eq:jc>

where $sigma_plus.minus$ raise and lower the qubit and $[a, a^dagger] = 1$. Far from resonance,
with detuning $Delta = omega_q - omega_r >> g$, the resonator frequency shifts by
$plus.minus chi = plus.minus g^2 \/ Delta$ depending on the qubit state, which is how the qubit is
read out. Expectation values and matrix elements come straight from the notation:

$
  expval(sigma_z) = abs(braket(0, psi))^2 - abs(braket(1, psi))^2 = cos theta, quad
  mel(1, sigma_x, 0) = 1, quad
  ketbra(psi) = 1 / 2 (bb(1) + vb(r) dot vb(sigma)).
$

#link("https://typst.app/universe/package/zero")[zero] sets the measured values, as in
@tab:transmon: `ztable` aligns each column at the decimal point and the $plus.minus$, and quantities
like #quan[5.212 GHz] or #zi.us(48.2) keep a thin space before the unit.

#figure(
  ztable(
    columns: 4,
    align: (left, left, center, left),
    format: (none, none, auto, none),
    table.header[Parameter][Symbol][Value][Unit],
    [Qubit frequency],
    $omega_q \/ 2 pi$,
    [5.2124+-0.0003],
    [GHz],
    [Resonator frequency],
    $omega_r \/ 2 pi$,
    [7.0436+-0.0001],
    [GHz],
    [Coupling],
    $g \/ 2 pi$,
    [84.1+-0.9],
    [MHz],
    [Dispersive shift],
    $chi \/ 2 pi$,
    [-4.10+-0.05],
    [MHz],
    [Relaxation time],
    $T_1$,
    [48.2+-1.6],
    [µs],
    [Coherence time],
    $T_2^*$,
    [31+-4],
    [µs],
  ),
  caption: [Fitted parameters of a transmon read out through a resonator.],
) <tab:transmon>

= Exercises

The homework layout (`title-block: false, numbering: none`) moves everything into the running
header and makes each exercise a level 1 heading. Here they are level 2, under a section.

== Exercise 1

_A resonator has $f_0 = #quan[5 GHz]$ and $Q = 100$. What is its bandwidth?_

The bandwidth is the resonance frequency over the quality factor,

$ Delta f = f_0 / Q = #quan[5 GHz] / 100. $

#callout(title: [Answer])[$Delta f = #quan[50 MHz]$.]

== Exercise 2

_Show that the curves in @fig:resonance fall to $1 \/ sqrt(2)$ at $f = f_0 (1 plus.minus 1 \/ 2Q)$._

Substituting $2 Q (f - f_0) \/ f_0 = plus.minus 1$ into the Lorentzian gives

$ abs(S_21) = 1 / sqrt(1 + (plus.minus 1)^2) = 1 / sqrt(2). $

#todo[Check the sign convention.]

= Conclusion

Callouts, references, captions and list markers in each section take its color, which makes a
long report easier to navigate: the six colors of the cycle cover six sections before they repeat.
#lorem(40)

+ Start from `template/main.typ`, or `uvx copier copy` for a full project.
+ Write, with `just watch` running.
+ Run `just check-pdf` before handing in.

#show: appendix

= The color cycle

#stripe(height: 6pt)

The six colors come from matplotlib's fivethirtyeight style, with a brighter green and yellow.
They are available as `cycle.blue`, `cycle.red` and so on, or by index with `cycle-color(n)`.

#figure(
  table(
    columns: 3,
    table.header[Name][Hex][Swatch],
    ..cycle
      .pairs()
      .map(((name, c)) => (
        raw(name),
        raw(c.to-hex()),
        box(width: 3em, height: 0.8em, fill: c),
      ))
      .flatten(),
  ),
  caption: [The cycle, numbered as an appendix table.],
)

= Measurement data <sec:data>

A long table breaks across pages and repeats its header on each one.

#let gap(l) = calc.sqrt(0.08 * calc.pow(1 / calc.sqrt(l) - 1 / calc.sqrt(8), 2) + calc.pow(0.3, 2))
#figure(
  table(
    columns: 4,
    align: right,
    table.header[$L$ (mm)][$Delta$ (GHz)][$Delta - Delta_infinity$ (MHz)][Run],
    ..range(1, 46)
      .map(i => {
        let l = i / 3
        (
          num(l, digits: 2),
          num(gap(l), digits: 4),
          num((gap(l) - 0.3) * 1000, digits: 1),
          ("A", "B", "C").at(calc.rem(i, 3)),
        )
      })
      .flatten(),
  ),
  caption: [The gap of @eq:gap over a sweep of lengths.],
) <tab:data>
