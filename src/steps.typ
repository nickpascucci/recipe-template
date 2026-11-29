/// Building blocks for step instructions. Write a step's actions as a list, one
/// action per item; each prints with a checkbox.
///
/// Callouts are black and gray, leaving color to mean "ingredient".

/// An ingredient with its amount, such as "3 tbsp oil". `term` is the name or a
/// `called` alias of a single measured ingredient in this step or an earlier one.
#let qty(term) = [#metadata(term)<recipe-qty>]

#let checkbox = box(width: 0.75em, height: 0.75em, stroke: 0.07em + black, radius: 0.1em)[#metadata(none)<recipe-checkbox>]

#let icon(..shapes) = box(width: 1em, height: 1em, {
  for shape in shapes.pos() { place(shape) }
})

#let clock = icon(
  circle(radius: 0.46em, inset: 0em, stroke: 0.1em),
  line(start: (0.46em, 0.46em), end: (0.46em, 0.16em), stroke: 0.1em),
  line(start: (0.46em, 0.46em), end: (0.7em, 0.46em), stroke: 0.1em),
)

#let bars = icon(
  place(dx: 0.12em, rect(width: 0.26em, height: 0.92em, fill: black)),
  place(dx: 0.56em, rect(width: 0.26em, height: 0.92em, fill: black)),
)

#let pointer = icon(
  polygon(fill: black, (0.08em, 0.04em), (0.96em, 0.48em), (0.08em, 0.92em)),
)

// Drawn, as Atkinson Hyperlegible has no arrow glyph. Sits at x-height.
#let arrow = box(width: 1em, height: 0.7em, {
  place(line(start: (0.08em, 0.35em), end: (0.6em, 0.35em), stroke: 0.13em))
  place(polygon(fill: black, (0.52em, 0.08em), (0.95em, 0.35em), (0.52em, 0.62em)))
})

/// A six-armed snowflake, drawn since the font has none.
#let snowflake(size: 1em, paint: rgb("#1f5fa8")) = box(width: size, height: size, {
  let center = size / 2
  let at(from, angle, length) = (from.at(0) + length * calc.cos(angle), from.at(1) + length * calc.sin(angle))
  let stroke = (paint: paint, thickness: size * 0.08, cap: "round")
  let arm = size * 0.46
  for turn in range(6) {
    let angle = turn * 60deg
    place(line(start: (center, center), end: at((center, center), angle, arm), stroke: stroke))
    let fork = at((center, center), angle, arm * 0.55)
    for side in (-1, 1) {
      place(line(start: fork, end: at(fork, angle + side * 45deg, arm * 0.32), stroke: stroke))
    }
  }
})

// Background of the callouts that mark time passing.
#let shade = luma(225)

// `kind` tags the callout for the annotated guide in docs/.
#let callout(kind, symbol, body, ..style) = block(
  width: 100%,
  breakable: false,
  above: 0.45em,
  below: 0.45em,
  inset: 0.3em,
  radius: 0.2em,
  ..style,
  {
    [#metadata(kind)<recipe-callout>]
    grid(columns: (auto, 1fr), column-gutter: 0.6em, symbol, body)
  },
)

/// Something to time, with the sign that it is done:
/// `#timer("3–5 min")[until well browned]`.
#let timer(time, cue) = callout("timer", clock, fill: shade)[*#time* #cue]

/// A long wait where the cook can walk away:
/// `#pause("4–36 hr")[Refrigerate.]`.
#let pause(time, cue) = callout("pause", bars, fill: shade)[*Stop here · #time* \ #cue]

/// A warning to act before this step ends.
#let ahead(body) = callout("ahead", pointer, stroke: (paint: black, thickness: 0.1em, dash: "dashed"))[
  *Heads up:* #body
]

/// One of several alternative ways to do a step.
#let option(name, body) = block(
  width: 100%,
  above: 0.9em,
  below: 0.9em,
  inset: (left: 0.7em),
  stroke: (left: 0.25em + black),
  {
    [#metadata("option")<recipe-callout>]
    block(below: 0.6em, strong(name))
    body
  },
)
