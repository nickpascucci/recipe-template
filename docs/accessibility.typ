// The annotated accessibility guide: pages of the sample recipe with numbered
// callouts over each feature, and notes keyed to the numbers. Build it with
// docs/build.sh, which renders the pages and records where features landed.

#let sample = json("/build/docs/sample.json")
#let tacos = json("/build/docs/tacos-al-pastor.json")

// The recipe's paper, as rendered.
#let page-size = (width: sample.size.width * 1pt, height: sample.size.height * 1pt)
#let margin = 0.45in
// A page image as tall as the guide page allows.
#let page-width = (page-size.width - 2 * margin) * (page-size.width / page-size.height)

// Saturated, so the markers stand apart from the pale bowl tints.
#let accent = rgb("#b5006e")
#let muted = luma(90)

#set document(title: "Recipe template: accessibility features")
// The recipe's paper turned sideways: a page image on the left, notes on the right.
#set page(width: page-size.height, height: page-size.width, margin: margin)
#set text(font: ("Atkinson Hyperlegible", "Libertinus Serif"), size: 9.5pt, features: ("frac",))
#set par(justify: false, leading: 0.5em)
// Keeps short code such as `optional: true` on one line.
#show raw: box

#let marker(number) = circle(
  radius: 7.5pt,
  fill: accent,
  stroke: 1.2pt + white,
  inset: 0pt,
  align(center + horizon, text(fill: white, weight: "bold", size: 8.5pt, str(number))),
)

// The first entry of `list` matching `test`, failing with `what` if none does.
#let pick(list, what, test: _ => true) = {
  let found = list.filter(test)
  assert(found.len() > 0, message: "no " + what + " in the sample")
  found.first()
}

/// A page image `width` wide with a marker at each `(number, point, dx, dy)`,
/// where `point` has page coordinates in points and `dx`, `dy` nudge the marker
/// off the feature. A mark with `dx: "margin"` sits in the right margin at the
/// feature's line, with a leader running under the line to the feature, for
/// features inside running text. `clip` crops to `(x, y, width, height)` in
/// page points.
#let annotated(path, width, marks, clip: none) = {
  let region = if clip == none { (x: 0, y: 0, width: sample.size.width, height: sample.size.height) } else { clip }
  let scale = width / (region.width * 1pt)
  box(
    width: width,
    height: region.height * 1pt * scale,
    clip: true,
    stroke: 0.5pt + luma(170),
    {
      let at(point) = (
        x: (point.x - region.x) * 1pt * scale,
        y: (point.y - region.y) * 1pt * scale,
      )
      // Both dimensions are set: an image taller than its box is otherwise
      // fitted to the box and cropped about its center.
      place(
        top + left,
        dx: -region.x * 1pt * scale,
        dy: -region.y * 1pt * scale,
        image(path, width: page-size.width * scale, height: page-size.height * scale),
      )
      for (number, point, dx, dy) in marks {
        let (x, y) = at(point)
        if dx == "margin" {
          let edge = (region.width - 0.55in / 1pt / 2 - region.x) * 1pt * scale
          let under = y + dy
          place(top + left, line(start: (x, under), end: (edge, under), stroke: 0.7pt + accent))
          place(top + left, dx: x - 1.5pt, dy: under - 1.5pt, circle(radius: 1.5pt, fill: accent))
          place(top + left, dx: edge - 7.5pt, dy: under - 7.5pt, marker(number))
        } else {
          place(top + left, dx: x + dx - 7.5pt, dy: y + dy - 7.5pt, marker(number))
        }
      }
    },
  )
}

#let notes(entries) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.6em,
  row-gutter: 0.7em,
  ..entries.map(((number, title, body)) => (
    marker(number),
    pad(top: 1.5pt)[*#title.* #text(fill: muted, body)],
  )).join(),
)

#let spread(heading, image, entries) = grid(
  columns: (auto, 1fr),
  column-gutter: 0.35in,
  image,
  {
    text(size: 1.7em, weight: "bold", heading)
    v(0.1em)
    text(fill: muted)[Numbered markers on the page correspond to the notes below.]
    v(0.4em)
    if type(entries) == array { notes(entries) } else { entries }
  },
)

// Page 1: the cooking side.

#let cooking = sample.anchors.filter(it => it.page == 1)
#let on-page-one(list) = list.filter(it => it.page == 1)
#let first-bowl = pick(cooking, "bowl", test: it => it.value.kind == "bowl")
#let second-step = pick(cooking, "second step", test: it => it.value.kind == "step" and it.value.step == 2)
#let callout(kind) = pick(on-page-one(sample.callouts), kind, test: it => it.value == kind)
// The third mention of the chicken, on its own line in step 1.
#let mention = on-page-one(sample.highlights).filter(it => it.text == "chicken").at(2)
#let amount = pick(on-page-one(sample.highlights), "inline amount", test: it => it.text.contains("tsp"))
#let title = (x: 0.55in / 1pt, y: 0.5in / 1pt)

#spread(
  "Cooking page",
  annotated("/build/docs/sample-1.svg", page-width, (
    (1, title, -10pt, 12pt),
    (2, sample.freezable.first(), -8pt, 9pt),
    (3, sample.time-note.first(), 98pt, 0pt),
    (4, sample.timeline.first(), -10pt, 3pt),
    (5, first-bowl, -14pt, 2pt),
    (6, mention, "margin", 8pt),
    (7, amount, "margin", 8pt),
    (8, pick(on-page-one(sample.checkboxes), "checkbox"), "margin", 7pt),
    (9, callout("timer"), -17pt, 4pt),
    (10, callout("ahead"), -17pt, 4pt),
    (11, callout("pause"), -17pt, 4pt),
    (12, callout("option"), -17pt, 4pt),
    (13, second-step, -11pt, -6pt),
  )),
  (
    (1, "Typeface and size", [Text is set in Atkinson Hyperlegible, a typeface designed for low vision. The template uses the largest size from 16 pt to 11 pt that fits, and adds a page before going below 11 pt.]),
    (2, "Freezable marker", [A blue snowflake follows the title when `freezable` is `true`.]),
    (3, "Time breakdown", [Hands-on and waiting totals print under the total time. They are calculated from `timeline`, or set with `time-note`.]),
    (4, "Timeline", [Phases are drawn to scale. Dark segments are hands-on time and gray segments are waiting time. Each label marks the start of its phase.]),
    (5, "Bowl placement", [Each `group` prints as a bowl level with the first step that uses it.]),
    (6, "Color coding", [Ingredient names in the method are highlighted in their bowl's fill color. Adjacent bowls, and bowls named in the same step, receive different colors.]),
    (7, "Inline amounts", [`qty` prints the amount in bold where the ingredient is added. Fractions with a font glyph (1/2, 1/4, 3/4) use it.]),
    (8, "Checkboxes", [Each list item prints with a checkbox. Write one action per item, starting with the verb.]),
    (9, "Timers", [`timer` prints the duration in bold, followed by the sign that the action is complete.]),
    (10, "Heads up", [`ahead` marks a task to start before the current step ends.]),
    (11, "Pauses", [`pause` marks a wait long enough to leave the kitchen.]),
    (12, "Options", [`option` sets each alternative method as a separate block within one step, so step numbers stay in a single sequence.]),
    (13, "Step numbers", [Each step begins below a horizontal rule with a large number.]),
  ),
)

#pagebreak()

// Page 2: the shopping list, and the continued marker from a longer recipe.

#let item(name) = pick(sample.items, name, test: it => it.value == name)
#let continued = tacos.continued.first()
// A strip across the foot of the tacos recipe's first page.
#let foot = (x: sample.size.width - 400, y: continued.y - 70, width: 400, height: 110)

#spread(
  "Shopping list",
  annotated("/build/docs/sample-2.svg", page-width, (
    (14, sample.aisles.first(), -15pt, 5pt),
    (15, item("olive oil"), -26pt, 3pt),
    (16, item("cannellini beans"), -26pt, 3pt),
    (17, item("crusty bread"), -26pt, 3pt),
    (18, item("lemon"), -26pt, 3pt),
  )),
  {
    notes((
      (14, "Aisle sections", [Items are grouped by each ingredient's `aisle:` and listed with checkboxes. The list is set in 12 pt.]),
      (15, "Combined amounts", [Uses of an ingredient with the same name are totaled. Two 1~tbsp uses of olive oil appear as 2~tbsp.]),
      (16, "Notes", [An ingredient's `note:`, such as a substitute or package size, prints under its name.]),
      (17, "Optional items", [An item is labelled optional when every use of it has `optional: true`.]),
      (18, "Purchased items", [`buy:` names the item to purchase. Lemon juice is bought as a lemon and combines with the lemon for wedges to make 2 lemons.]),
    ))
    v(1.2em)
    text(size: 1.2em, weight: "bold")[Multi-page recipes]
    v(0.3em)
    annotated("/build/docs/tacos-al-pastor-1.svg", page-size.height - 2 * margin - page-width - 0.35in, ((19, continued, -12pt, 9pt),), clip: foot)
    v(0.5em)
    notes(((19, "Continued marker", [A cooking page followed by another cooking page shows “Continued” and an arrow at its bottom right. Later cooking pages start on odd pages, so each prints on the front of a sheet.]),))
  },
)
