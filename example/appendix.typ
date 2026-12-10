// The showcase's appendices, printed after the references through `appendices:`.
#import "@preview/zero:0.7.1": num, quan, set-num, zi, ztable
#import "../theme/cycler.typ": *
#import "lang.typ": tr

= #tr[The color cycle][Värisykli]

#stripe(height: 6pt)

#tr[
  The six colors come from matplotlib's fivethirtyeight style, with a brighter green and yellow.
  They are available as `cycle.blue`, `cycle.red` and so on, or by index with `cycle-color(n)`.
][
  Kuusi väriä tulevat matplotlibin fivethirtyeight-tyylistä, kirkkaammalla vihreällä ja
  keltaisella. Ne ovat käytettävissä nimillä `cycle.blue`, `cycle.red` ja niin edelleen tai
  järjestysnumerolla `cycle-color(n)`.
]

#figure(
  table(
    columns: 3,
    table.header(..tr(([Name], [Hex], [Swatch]), ([Nimi], [Heksa], [Näyte]))),
    ..cycle
      .pairs()
      .map(((name, c)) => (
        raw(name),
        raw(c.to-hex()),
        box(width: 3em, height: 0.8em, fill: c),
      ))
      .flatten(),
  ),
  caption: tr[The cycle, numbered as an appendix table.][Sykli liitteen taulukkona numeroituna.],
)

= #tr[Measurement data][Mittausdata] <sec:data>

#tr[
  A long table breaks across pages and repeats its header on each one.
][
  Pitkä taulukko jatkuu sivulta toiselle ja toistaa otsikkorivinsä jokaisella sivulla.
]

#let gap(l) = calc.sqrt(0.08 * calc.pow(1 / calc.sqrt(l) - 1 / calc.sqrt(8), 2) + calc.pow(0.3, 2))
#figure(
  table(
    columns: 4,
    align: right,
    table.header(
      [#eq("L", $L$) (mm)],
      [#eq("Delta", $Delta$) (GHz)],
      [#eq("Delta minus Delta infinity", $Delta - Delta_infinity$) (MHz)],
      tr[Run][Ajo],
    ),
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
  caption: tr[The gap of @eq:gap over a sweep of lengths.][
    @eq:gap[Yhtälön] mukainen aukko pituuden funktiona.
  ],
) <tab:data>
