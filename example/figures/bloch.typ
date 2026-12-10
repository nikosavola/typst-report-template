// A Bloch sphere with a qubit state, its polar angle theta and azimuth phi.
#import "@preview/cetz:0.5.2"
#import "@preview/physica:0.9.8": ket
#import "../../theme/cycler.typ": cycle, eq, ink, ink-light, text-color

// Orthographic view from azimuth 30deg and elevation 15deg, so x points out of the page.
#let r = 1.9
#let (az, el) = (30deg, 15deg)
#let proj((x, y, z)) = (
  r * (-x * calc.sin(az) + y * calc.cos(az)),
  r * (z * calc.cos(el) - (x * calc.cos(az) + y * calc.sin(az)) * calc.sin(el)),
)
#let sphere(theta, phi) = (
  calc.sin(theta) * calc.cos(phi),
  calc.sin(theta) * calc.sin(phi),
  calc.cos(theta),
)

// Not named theta and phi, which would shadow the symbols in the labels.
#let bloch(polar: 55deg, azimuth: 60deg, color: cycle.green) = cetz.canvas(length: 1cm, {
  import cetz.draw: *
  let label(pos, body, ..args) = content(pos, text(size: 0.85em, body), ..args)
  let thin = 0.6pt + ink-light
  let back = (paint: ink-light, thickness: 0.6pt, dash: "dashed")

  circle((0, 0), radius: r, fill: color.transparentize(92%), stroke: 0.9pt + ink)
  // The equator, dashed where it runs behind the sphere.
  let half(from) = range(46).map(i => proj(sphere(90deg, from + 180deg * i / 45)))
  line(..half(az + 90deg), stroke: back)
  line(..half(az - 90deg), stroke: thin)

  for (tip, name) in (
    ((1.35, 0, 0), eq("x", $x$)),
    ((0, 1.35, 0), eq("y", $y$)),
    ((0, 0, 1.3), eq("z", $z$)),
  ) {
    line((0, 0), proj(tip), stroke: thin, mark: (end: "stealth", fill: ink-light, scale: 0.6))
    label(proj(tip.map(c => c * 1.1)), name)
  }
  circle(proj((0, 0, 1)), radius: 0.05, fill: ink, stroke: none)
  circle(proj((0, 0, -1)), radius: 0.05, fill: ink, stroke: none)
  label(proj((0, 0, 1)), eq("ket zero", $ket(0)$), anchor: "south-west", padding: 0.08)
  label(proj((0, 0, -1)), eq("ket one", $ket(1)$), anchor: "north-west", padding: 0.08)

  // The state, its shadow on the equator, and the two angles.
  let tip = sphere(polar, azimuth)
  let foot = (tip.at(0), tip.at(1), 0)
  line((0, 0), proj(foot), stroke: back)
  line(proj(tip), proj(foot), stroke: back)
  let theta-arc = range(21).map(i => proj(sphere(polar * i / 20, azimuth).map(c => c * 0.4)))
  let phi-arc = range(21).map(i => proj(sphere(90deg, azimuth * i / 20).map(c => c * 0.4)))
  line(..theta-arc, stroke: 0.8pt + text-color(color))
  line(..phi-arc, stroke: 0.8pt + text-color(color))
  label(proj(sphere(polar / 2, azimuth).map(c => c * 0.55)), text(fill: text-color(color), eq(
    "theta",
    $theta$,
  )))
  label(proj(sphere(90deg, azimuth / 2).map(c => c * 0.62)), text(fill: text-color(color), eq(
    "phi",
    $phi$,
  )))
  line((0, 0), proj(tip), stroke: 1.6pt + text-color(color), mark: (
    end: "stealth",
    fill: text-color(color),
  ))
  circle(proj(tip), radius: 0.06, fill: text-color(color), stroke: none)
  label(
    proj(tip),
    text(fill: text-color(color), eq("ket psi", $ket(psi)$)),
    anchor: "south-west",
    padding: 0.1,
  )
})
