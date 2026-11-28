/// Color coding that ties ingredient mentions in the method to their mise en
/// place bowl.

#import "quantity.typ": format-qty

// Red, blue, yellow, green, purple and orange tints at similar lightness, so
// black text reads equally well on each. Gray is left for the timing callouts.
#let palette = (
  "#f6cbc6", "#c9dcf0", "#f4e6a2", "#cfe8c8", "#e0d1ee", "#f9d6ad",
).map(rgb)

/// Palette positions for `count` bowls in order of use. Neighbouring bowls, and
/// each `(a, b)` pair in `conflicts`, get different colors where the palette
/// allows. A bowl takes the least recently used color still free.
#let assign-colors(count, conflicts) = {
  let colors = ()
  let last-used = palette.map(_ => -1)
  for bowl in range(count) {
    let rivals = conflicts
      .filter(pair => bowl in pair)
      .map(((a, b)) => if a == bowl { b } else { a })
    if bowl > 0 { rivals.push(bowl - 1) }
    let taken = rivals.filter(other => other < bowl).map(other => colors.at(other))
    let by-age = range(palette.len()).sorted(key: color => last-used.at(color))
    let free = by-age.filter(color => color not in taken)
    let color = free.at(0, default: by-age.first())
    colors.push(color)
    last-used.at(color) = bowl
  }
  colors
}

/// Normalizes a `called:` argument, a string or array of strings, to an array.
#let as-terms(called) = if type(called) == str { (called,) } else { called }

#let canonical(term) = lower(term).replace(regex("\s+"), " ")

/// Maps each term a step may mention to the position of its bowl. Terms are the
/// titles, ingredient names and `called` aliases of bowls used up to and
/// including `step`; a repeated term belongs to the most recent bowl.
#let mentions(bowls, step) = {
  let terms = (:)
  for (index, bowl) in bowls.enumerate() {
    if bowl.step > step { continue }
    let title = bowl.at("name", default: none)
    let ingredients = bowl.items.map(use => (use.name,) + use.called).join(default: ())
    let names = (title,).filter(name => name != none) + bowl.called + ingredients
    for name in names {
      terms.insert(canonical(name), index)
    }
  }
  terms
}

#let term-pattern(term) = {
  let escaped = term
    .replace(regex("[\\\\.+*?()|\\[\\]{}^$]"), found => "\\" + found.text)
    .replace(" ", "\\s+")
  // A word boundary only makes sense next to a word character.
  let before = if term.starts-with(regex("\w")) { "\\b" } else { "" }
  let after = if term.ends-with(regex("\w")) { "\\b" } else { "" }
  before + escaped + after
}

/// Case-insensitive regex source matching any of the terms, preferring longer
/// ones, or `none` without terms.
#let mention-pattern(terms) = {
  if terms.len() == 0 { return none }
  let longest-first = terms.sorted(key: term => -term.len())
  "(?i)(?:" + longest-first.map(term-pattern).join("|") + ")"
}

#let mark(color, body) = highlight(
  fill: color,
  top-edge: "ascender",
  bottom-edge: "descender",
  extent: 1pt,
  radius: 2pt,
  body,
)

/// Highlights the mentions in `body`, given the result of `mentions` and the
/// bowls' colors.
#let highlight-mentions(body, terms, colors) = {
  let pattern = mention-pattern(terms.keys())
  if pattern == none { return body }
  show regex(pattern): found => mark(colors.at(terms.at(canonical(found.text))), found)
  body
}

// The words of `body`, with each inline amount as its term.
#let words(body) = {
  if type(body) == str { body }
  else if body.func() == metadata { if type(body.value) == str { " " + body.value + " " } else { " " } }
  else if body.has("text") { words(body.text) }
  else if body.has("children") { body.children.map(words).join(default: "") }
  else if body.has("body") { words(body.body) }
  else { " " }
}

/// Positions of the bowls that `body`, the text of `step`, names, in order.
#let named-bowls(bowls, step, body) = {
  let terms = mentions(bowls, step)
  let pattern = mention-pattern(terms.keys())
  if pattern == none { return () }
  words(body).matches(regex(pattern)).map(found => terms.at(canonical(found.text))).dedup().sorted()
}

/// Resolves a term in `step` to the one measured ingredient it names, as
/// `(bowl, use)`: the bowl's position and the `ing(..)` value. Returns `(error)`
/// when no such ingredient exists.
#let find-use(bowls, step, term) = {
  let refuse(reason) = (error: "step " + str(step) + ": " + reason + ": " + repr(term))
  let wanted = canonical(term)
  let index = mentions(bowls, step).at(wanted, default: none)
  if index == none { return refuse("no ingredient used so far is called") }
  let uses = bowls.at(index).items.filter(use => {
    wanted in ((use.name,) + use.called).map(canonical)
  })
  if uses.len() != 1 { return refuse("not a single ingredient") }
  if uses.first().qty == none { return refuse("no quantity to state for") }
  (bowl: index, use: uses.first())
}

/// Replaces each `qty(..)` in a step's `body` with the amount and ingredient.
#let state-amounts(body, bowls, step) = {
  show <recipe-qty>: placeholder => {
    let found = find-use(bowls, step, placeholder.value)
    assert("error" not in found, message: found.at("error", default: ""))
    let amount = format-qty(found.use.qty, found.use.unit).replace(" ", "\u{a0}")
    box(mark(bowls.at(found.bowl).color)[*#amount*~#placeholder.value])
  }
  body
}
