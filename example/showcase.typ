// A tour of everything the cycler report style does. `just build` in this repo compiles it, and
// `just showcase-fi` the Finnish version.
#import "@preview/subpar:0.2.2"
#import "@preview/zero:0.7.1": num, quan, set-num, zi, ztable
#import "../theme/cycler.typ": *
// After the theme, so physica's dd, dv and vb take over from the theme's simpler ones.
#import "@preview/physica:0.9.8": *
#import "figures/bloch.typ": bloch
#import "figures/transmon.typ": transmon
#import "lang.typ": lang, tr

#show: cycler-report.with(
  title: tr[cycler for reports][cycler raporteille],
  subtitle: tr[A Typst report and homework template with batteries included][
    Typst-pohja raporteille ja kotitehtäville, kaikki tarvittava mukana
  ],
  author: "Ada Lovelace",
  author-id: [1815],
  course: tr[Analytical Engines 101][Analyyttiset koneet 101],
  kind: tr[Showcase][Esittely],
  abstract: tr[
    This document walks through the cycler report style: a running header in the spirit of a LaTeX
    homework sheet, sans headings over a serif body, and the six-color cycle shared with the
    cycler slide theme and its matplotlib style.
  ][
    Tämä dokumentti esittelee cycler-raporttityylin: LaTeX-kotitehtäväpohjan henkinen ylätunniste,
    groteskit otsikot antiikvaleipätekstin yllä ja kuuden värin sykli, joka on yhteinen cyclerin
    diapohjan ja sen matplotlib-tyylin kanssa.
  ],
  keywords: tr(
    ("Typst", "report template", "homework", "cycler"),
    ("Typst", "raporttipohja", "kotitehtävä", "cycler"),
  ),
  lang: lang,
  outline: true,
  number-by-section: true,
  bibliography: urn-bibliography(read("refs.bib")),
  // After the references; `#show: appendix` in the body puts them before instead.
  appendices: include "appendix.typ",
)

// Decimal commas in Finnish, for zero's numbers and tables.
#set-num(decimal-separator: tr(".", ","))

#outline(title: tr[List of figures][Kuvaluettelo], target: figure.where(kind: image))
#outline(title: tr[List of tables][Taulukkoluettelo], target: figure.where(kind: table))

= #tr[Text][Teksti] <sec:text>

#tr[
  Body text is Libertinus Serif, justified with first-line indents, as in the LaTeX template this
  style grew out of. Headings and the header are Montserrat; captions, tables and diagrams stay in
  the body font. *Bold*, _italic_, `inline code`, #link("https://typst.app")[links] and
  footnotes#footnote[Like this one.] all work as usual.
][
  Leipäteksti on Libertinus Serifiä, tasattu ja ensimmäiseltä riviltä sisennetty kuten LaTeX-pohjassa,
  josta tyyli on lähtöisin. Otsikot ja ylätunniste ovat Montserratia; kuvatekstit, taulukot ja kaaviot
  pysyvät leipätekstin fontissa. *Lihavointi*, _kursiivi_, `koodi`,
  #link("https://typst.app")[linkit] ja alaviitteet#footnote[Kuten tämä.] toimivat tavalliseen
  tapaan.
]
#lorem(45)

#lorem(60)

== #tr[Lists][Luettelot]

#tr[
  - Bullets get a small square in the section's color
    - and nested ones a dash
  - Numbered lists count in the same color:
    + first
    + second

  Term lists suit definitions and nomenclature:

  / Mill: the part of the engine that does the arithmetic.
  / Store: the part that holds the numbers, 1000 of them in the Analytical Engine.
][
  - Luettelomerkit ovat pieniä neliöitä osion värissä
    - ja sisäkkäiset viivoja
  - Numeroidut luettelot käyttävät samaa väriä:
    + ensimmäinen
    + toinen

  Määritelmäluettelot sopivat käsitteille ja merkinnöille:

  / Mylly: koneen osa, joka laskee.
  / Varasto: osa, joka säilyttää luvut; analyyttisessä koneessa niitä mahtuu 1000.
]

== #tr[Quotes and asides][Lainaukset ja huomautukset]

#quote(block: true, attribution: [Ada Lovelace @lovelace1843])[
  The Analytical Engine has no pretensions whatever to originate anything. It can do whatever we
  know how to order it to perform.
]

#callout(title: tr[Note][Huomio], icon: "i")[
  #tr[
    `callout` draws a tinted box with a rule in the section's color, or any `color:` you pick. An
    `icon:` string becomes a round badge, so no icon font is needed.
  ][
    `callout` piirtää sävytetyn laatikon, jonka reunaviiva on osion värinen tai `color:`-värin
    mukainen. `icon:`-merkkijonosta tulee pyöreä merkki, joten kuvakefonttia ei tarvita.
  ]
]

#callout(color: cycle.red, title: tr[Warning][Varoitus], icon: "!")[
  #tr[Due Friday at noon.][Palautus perjantaina klo 12.]
]

#tr[
  While drafting, #todo[cite the original paper] marks what is left to do.
][
  Luonnosvaiheessa #todo[viittaa alkuperäiseen artikkeliin] merkitsee keskeneräiset kohdat.
]

== #tr[Cross-references and citations][Ristiviittaukset ja lähteet] <sec:refs>

#tr[
  Labels work on anything numbered: @sec:figures covers figures, @tab:engines is a table and
  @eq:gap an equation. The plot in @fig:resonance is on page #ref(<fig:resonance>, form: "page").
  Accents follow the color of the section they are in, so list markers, links and callouts here
  are blue. A reference takes the color of its target's section instead, so @fig:resonance is red
  even when cited from here.

  Citations use the IEEE style. They can carry a page @lovelace1843[p.~691] or come in groups
  @pozar2011 @knuth1997 @hunter2007, which collapse into a range. A `urn` field in `refs.bib`
  becomes a link to its resolver, as in @savola2023. The bibliography at the end lists only what
  is cited.
][
  Kaikkeen numeroituun voi viitata nimiön avulla: @sec:figures[osiossa] käsitellään kuvia,
  @tab:engines[taulukossa] koneita ja @eq:gap[yhtälössä] aukkoa. Viittauksen sijamuodon saa oikein antamalla sanan
  itse, kuten @fig:resonance[kuvassa], joka on sivulla #ref(<fig:resonance>, form: "page").
  Korostukset seuraavat osion väriä, joten luettelomerkit, linkit ja laatikot ovat tässä sinisiä.
  Viittaus taas saa kohteensa osion värin, joten @fig:resonance on punainen täältäkin viitattuna.

  Lähdeviitteet ovat IEEE-tyylisiä. Niissä voi olla sivunumero @lovelace1843[s.~691] tai useampi
  lähde kerralla @pozar2011 @knuth1997 @hunter2007, jolloin ne yhdistyvät lukuväliksi.
  BibTeX-tiedoston `urn`-kenttä muuttuu linkiksi URN-resolveriin, kuten lähteessä @savola2023.
  Lähdeluettelo listaa vain viitatut.
]

= #tr[Figures][Kuvat] <sec:figures>

== #tr[Plots][Kuvaajat]

#tr[
  Matplotlib figures pick up the same colors and fonts from `theme/cycler.mplstyle` @hunter2007.
  The figure is sized to the text width, so its labels match the body text in @fig:resonance.
][
  Matplotlib-kuvat saavat samat värit ja fontit tiedostosta `theme/cycler.mplstyle` @hunter2007.
  Kuva on tekstin levyinen, joten @fig:resonance[kuvan] merkinnät ovat leipätekstin kokoisia.
]

#figure(
  image(
    tr("plots/resonance.svg", "plots/resonance-fi.svg"),
    alt: tr(
      "Transmission through a resonator against frequency, for quality factors of 10, 30 and 100",
      "Resonaattorin läpäisy taajuuden funktiona hyvyysluvuilla 10, 30 ja 100",
    ),
  ),
  caption: tr[
    Transmission through a resonator for three quality factors, drawn with
    `example/plots/resonance.py`.
  ][
    Resonaattorin läpäisy kolmella hyvyysluvulla, piirretty skriptillä
    `example/plots/resonance.py`.
  ],
) <fig:resonance>

== #tr[Subfigures][Alikuvat]

#subpar.grid(
  figure(
    rect(width: 100%, height: 6em, fill: cycle.blue.lighten(70%), stroke: cycle.blue),
    caption: tr[Left.][Vasen.],
  ),
  <fig:left>,

  figure(
    rect(width: 100%, height: 6em, fill: cycle.red.lighten(70%), stroke: cycle.red),
    caption: tr[Right.][Oikea.],
  ),
  <fig:right>,

  columns: (1fr, 1fr),
  numbering: by-section("1.1"),
  numbering-sub-ref: by-section("1.1a"),
  caption: tr[
    Two panels side by side with #link("https://typst.app/universe/package/subpar")[subpar].
  ][
    Kaksi paneelia rinnakkain #link("https://typst.app/universe/package/subpar")[subpar]-paketilla.
  ],
  label: <fig:panels>,
)

#tr[
  Panels are referenced on their own, as @fig:left, or together as @fig:panels.
][
  Paneeleihin voi viitata erikseen, kuten @fig:left[kuva], tai yhdessä, kuten @fig:panels[kuva].
]

== #tr[Figures beside text][Kuva tekstin vieressä]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5em,
  [
    #set par(first-line-indent: 0em)
    #tr[
      A `grid` puts a small figure next to the text that discusses it, which saves space in a
      short report. @fig:pie shows how the pages of a typical report get spent, with a Mermaid pie
      chart in the cycle colors.
    ][
      `grid` asettaa pienen kuvan sitä käsittelevän tekstin viereen, mikä säästää tilaa lyhyessä
      raportissa. @fig:pie[Kuva] näyttää Mermaid-piirakkakaaviona syklin väreissä, mihin
      tyypillisen raportin sivut kuluvat.
    ]
    #lorem(30)
  ],
  [
    #figure(
      mermaid(
        tr(
          ```
          pie
            "Writing" : 45
            "Figures" : 25
            "Formatting" : 20
            "References" : 10
          ```,
          ```
          pie
            "Kirjoittaminen" : 45
            "Kuvat" : 25
            "Muotoilu" : 20
            "Lähteet" : 10
          ```,
        ).text,
        alt: tr(
          "Pie chart of where the time goes in a report: writing 45 percent, figures 25, formatting 20, references 10",
          "Piirakkakaavio raportin ajankäytöstä: kirjoittaminen 45 prosenttia, kuvat 25, muotoilu 20, lähteet 10",
        ),
      ),
      caption: tr[Where the time goes.][Mihin aika kuluu.],
    ) <fig:pie>
  ],
)

== #tr[Diagrams][Kaaviot]

#tr[
  `mermaid(...)` renders a #link("https://mermaid.js.org")[Mermaid] diagram with no browser
  involved, as in @fig:flow. The nodes take the section's color. A `mermaid` code block works too,
  at full width.
][
  `mermaid(...)` piirtää #link("https://mermaid.js.org")[Mermaid]-kaavion ilman selainta, kuten
  @fig:flow[kuvassa]. Solmut ovat osion värisiä. Myös `mermaid`-koodilohko toimii, koko leveydeltä.
]

#figure(
  mermaid(
    tr(
      ```
      flowchart LR
        A[Problem] --> B{Solved?}
        B -- no --> C[Think harder]
        C --> B
        B -- yes --> D[Write it up]
      ```,
      ```
      flowchart LR
        A[Ongelma] --> B{Ratkesiko?}
        B -- ei --> C[Mieti lisää]
        C --> B
        B -- kyllä --> D[Kirjoita auki]
      ```,
    ).text,
    width: 70%,
    alt: tr(
      "Flowchart of how homework gets done: a problem is attempted, and if it is not solved one thinks harder and tries again before writing it up",
      "Vuokaavio kotitehtävän tekemisestä: ongelmaa yritetään, ja jos se ei ratkea, mietitään lisää ja yritetään uudelleen ennen kirjoittamista auki",
    ),
  ),
  caption: tr[How homework gets done.][Näin kotitehtävät tehdään.],
) <fig:flow>

== #tr[Drawings][Piirrokset]

#tr[
  #link("https://typst.app/universe/package/cetz")[CeTZ] draws schematics and sketches in Typst
  itself, so they share the document's fonts, colors and math, as in @fig:transmon. Each drawing
  lives in its own file under `example/figures/` and is imported like a function.
][
  #link("https://typst.app/universe/package/cetz")[CeTZ] piirtää kytkentäkaaviot ja luonnokset
  suoraan Typstissä, joten niissä on dokumentin fontit, värit ja matematiikka, kuten
  @fig:transmon[kuvassa]. Jokainen piirros on omassa tiedostossaan hakemistossa `example/figures/`
  ja tuodaan kuin funktio.
]

#figure(
  transmon,
  caption: tr[
    A transmon: a Josephson junction #eq("E sub J", $E_J$) shunted by a capacitance
    #eq("C sub Sigma", $C_Sigma$) (left) has a cosine
    potential whose levels get closer together going up (right), unlike those of the harmonic
    approximation (dashed). The lowest two levels form the qubit.
  ][
    Transmoni: kapasitanssilla #eq("C sub Sigma", $C_Sigma$) shuntatulla Josephson-liitoksella
    #eq("E sub J", $E_J$) (vasemmalla) on
    kosinipotentiaali, jonka tasot tihenevät ylöspäin (oikealla), toisin kuin harmonisen
    approksimaation (katkoviiva) tasot. Kaksi alinta tasoa muodostavat kubitin.
  ],
) <fig:transmon>

= #tr[Tables][Taulukot] <sec:tables>

== #tr[Numbers and units][Luvut ja yksiköt]

#tr[
  Tables get booktabs-style rules and their caption above, as in @tab:engines. Numbers and units
  are set with #link("https://typst.app/universe/package/zero")[zero], the `siunitx` of Typst,
  which also handles uncertainties like #num[1.602+-0.004e-19].
][
  Taulukoissa on booktabs-tyyliset viivat ja otsikko yläpuolella, kuten @tab:engines[taulukossa].
  Luvut ja yksiköt ladotaan #link("https://typst.app/universe/package/zero")[zero]-paketilla, joka
  on Typstin `siunitx` ja hoitaa myös epävarmuudet, kuten #num[1.602+-0.004e-19].
]

#figure(
  table(
    columns: 3,
    align: (left, right, right),
    table.header(..tr(([Engine], [Storage], [Speed]), ([Kone], [Muisti], [Nopeus]))),
    tr[Difference Engine][Differenssikone], [#num[31] #tr[digits][numeroa]], zi.s(1),
    tr[Analytical Engine][Analyyttinen kone], [#num[1000] #tr[numbers][lukua]], zi.s(3),
    tr[Modern laptop][Nykyinen kannettava], [#num[1.6e10] #tr[bytes][tavua]], zi.s("3.3e-10"),
  ),
  caption: tr[Some engines and how they compare.][Muutama kone vertailussa.],
) <tab:engines>

== #tr[Grouped columns and notes][Ryhmitellyt sarakkeet ja huomautukset]

#tr[
  Cells can span columns to group a header, and a short note under the table explains the marks,
  as in @tab:runs. Columns of numbers line up at the decimal point with `ztable`. Longer tables
  break across pages and repeat their header, like @tab:data in @sec:data.
][
  Solu voi ulottua usean sarakkeen yli otsikoiden ryhmittelemiseksi, ja lyhyt huomautus taulukon
  alla selittää merkinnät, kuten @tab:runs[taulukossa]. `ztable` tasaa lukusarakkeet
  desimaalierottimen kohdalta. Pidemmät taulukot jatkuvat sivulta toiselle ja toistavat
  otsikkorivinsä, kuten @tab:data[taulukko] @sec:data[liitteessä].
]

#figure(
  ztable(
    columns: 5,
    align: (left, center, center, center, center),
    format: (none, auto, auto, auto, auto),
    table.header(
      table.cell(rowspan: 2, align: horizon, tr[Run][Ajo]),
      table.cell(colspan: 2, align: center, tr[Length (mm)][Pituus (mm)]),
      table.cell(colspan: 2, align: center, tr[Gap (GHz)][Aukko (GHz)]),
      ..tr(
        ([Design], [Measured], [Model], [Measured]),
        ([Suunniteltu], [Mitattu], [Malli], [Mitattu]),
      ),
    ),
    [A],
    [1.00],
    [1.02],
    [0.42],
    [0.43],
    [B],
    [2.00],
    [1.97],
    [0.37],
    [0.36],
    [C#super[a]],
    [4.00],
    [4.11],
    [0.31],
    [0.35],
    table.footer(
      table.cell(colspan: 5, align: left, text(size: 0.85em)[
        #super[a] #tr[Cooled down twice; the second run is shown.][
          Jäähdytetty kahdesti; taulukossa jälkimmäinen ajo.
        ]
      ]),
    ),
  ),
  caption: tr[Three runs against the model in @eq:gap.][
    Kolme ajoa verrattuna @eq:gap[yhtälön] malliin.
  ],
) <tab:runs>

= #tr[Code and math][Koodi ja matematiikka]

== #tr[Code][Koodi]

#tr[
  Code blocks get line numbers and rules above and below, like the `minted` setup they replace.
  Wrapped in a `figure`, a block becomes a numbered listing, as in @lst:bernoulli.
][
  Koodilohkoissa on rivinumerot ja viivat ylä- ja alapuolella, kuten niiden korvaamassa
  `minted`-asetuksessa. `figure`-kehyksessä lohkosta tulee numeroitu listaus, kuten
  @lst:bernoulli[listauksessa].
]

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
  caption: tr[Bernoulli numbers in Python.][Bernoullin luvut Pythonilla.],
) <lst:bernoulli>

#tr[
  A figure of any other `kind` gets its own counter, so pseudocode can be numbered as an algorithm,
  like @alg:bernoulli, which computes the numbers Lovelace's Note G was after.
][
  Muun `kind`-tyypin kuva saa oman laskurinsa, joten pseudokoodin voi numeroida algoritmiksi,
  kuten @alg:bernoulli[algoritmi], joka laskee Lovelacen G-muistiinpanon tavoittelemat luvut.
]

#figure(
  kind: "algorithm",
  supplement: tr[Algorithm][Algoritmi],
  ```
  for m = 0 to n:
      a[m] = 1 / (m + 1)
      for j = m down to 1:
          a[j - 1] = j * (a[j - 1] - a[j])
      B[m] = a[0]
  return B
  ```,
  caption: tr[The Akiyama--Tanigawa algorithm.][Akiyaman--Tanigawan algoritmi.],
) <alg:bernoulli>

== #tr[Math][Matematiikka]

#tr[
  Equations are numbered per section here, since the document sets `number-by-section: true`. The
  math font is Libertinus Math, matching the body.
][
  Yhtälöt numeroidaan tässä osioittain, koska dokumentti asettaa `number-by-section: true`.
  Matematiikan fontti on leipätekstiin sopiva Libertinus Math.
]

#eq(
  "Delta of L equals the square root of alpha times one over the square root of L minus one over the square root of L zero, squared, plus two times g tilde, squared",
  block: true,
  $ Delta(L) = sqrt(alpha (1 / sqrt(L) - 1 / sqrt(L_0))^2 + (2 tilde(g))^2) $,
) <eq:gap>

#tr[
  #link("https://typst.app/universe/package/physica")[physica] adds the notation physics needs:
  derivatives like #eq("d v of y with respect to t", $dv(y, t)$) and
  #eq("second partial derivative of f with respect to x", $pdv(f, x, 2)$), bold vectors
  #eq("bold F equals m bold a", $vb(F) = m vb(a)$), #eq("gradient", $grad$), #eq("curl", $curl$)
  and Dirac notation, so that
][
  #link("https://typst.app/universe/package/physica")[physica] tuo fysiikan tarvitsemat
  merkinnät: derivaatat kuten #eq("d v of y with respect to t", $dv(y, t)$) ja
  #eq("second partial derivative of f with respect to x", $pdv(f, x, 2)$), lihavoidut vektorit
  #eq("bold F equals m bold a", $vb(F) = m vb(a)$), #eq("gradient", $grad$), #eq("curl", $curl$)
  ja Diracin merkinnän, joten
]

#eq(
  "d bold p by d t equals bold F, and the second partial derivative of u with respect to t equals c squared times the second partial derivative of u with respect to x",
  block: true,
  $ dv(vb(p), t) = vb(F), quad pdv(u, t) = c^2 pdv(u, x, 2). $,
) <eq:wave>

#tr[
  The theme's own `pd`, `dv`, `dd` and `vb` cover the basics without it; importing physica after
  the theme replaces them. Multi-line equations align at `&`, and get one number for the block:
][
  Tyylin omat `pd`, `dv`, `dd` ja `vb` riittävät perustarpeisiin ilman sitä; tyylin jälkeen tuotu
  physica korvaa ne. Monirivinen yhtälö tasataan `&`-merkin kohdalta, ja se saa yhden numeron:
]

#eq(
  "Maxwell's equations: divergence of bold E equals rho over epsilon zero, divergence of bold B equals zero, curl of bold E equals minus the partial derivative of bold B with respect to t, and curl of bold B equals mu zero bold J plus mu zero epsilon zero times the partial derivative of bold E with respect to t",
  block: true,
  $
     div vb(E) & = rho / epsilon_0, &  quad div vb(B) & = 0, \
    curl vb(E) & = -pdv(vb(B), t),  & quad curl vb(B) & = mu_0 vb(J) + mu_0 epsilon_0 pdv(vb(E), t).
  $,
) <eq:maxwell>

#tr[
  Matrices and cases need no extra packages, and an equation can opt out of numbering:
][
  Matriisit ja tapauserottelut eivät tarvitse lisäpaketteja, ja yhtälön voi jättää numeroimatta:
]

#eq(
  "H is a two by two matrix with epsilon and Delta on the diagonal and Delta and minus epsilon off it, and theta of x is one if x is at least zero, otherwise zero",
  block: true,
  numbering: none,
  $
    H = mat(epsilon, Delta; Delta, -epsilon), quad
    theta(x) = cases(1 & #tr("if", "kun") x >= 0, 0 & #tr("otherwise", "muulloin"))
  $,
)

#tr[
  @eq:gap, @eq:wave and @eq:maxwell are referenced like any figure, and citations use the IEEE
  style @pozar2011 @typst.
][
  @eq:gap[Yhtälöön] viitataan kuten kuviin, samoin @eq:wave[yhtälöön] ja @eq:maxwell[yhtälöön],
  ja lähdeviitteet ovat IEEE-tyylisiä @pozar2011 @typst.
]

== #tr[Quantum mechanics][Kvanttimekaniikka]

#tr[A state evolves under the Schrödinger equation,][Tila kehittyy Schrödingerin yhtälön mukaan,]

#eq(
  "i hbar times the partial derivative with respect to t of ket psi of t equals H hat ket psi of t",
  block: true,
  $ i hbar pdv(, t) ket(psi(t)) = hat(H) ket(psi(t)), $,
) <eq:schrodinger>

#grid(
  columns: (1fr, auto),
  column-gutter: 1.5em,
  align: horizon,
  [
    #set par(first-line-indent: 0em)
    #tr[
      and a qubit state is a superposition of the two basis states, normalised so that
      #eq("inner product of psi with itself equals one", $braket(psi) = 1$):
    ][
      ja kubitin tila on kahden kantatilan superpositio, normitettuna niin, että
      #eq("inner product of psi with itself equals one", $braket(psi) = 1$):
    ]

    #eq(
      "ket psi equals cosine of theta over two ket zero plus e to the i phi sine of theta over two ket one",
      block: true,
      $ ket(psi) = cos theta / 2 ket(0) + e^(i phi) sin theta / 2 ket(1). $,
    ) <eq:qubit>

    #tr[
      The angles place the state on the Bloch sphere of @fig:bloch, with #eq("ket zero", $ket(0)$)
      and #eq("ket one", $ket(1)$) at the poles.
    ][
      Kulmat sijoittavat tilan @fig:bloch[kuvan] Blochin pallolle, jonka napoina ovat
      #eq("ket zero", $ket(0)$) ja #eq("ket one", $ket(1)$).
    ]
  ],
  [#figure(bloch(), caption: tr[The Bloch sphere.][Blochin pallo.]) <fig:bloch>],
)

#tr[
  A transmon coupled to a resonator mode #eq("a", $a$) is described by the Jaynes--Cummings
  Hamiltonian
][
  Resonaattorimoodiin #eq("a", $a$) kytkettyä transmonia kuvaa Jaynesin--Cummingsin hamiltoniaani
]

#eq(
  "H sub JC equals hbar omega r a dagger a plus hbar omega q over two sigma z plus hbar g times a dagger sigma minus plus a sigma plus",
  block: true,
  $
    hat(H)_"JC" = hbar omega_r a^dagger a + (hbar omega_q) / 2 sigma_z
    + hbar g (a^dagger sigma_- + a sigma_+),
  $,
) <eq:jc>

#tr[
  where #eq("sigma plus and sigma minus", $sigma_plus.minus$) raise and lower the qubit and
  #eq("commutator of a and a dagger equals one", $[a, a^dagger] = 1$). Far from resonance,
  with detuning #eq("Delta equals omega q minus omega r, much greater than g", $Delta = omega_q - omega_r >> g$),
  the resonator frequency shifts by
  #eq(
    "plus or minus chi equals plus or minus g squared over Delta",
    $plus.minus chi = plus.minus g^2 \/ Delta$,
  )
  depending on the qubit state, which is how the qubit
  is read out. Expectation values and matrix elements come straight from the notation:
][
  missä #eq("sigma plus and sigma minus", $sigma_plus.minus$) nostavat ja laskevat kubitin tilaa ja
  #eq("commutator of a and a dagger equals one", $[a, a^dagger] = 1$). Kaukana
  resonanssista, kun epäviritys #eq("Delta equals omega q minus omega r, much greater than g", $Delta = omega_q - omega_r >> g$),
  resonaattorin taajuus siirtyy
  kubitin tilasta riippuen #eq("plus or minus chi equals plus or minus g squared over Delta", $plus.minus chi = plus.minus g^2 \/ Delta$),
  minkä avulla kubitti
  luetaan. Odotusarvot ja matriisialkiot syntyvät suoraan merkinnöistä:
]

#eq(
  "expectation value of sigma z equals the absolute square of the inner product of zero and psi minus the absolute square of the inner product of one and psi, which equals cosine theta; the matrix element of sigma x between one and zero equals one; and the projector onto psi equals one half times the identity plus bold r dot bold sigma",
  block: true,
  $
    expval(sigma_z) = abs(braket(0, psi))^2 - abs(braket(1, psi))^2 = cos theta, quad
    mel(1, sigma_x, 0) = 1, quad
    ketbra(psi) = 1 / 2 (bb(1) + vb(r) dot vb(sigma)).
  $,
)

#tr[
  #link("https://typst.app/universe/package/zero")[zero] sets the measured values, as in
  @tab:transmon: `ztable` aligns each column at the decimal point and the
  #eq("plus or minus", $plus.minus$), and
  quantities like #quan[5.212 GHz] or #zi.us(48.2) keep a thin space before the unit.
][
  #link("https://typst.app/universe/package/zero")[zero] latoo mitatut arvot, kuten
  @tab:transmon[taulukossa]: `ztable` tasaa sarakkeet desimaalierottimen ja
  #eq("plus or minus", $plus.minus$)-merkin
  kohdalta, ja suureissa kuten #quan[5.212 GHz] tai #zi.us(48.2) on kapea väli ennen yksikköä.
]

#figure(
  ztable(
    columns: 4,
    align: (left, left, center, left),
    format: (none, none, auto, none),
    table.header(..tr(
      ([Parameter], [Symbol], [Value], [Unit]),
      ([Suure], [Symboli], [Arvo], [Yksikkö]),
    )),
    tr[Qubit frequency][Kubitin taajuus],
    eq("omega q over 2 pi", $omega_q \/ 2 pi$),
    [5.2124+-0.0003],
    [GHz],
    tr[Resonator frequency][Resonaattorin taajuus],
    eq("omega r over 2 pi", $omega_r \/ 2 pi$),
    [7.0436+-0.0001],
    [GHz],
    tr[Coupling][Kytkentä],
    eq("g over 2 pi", $g \/ 2 pi$),
    [84.1+-0.9],
    [MHz],
    tr[Dispersive shift][Dispersiivinen siirtymä],
    eq("chi over 2 pi", $chi \/ 2 pi$),
    [-4.10+-0.05],
    [MHz],
    tr[Relaxation time][Relaksaatioaika],
    eq("T one", $T_1$),
    [48.2+-1.6],
    [µs],
    tr[Coherence time][Koherenssiaika],
    eq("T two star", $T_2^*$),
    [31+-4],
    [µs],
  ),
  caption: tr[Fitted parameters of a transmon read out through a resonator.][
    Resonaattorin kautta luetun transmonin sovitetut parametrit.
  ],
) <tab:transmon>

= #tr[Exercises][Tehtävät]

#tr[
  The homework layout (`title-block: false, numbering: none`) moves everything into the running
  header and makes each exercise a level 1 heading. Here they are level 2, under a section.
][
  Kotitehtäväasettelu (`title-block: false, numbering: none`) siirtää kaiken ylätunnisteeseen ja
  tekee jokaisesta tehtävästä ensimmäisen tason otsikon. Tässä ne ovat toisen tason otsikoita.
]

== #tr[Exercise 1][Tehtävä 1]

#tr[
  _A resonator has #eq("f zero equals 5 GHz", $f_0 = #quan[5 GHz]$) and #eq("Q equals 100", $Q = 100$).
  What is its bandwidth?_

  The bandwidth is the resonance frequency over the quality factor,
][
  _Resonaattorin #eq("f zero equals 5 GHz", $f_0 = #quan[5 GHz]$) ja #eq("Q equals 100", $Q = 100$).
  Mikä on sen kaistanleveys?_

  Kaistanleveys on resonanssitaajuus jaettuna hyvyysluvulla,
]

#eq(
  "Delta f equals f zero over Q, which is 5 GHz over 100",
  block: true,
  $ Delta f = f_0 / Q = #quan[5 GHz] / 100. $,
)

#callout(title: tr[Answer][Vastaus])[
  #eq("Delta f equals 50 MHz", $Delta f = #quan[50 MHz]$).
]

== #tr[Exercise 2][Tehtävä 2]

#tr[
  _Show that the curves in @fig:resonance fall to #eq("one over the square root of two", $1 \/ sqrt(2)$) at
  #eq("f equals f zero times one plus or minus one over two Q", $f = f_0 (1 plus.minus 1 \/ 2Q)$)._

  Substituting #eq("two Q times f minus f zero over f zero equals plus or minus one", $2 Q (f - f_0) \/ f_0 = plus.minus 1$) into the Lorentzian gives
][
  _Osoita, että @fig:resonance[kuvan] käyrät laskevat arvoon
  #eq("one over the square root of two", $1 \/ sqrt(2)$), kun
  #eq("f equals f zero times one plus or minus one over two Q", $f = f_0 (1 plus.minus 1 \/ 2Q)$)._

  Sijoittamalla #eq("two Q times f minus f zero over f zero equals plus or minus one", $2 Q (f - f_0) \/ f_0 = plus.minus 1$) Lorentzin käyrään saadaan
]

#eq(
  "the absolute value of S two one equals one over the square root of one plus plus or minus one squared, which equals one over the square root of two",
  block: true,
  $ abs(S_21) = 1 / sqrt(1 + (plus.minus 1)^2) = 1 / sqrt(2). $,
)

#todo(tr[Check the sign convention.][Tarkista etumerkkikäytäntö.])

= #tr[Conclusion][Yhteenveto]

#tr[
  Callouts, references, captions and list markers in each section take its color, which makes a
  long report easier to navigate: the six colors of the cycle cover six sections before they
  repeat.
][
  Jokaisen osion laatikot, viittaukset, kuvatekstit ja luettelomerkit ovat osion värisiä, mikä
  helpottaa pitkässä raportissa liikkumista: syklin kuusi väriä riittävät kuudelle osiolle ennen
  kuin ne toistuvat.
]
#lorem(40)

#tr[
  + Start from `template/main.typ`, or `uvx copier copy` for a full project.
  + Write, with `just watch` running.
  + Run `just check-pdf` before handing in.
][
  + Aloita tiedostosta `template/main.typ` tai koko projektista komennolla `uvx copier copy`.
  + Kirjoita, kun `just watch` on käynnissä.
  + Aja `just check-pdf` ennen palautusta.
]
