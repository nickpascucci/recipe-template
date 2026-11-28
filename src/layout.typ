/// Page layout: cooking pages on front faces, with a shopping list on the back
/// of the first.

#import "fit.typ": paginate, pick-fit
#import "highlight.typ": as-terms, bowl-color, highlight-mentions, mentions
#import "quantity.typ": format-qty
#import "shopping.typ": aggregate, by-aisle, format-amounts, split-columns

/// A mise en place bowl: ingredients that go into the pot together.
///
/// - name: title printed on the bowl.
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

// Cooking side type sizes, largest first. The last is the smallest comfortable
// to read at the counter.
#let sizes = (12pt, 11.5pt, 11pt)

#let margins = (x: 0.55in, y: 0.5in)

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

// Marks where a bowl or step landed, for placement checks.
#let anchor(kind, step) = [#metadata((kind: kind, step: step)) <recipe-anchor>]

#let bowl-card(bowl) = block(
  width: 100%,
  breakable: false,
  fill: bowl.color,
  stroke: 0.6pt + bowl.color.darken(20%),
  radius: 3pt,
  inset: 0.5em,
  {
    anchor("bowl", bowl.step)
    block(below: 0.6em, strong(bowl.name))
    set par(leading: 0.45em, spacing: 0.5em)
    bowl.items.map(ingredient-line).join()
  },
)

// Width of the mise en place column, and of that column in a row where bowls sit
// two abreast.
#let mise-width = 36%
#let wide-mise-width = 52%

// Three tracks, so that a row's bowls may take one (narrow) or two (wide) and
// its instructions take the rest.
#let method-grid(bowl-columns, ..args) = grid(
  columns: (
    mise-width,
    if bowl-columns == 2 { wide-mise-width - mise-width - 1em } else { 0pt },
    1fr,
  ),
  column-gutter: 1em,
  inset: (y: 0.35em),
  ..args,
)

// The bowls a step introduces, beside its instructions. With two bowl columns,
// a step with several bowls widens its row and places them two abreast.
#let step-row(number, current, bowls, bowl-columns, breakable) = {
  let cards = bowls.filter(bowl => bowl.step == number).map(bowl-card)
  let wide = bowl-columns == 2 and cards.len() > 1
  (
    grid.cell(
      colspan: if wide { 2 } else { 1 },
      breakable: breakable,
      if wide {
        grid(columns: (1fr, 1fr), gutter: 0.4em, ..cards)
      } else {
        cards.join(default: [])
      },
    ),
    grid.cell(
      colspan: if wide { 1 } else { 2 },
      breakable: breakable,
      // The inset matches a bowl card's so that first lines sit level.
      block(width: 100%, breakable: false, inset: (y: 0.5em), {
        anchor("step", number)
        grid(
          columns: (1.8em, 1fr),
          column-gutter: 0.5em,
          text(size: 1.4em, weight: "bold", str(number)),
          highlight-mentions(current.body, mentions(bowls, number)),
        )
      }),
    ),
  )
}

// One row per numbered step. `tall(row)` reports whether a row must be allowed
// to break across pages.
#let method(numbers, steps, bowls, bowl-columns, tall) = block(above: 1.1em, method-grid(
  bowl-columns,
  stroke: (_, y) => if y > 0 and y < numbers.len() { (bottom: 0.5pt + rule-color) },
  grid.header(section("Mise en place"), grid.cell(colspan: 2, section("Method"))),
  ..numbers.map(number => {
    let row(breakable) = step-row(number, steps.at(number - 1), bowls, bowl-columns, breakable)
    row(tall(row(true)))
  }).join(default: ()),
))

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
/// The cooking side shrinks its type, then places bowls two abreast, to fit one
/// page. A longer recipe runs onto further pages at a readable size.
///
/// Print double-sided. The shopping list is always page 2, backing the first
/// sheet, and further cooking pages start on odd pages, so every cooking page
/// can lie face up.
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

  // Color the bowls in order of use and record which step each belongs to.
  let bowls = ()
  for (index, current) in steps.pos().enumerate() {
    for g in current.groups {
      bowls.push((..g, color: bowl-color(bowls.len()), step: index + 1))
    }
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

  set document(title: title)
  set page(paper: paper, margin: margins)
  set text(font: font, size: sizes.first(), lang: "en")

  let shopping-heading = {
    block(below: 0.9em, text(size: 2em, weight: "bold")[Shopping List])
    block(below: 1.4em, text(fill: muted)[
      #title#if servings != none [ · serves #servings]
    ])
  }

  // Page breaks are only allowed outside containers, so the page area comes from
  // the page settings instead of `layout()`.
  context {
    let available = (
      width: page.width - 2 * margins.x,
      height: page.height - 2 * margins.y,
    )
    let sized(size, body) = block(width: available.width, {
      set par(leading: 0.5em, spacing: 0.6em)
      text(size: size, body)
    })
    let height(body) = measure(body, width: available.width).height

    // A cooking page holding the numbered steps, under the title on the first.
    let cooking-page(fit, numbers, first) = {
      // A row taller than most of a page cannot be kept in one piece.
      let tall(row) = {
        let row-height = height(sized(fit.size, method-grid(fit.columns, ..row)))
        row-height > available.height * 0.75
      }
      sized(fit.size, {
        if first { header(title, source, facts) }
        method(numbers, steps.pos(), bowls, fit.columns, tall)
      })
    }

    let every = range(1, steps.pos().len() + 1)
    let fits(fit) = height(cooking-page(fit, every, true)) <= available.height
    let fit = pick-fit(sizes, (columns, size) => fits((columns: columns, size: size)))

    let pages = (every,)
    if not fits(fit) {
      let room(first) = available.height - height(cooking-page(fit, (), first))
      let rows = every.map(number => {
        let row = step-row(number, steps.pos().at(number - 1), bowls, fit.columns, false)
        // Measured without the column headings, which `room` accounts for.
        height(sized(fit.size, method-grid(fit.columns, ..row)))
      })
      pages = paginate(rows, room(true), room(false))
        .map(indices => indices.map(index => every.at(index)))
    }

    cooking-page(fit, pages.first(), true)

    pagebreak()
    [#metadata("shopping") <recipe-shopping>]
    shopping-side(shopping-heading, aggregate(
      bowls.map(bowl => bowl.items).join(default: ()),
    ))

    for numbers in pages.slice(1) {
      pagebreak(to: "odd")
      cooking-page(fit, numbers, false)
    }
  }
}
