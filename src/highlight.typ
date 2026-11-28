/// Color coding that ties ingredient mentions in the method to their mise en
/// place bowl.

#let palette = (
  "#ffd6d6", "#d6e8ff", "#fff1b8", "#d9f2d0", "#ead9ff", "#ffdfbf",
  "#c9f0ee", "#ffd6ee", "#e6e9b8", "#dcdcdc", "#eddccb", "#cfd3ff",
).map(rgb)

/// Fill color of the bowl at a zero-based position.
#let bowl-color(index) = palette.at(calc.rem(index, palette.len()))

/// Normalizes a `called:` argument, a string or array of strings, to an array.
#let as-terms(called) = if type(called) == str { (called,) } else { called }

#let canonical(term) = lower(term).replace(regex("\s+"), " ")

/// Maps each term a step may mention to the position of its bowl. Terms are the
/// ingredient names and `called` aliases of bowls used up to and including
/// `step`; a repeated term belongs to the most recent bowl.
#let mentions(bowls, step) = {
  let terms = (:)
  for (index, bowl) in bowls.enumerate() {
    if bowl.step > step { continue }
    let names = bowl.called + bowl.items.map(use => (use.name,) + use.called).join(default: ())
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

/// Highlights the mentions in `body`, given the result of `mentions`.
#let highlight-mentions(body, terms) = {
  let pattern = mention-pattern(terms.keys())
  if pattern == none { return body }
  show regex(pattern): found => highlight(
    fill: bowl-color(terms.at(canonical(found.text))),
    top-edge: "ascender",
    bottom-edge: "descender",
    extent: 1pt,
    radius: 2pt,
    found,
  )
  body
}
