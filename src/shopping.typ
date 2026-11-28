/// Ingredient records and their aggregation into a shopping list.

#import "highlight.typ": as-terms
#import "quantity.typ": format-qty, normalize-unit

/// One use of an ingredient.
///
/// - name: what to buy; uses with the same name (ignoring case) are combined.
/// - amount: optional quantity (number or `(low, high)`), then optional unit.
/// - prep: mise en place instruction, shown only on the ingredient cards.
/// - aisle: shopping list section, e.g. "Produce".
/// - buy: `auto` shops for this ingredient as written, `none` leaves it off
///   the list, and another `ing(..)` is listed in its place.
/// - called: other words the method uses for it (string or array); mentions are
///   highlighted in the bowl's color, as is `name`.
/// - note: advice for choosing it, such as a substitute or weight, shown on both
///   the ingredient cards and the shopping list.
/// - optional: marks it as optional in both places.
#let ing(
  name,
  ..amount,
  prep: none,
  aisle: none,
  buy: auto,
  called: (),
  note: none,
  optional: false,
) = {
  assert(amount.named() == (:), message: "unknown ing() argument: " + repr(amount.named()))
  let positional = amount.pos()
  assert(positional.len() <= 2, message: "ing() takes at most a quantity and a unit: " + name)
  let qty = positional.at(0, default: none)
  if type(qty) == array {
    assert(
      qty.len() == 2 and qty.first() <= qty.last(),
      message: "a quantity range must be (low, high): " + name,
    )
  } else {
    assert(
      qty == none or type(qty) in (int, float),
      message: "quantity must be a number, (low, high), or none: " + name,
    )
  }
  (
    name: name,
    qty: qty,
    unit: normalize-unit(positional.at(1, default: none)),
    prep: prep,
    aisle: aisle,
    buy: buy,
    called: as-terms(called),
    note: note,
    optional: optional,
  )
}

// Size of each unit in terms of the smallest unit of its family.
#let families = (
  (tsp: 1, tbsp: 3, "fl oz": 6, cup: 48, pt: 96, qt: 192, gal: 768),
  (oz: 1, lb: 16),
  (ml: 1, l: 1000),
  (g: 1, kg: 1000),
)

// Units a total may be converted down to even when no ingredient used them.
#let fallback-units = ("tsp", "tbsp", "cup", "oz", "ml", "g")

// Fraction denominators a cook can measure in each unit.
#let denominators = (
  tsp: (1, 2, 4, 8),
  tbsp: (1, 2),
  cup: (1, 2, 3, 4),
  g: (1,),
  ml: (1,),
  kg: (1, 2, 4, 10),
  l: (1, 2, 4, 10),
)

#let measurable(value, unit) = denominators.at(unit, default: (1, 2, 4)).any(d => {
  calc.abs(value * d - calc.round(value * d)) < 1e-6
})

#let family-of(unit) = {
  if unit == none { return none }
  families.position(family => unit in family)
}

// Expresses a `(low, high)` total, in base units, in the largest unit that
// gives a measurable amount.
#let convert(total, family, used) = {
  let sizes = families.at(family)
  let largest = calc.max(..used.map(unit => sizes.at(unit)))
  let candidates = sizes
    .pairs()
    .filter(((unit, size)) => size <= largest and (unit in used or unit in fallback-units))
    .sorted(key: ((_, size)) => -size)
  let (unit, size) = candidates.find(((unit, size)) => {
    total.all(value => measurable(value / size, unit))
  })
  if unit == none { (unit, size) = candidates.last() }
  let (low, high) = total.map(value => value / size)
  (qty: if low == high { low } else { (low, high) }, unit: unit)
}

/// Combines ingredient uses into one item per name, in order of first use.
/// Each item is `(name, aisle, amounts, more, notes, optional)`: `amounts` holds
/// one `(qty, unit)` per incompatible unit, `more` marks an additional
/// unmeasured use, `notes` lists each distinct note, and `optional` is true when
/// every use is optional.
#let aggregate(ingredients) = {
  let items = (:)
  for use in ingredients {
    let bought = if use.buy == auto { use } else { use.buy }
    if bought == none { continue }

    let key = lower(bought.name)
    let item = items.at(key, default: (
      name: bought.name, aisle: none, buckets: (:), more: false, notes: (), optional: true,
    ))
    item.optional = item.optional and use.optional
    if bought.note != none and bought.note not in item.notes { item.notes.push(bought.note) }
    if item.aisle == none {
      item.aisle = if bought.aisle != none { bought.aisle } else { use.aisle }
    }

    if bought.qty == none {
      item.more = true
    } else {
      let family = family-of(bought.unit)
      let id = if family != none { "family:" + str(family) } else { "unit:" + repr(bought.unit) }
      let bucket = item.buckets.at(id, default: (family: family, unit: bought.unit, used: (), total: (0, 0)))
      let (low, high) = if type(bought.qty) == array { bought.qty } else { (bought.qty, bought.qty) }
      let size = if family != none { families.at(family).at(bought.unit) } else { 1 }
      bucket.total = (bucket.total.first() + low * size, bucket.total.last() + high * size)
      if bought.unit not in bucket.used { bucket.used.push(bought.unit) }
      item.buckets.insert(id, bucket)
    }
    items.insert(key, item)
  }

  items.values().map(item => (
    name: item.name,
    aisle: item.aisle,
    amounts: item.buckets.values().map(bucket => {
      if bucket.family != none {
        convert(bucket.total, bucket.family, bucket.used)
      } else {
        let (low, high) = bucket.total
        (qty: if low == high { low } else { (low, high) }, unit: bucket.unit)
      }
    }),
    more: item.more,
    notes: item.notes,
    optional: item.optional,
  ))
}

#let aisle-order = ("Produce", "Meat & Seafood", "Dairy & Eggs", "Bakery", "Pantry", "Spices")

/// Groups aggregated items into `(aisle, items)` pairs in store order, with
/// unrecognized aisles next and items without an aisle under "Other".
#let by-aisle(items) = {
  let label(item) = if item.aisle == none { "Other" } else { item.aisle }
  let present = items.map(label).dedup()
  let ordered = (
    aisle-order.filter(aisle => aisle in present)
      + present.filter(aisle => aisle not in aisle-order and aisle != "Other")
      + present.filter(aisle => aisle == "Other")
  )
  ordered.map(aisle => (aisle, items.filter(item => label(item) == aisle)))
}

/// Total amount of an aggregated item, e.g. "1/2 tsp + more".
#let format-amounts(item) = {
  let parts = item.amounts.map(amount => format-qty(amount.qty, amount.unit))
  if item.more and parts.len() > 0 { parts.push("more") }
  parts.join(" + ", default: "")
}

/// Splits `(aisle, items)` pairs into two columns of similar height, keeping
/// their order.
#let split-columns(sections) = {
  // A section heading takes about as much room as two items.
  let height(part) = part.map(((_, items)) => items.len() + 2).sum(default: 0)
  let best = sections.len()
  let tallest = height(sections)
  for cut in range(sections.len()).rev() {
    let candidate = calc.max(height(sections.slice(0, cut)), height(sections.slice(cut)))
    if candidate < tallest {
      best = cut
      tallest = candidate
    }
  }
  (sections.slice(0, best), sections.slice(best))
}
