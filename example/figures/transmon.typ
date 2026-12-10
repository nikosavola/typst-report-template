// A transmon: its circuit, and the anharmonic levels of its cosine potential.
#import "@preview/cetz:0.5.2"
#import "@preview/physica:0.9.8": hbar, ket
#import "../../theme/cycler.typ": cycle, eq, ink, ink-light, text-color
#import "../lang.typ": tr

// Phase in radians to cm, and energy in units of E_J to cm.
#let sx = 1.0
#let sy = 1.75
// E_J / E_C = 30: the levels of -E_J cos(phi) to fourth order in the phase.
#let e-c = 1 / 30
#let level(n) = (
  calc.sqrt(8 * e-c) * (n + 0.5) - e-c / 12 * (6 * n * n + 6 * n + 3)
)
#let level-colors = (cycle.blue, cycle.red, cycle.green, cycle.yellow)

#let transmon = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let label(pos, body, ..args) = content(pos, text(size: 0.85em, body), ..args)

  // Circuit: the shunt capacitance next to the junction, between two rails.
  let (top, bottom) = (3.3, 0.5)
  line((0, top), (2.6, top), stroke: 1.4pt + ink)
  line((0, bottom), (2.6, bottom), stroke: 1.4pt + ink)
  for x in (0, 2.6) {
    circle((x, top), radius: 0.07, fill: ink, stroke: none)
    circle((x, bottom), radius: 0.07, fill: ink, stroke: none)
  }
  let c = cycle.blue
  line((0.65, top), (0.65, 2.02), stroke: 1.2pt + c)
  line((0.25, 2.02), (1.05, 2.02), stroke: 2pt + c)
  line((0.25, 1.78), (1.05, 1.78), stroke: 2pt + c)
  line((0.65, 1.78), (0.65, bottom), stroke: 1.2pt + c)
  label((0.65, 0.05), text(fill: text-color(c), eq("C sub Sigma", $C_Sigma$)))
  let j = cycle.red
  line((1.95, top), (1.95, 2.25), stroke: 1.2pt + j)
  line((1.6, 2.25), (2.3, 1.55), stroke: 1.5pt + j)
  line((2.3, 2.25), (1.6, 1.55), stroke: 1.5pt + j)
  line((1.95, 1.55), (1.95, bottom), stroke: 1.2pt + j)
  label((1.95, 0.05), text(fill: text-color(j), eq("E sub J", $E_J$)))
  label((1.3, 4.0), tr[Circuit][Piiri])

  line((3.0, 1.9), (3.8, 1.9), stroke: 1pt + ink-light, mark: (end: "stealth", fill: ink-light))

  // Potential: the cosine well, the harmonic approximation and the first four levels.
  let x0 = 4.2 + calc.pi * sx
  let at(phi, e) = (x0 + phi * sx, 0.3 + e * sy)
  let n = 120
  let well = range(n + 1).map(i => {
    let phi = -calc.pi + 2 * calc.pi * i / n
    at(phi, 1 - calc.cos(phi))
  })
  let parabola = range(n + 1)
    .map(i => -2.2 + 4.4 * i / n)
    .map(phi => at(phi, phi * phi / 2))
    .filter(p => p.at(1) <= at(0, 2).at(1))
  line(at(-calc.pi - 0.15, 0), at(calc.pi + 0.25, 0), stroke: 0.7pt + ink-light, mark: (
    end: "stealth",
    fill: ink-light,
  ))
  label(at(calc.pi + 0.3, 0), eq("phi", $phi$), anchor: "west")
  line(..parabola, stroke: (paint: cycle.grey, thickness: 0.9pt, dash: "dashed"))
  line(..well, stroke: 1.6pt + ink)
  for i in range(4) {
    let e = level(i)
    let phi = calc.acos(1 - e).rad()
    let col = level-colors.at(i)
    line(at(-phi, e), at(phi, e), stroke: 1.5pt + col)
    label(
      at(phi + 0.12, e),
      text(fill: text-color(col), eq("ket " + str(i), $ket(#str(i))$)),
      anchor: "west",
    )
  }
  // Transition arrows, offset so they don't sit on the axis of symmetry.
  for (i, dx) in ((0, -0.2), (1, -0.2)) {
    line(
      at(dx, level(i)),
      at(dx, level(i + 1)),
      stroke: 0.9pt + ink,
      mark: (end: "stealth", start: "stealth", fill: ink, scale: 0.7),
    )
    label(
      at(dx - 0.08, (level(i) + level(i + 1)) / 2),
      eq("omega " + str(i) + str(i + 1), $omega_#(str(i) + str(i + 1))$),
      anchor: "east",
    )
  }
  label(at(0, 2.2), tr[Potential][Potentiaali] + [ #eq("minus E sub J cosine phi", $-E_J cos phi$)])

  // Callout: the anharmonicity that makes the lowest two levels a qubit.
  let bx = x0 + calc.pi * sx + 1.0
  rect(
    (bx, 1.0),
    (bx + 4.2, 3.0),
    radius: 0.1,
    fill: cycle.blue.transparentize(90%),
    stroke: 0.7pt + cycle.blue,
  )
  content(
    (bx + 2.1, 2.45),
    text(size: 0.85em, weight: "bold", fill: text-color(cycle.blue), tr[Anharmonicity][
      Epäharmonisuus
    ]),
  )
  content((bx + 2.1, 1.6), text(size: 0.85em, eq(
    "omega twelve minus omega zero one is approximately minus E sub C over hbar",
    $omega_12 - omega_01 approx -E_C \/ hbar$,
  )))
})
