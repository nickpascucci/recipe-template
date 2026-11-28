/// Page layout: a cooking side followed by a shopping list on a reverse face.

#import "highlight.typ": as-terms, bowl-color, highlight-mentions, mentions
#import "quantity.typ": format-qty
#import "shopping.typ": aggregate, by-aisle, format-amounts, split-columns

/// A mise en place bowl: ingredients that go into the pot together.
///
/// - called: words the method uses for the bowl as a whole, e.g. "spices".
#let group(name, called: (), ..items) = {
  assert(items.named() == (:), message: "unknown group() argument: " + repr(items.named()))
  (kind: "group", name: name, called: as-terms(called), items: items.pos())
}

/// A recipe step: the groups it uses (in order of use), then its instructions.
#let step(..args) = {
  let positional = args.pos()
  assert(positional.len() > 0, message: "step() needs instructions")
  let body = positional.pop()
  assert(
    positional.all(g => type(g) == dictionary and g.at("kind", default: none) == "group"),
    message: "step() takes group(..) values followed by the instructions",
  )
  (kind: "step", groups: positional, body: body)
}

// Cooking side type sizes, largest first; the first that fits one page is used.
#let sizes = (12pt, 11.5pt, 11pt, 10.5pt, 10pt, 9.5pt, 9pt, 8.5pt, 8pt)

#let diets = (
  vegetarian: (label: "Vegetarian", color: rgb("#2f6b34")),
  carnivore: (label: "Carnivore", color: rgb("#9a3324")),
)

#let muted = luma(90)
#let rule-color = luma(180)

#let caps(body) = text(size: 0.75em, weight: "bold", tracking: 0.08em, fill: muted, upper(body))

#let section(title) = block(
  width: 100%,
  above: 1.1em,
  below: 0.7em,
  sticky: true,
  stroke: (bottom: 1.2pt + black),
  inset: (bottom: 0.35em),
  text(weight: "bold", tracking: 0.08em, upper(title)),
)

#let badge(label, fill: black) = box(
  fill: fill,
  radius: 2pt,
  inset: (x: 0.35em),
  outset: (top: 0.15em),
  text(fill: white, weight: "bold", bottom-edge: "descender", label),
)

#let header(title, source, facts) = {
  block(below: 0.8em, text(size: 2em, weight: "bold", par(leading: 0.4em, justify: false, title)))
  if source != none { block(below: 0.8em, text(size: 0.85em, fill: muted, source)) }
  block(
    width: 100%,
    stroke: (y: 0.6pt + rule-color),
    inset: (y: 0.6em),
    grid(
      columns: facts.map(fact => fact.at(2, default: auto)),
      column-gutter: 1fr,
      ..facts.map(((label, value, ..)) => stack(spacing: 0.5em, caps(label), value)),
    ),
  )
}

#let ingredient-line(use) = {
  let amount = format-qty(use.qty, use.unit)
  par(hanging-indent: 0.8em, justify: false, {
    if amount != "" [*#amount* ]
    use.name
    if use.prep != none { text(fill: muted)[, #emph(use.prep)] }
  })
}

#let bowl-card(bowl) = block(
  width: 100%,
  breakable: false,
  fill: bowl.color,
  stroke: 0.6pt + bowl.color.darken(20%),
  radius: 3pt,
  inset: 0.5em,
  {
    block(below: 0.6em, grid(
      columns: (auto, 1fr, auto),
      column-gutter: 0.5em,
      badge(bowl.letter),
      strong(bowl.name),
      text(size: 0.8em, fill: muted)[step #bowl.step],
    ))
    set par(leading: 0.45em, spacing: 0.5em)
    bowl.items.map(ingredient-line).join()
  },
)

#let method(steps, bowls) = {
  for (index, current) in steps.enumerate() {
    block(width: 100%, breakable: false, above: 0.7em, grid(
      columns: (1.8em, 1fr, 3.2em),
      column-gutter: 0.5em,
      text(size: 1.4em, weight: "bold", str(index + 1)),
      highlight-mentions(current.body, mentions(bowls, index + 1)),
      align(right, current.letters.map(badge).join(" ")),
    ))
  }
}

#let aisle-block(aisle, entries, breakable) = block(width: 100%, breakable: breakable, below: 1.4em, {
  section(aisle)
  for item in entries {
    block(above: 0.65em, breakable: false, grid(
      columns: (1.4em, 1fr, auto),
      column-gutter: 0.5em,
      box(width: 0.8em, height: 0.8em, stroke: 0.7pt, radius: 1pt),
      item.name,
      strong(format-amounts(item)),
    ))
  }
})

// Two balanced columns of whole aisles when that fits the page; otherwise the
// list flows from column to column, splitting aisles as needed.
#let shopping-side(heading, items) = layout(available => {
  let sections = by-aisle(items)
  let balanced = {
    heading
    grid(
      columns: (1fr, 1fr),
      column-gutter: 2em,
      ..split-columns(sections).map(column => {
        column.map(((aisle, entries)) => aisle-block(aisle, entries, false)).join()
      }),
    )
  }
  let height = measure(block(width: available.width, balanced), width: available.width).height
  if height <= available.height { return balanced }
  heading
  columns(2, gutter: 2em, sections.map(((aisle, entries)) => aisle-block(aisle, entries, true)).join())
})

/// Renders a recipe.
///
/// - time: total time; `time-note` can break it down.
/// - cost: estimated cost.
/// - equipment: array of major equipment.
/// - diet: "vegetarian" or "carnivore".
/// - steps: `step(..)` values in cooking order.
///
/// The cooking side shrinks its type to fit one page, and the shopping list
/// always starts on an even page so that duplex printing puts it on a reverse
/// face.
#let recipe(
  title: none,
  source: none,
  time: none,
  time-note: none,
  cost: none,
  equipment: none,
  diet: none,
  servings: none,
  paper: "us-letter",
  font: "Libertinus Serif",
  ..steps,
) = {
  for (name, value) in (title: title, time: time, cost: cost, equipment: equipment) {
    assert(value != none, message: "recipe() requires " + name)
  }
  assert(
    type(diet) == str and diet in diets,
    message: "diet must be one of: " + diets.keys().join(", "),
  )
  assert(type(equipment) == array, message: "equipment must be an array, e.g. (\"Stove\",)")
  assert(steps.named() == (:), message: "unknown recipe() argument: " + repr(steps.named()))

  // Letter the bowls in order of use and record which step each belongs to.
  let bowls = ()
  let lettered = ()
  for (index, current) in steps.pos().enumerate() {
    let letters = ()
    for g in current.groups {
      let letter = numbering("A", bowls.len() + 1)
      letters.push(letter)
      bowls.push((..g, letter: letter, color: bowl-color(bowls.len()), step: index + 1))
    }
    lettered.push((..current, letters: letters))
  }

  let facts = (
    ("Time", {
      strong(time)
      if time-note != none { linebreak(); text(size: 0.8em, fill: muted, time-note) }
    }),
    ("Cost", strong(cost)),
    ("Equipment", equipment.join(" · "), 32%),
    ("Diet", badge(diets.at(diet).label, fill: diets.at(diet).color)),
  )
  if servings != none { facts.push(("Serves", strong(servings))) }

  let cooking-side = {
    set par(leading: 0.5em, spacing: 0.6em)
    header(title, source, facts)
    section("Mise en place")
    grid(
      columns: (1fr, 1fr, 1fr),
      gutter: 0.6em,
      ..bowls.map(bowl-card),
    )
    section("Method")
    method(lettered, bowls)
  }

  set document(title: title)
  set page(paper: paper, margin: (x: 0.55in, y: 0.5in))
  set text(font: font, size: sizes.first(), lang: "en")

  layout(available => {
    let height(size) = measure(
      block(width: available.width, text(size: size, cooking-side)),
      width: available.width,
    ).height
    let size = sizes.find(size => height(size) <= available.height)
    text(size: if size == none { sizes.last() } else { size }, cooking-side)
  })

  pagebreak(to: "even")
  [#metadata("shopping") <recipe-shopping>]
  let shopping-heading = {
    block(below: 0.9em, text(size: 2em, weight: "bold")[Shopping List])
    block(below: 1.4em, text(fill: muted)[
      #title#if servings != none [ · serves #servings]
    ])
  }
  shopping-side(shopping-heading, aggregate(
    bowls.map(bowl => bowl.items).join(default: ()),
  ))
}
