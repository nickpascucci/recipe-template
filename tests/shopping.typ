#import "../src/shopping.typ": *

#let summary(..ingredients) = aggregate(ingredients.pos()).map(item => (item.name, format-amounts(item)))

#assert.eq(ing("olive oil", 3, "tablespoons"), (
  name: "olive oil", qty: 3, unit: "tbsp", prep: none, aisle: none, buy: auto, called: (), note: none, optional: false,
))
#assert.eq(ing("lemon", 1).unit, none)
#assert.eq(ing("lemon", called: "zest").called, ("zest",))
#assert.eq(ing("Parmesan").qty, none)

// Same item and unit adds up; names match regardless of case.
#assert.eq(
  summary(ing("olive oil", 3, "tbsp"), ing("Olive Oil", 1, "tbsp")),
  (("olive oil", "4 tbsp"),),
)
// Compatible units convert to the largest unit that yields a measurable amount.
#assert.eq(summary(ing("oil", 1, "cup"), ing("oil", 8, "tbsp")), (("oil", "1\u{a0}1/2 cups"),))
#assert.eq(summary(ing("oil", 1, "tbsp"), ing("oil", 1, "tsp")), (("oil", "4 tsp"),))
#assert.eq(summary(ing("oil", 0.25, "cup"), ing("oil", 0.125, "cup")), (("oil", "6 tbsp"),))
#assert.eq(summary(ing("pork", 1, "lb"), ing("pork", 8, "oz")), (("pork", "1\u{a0}1/2 lb"),))
#assert.eq(summary(ing("flour", 1, "kg"), ing("flour", 5, "g")), (("flour", "1005 g"),))
// Incompatible units are listed side by side.
#assert.eq(summary(ing("butter", 2, "tbsp"), ing("butter", 4, "oz")), (("butter", "2 tbsp + 4 oz"),))
#assert.eq(summary(ing("lime", 2), ing("lime", 1)), (("lime", "3"),))
// Ranges add endpoint by endpoint.
#assert.eq(summary(ing("lime", (3, 4)), ing("lime", 1)), (("lime", "4–5"),))
// Unquantified uses are flagged only alongside a measured amount.
#assert.eq(summary(ing("salt", 0.5, "tsp"), ing("salt")), (("salt", "1/2 tsp + more"),))
#assert.eq(summary(ing("Parmesan"), ing("Parmesan")), (("Parmesan", ""),))
// Order of first appearance is preserved.
#assert.eq(summary(ing("b", 1), ing("a", 1), ing("b", 1)), (("b", "2"), ("a", "1")))

// `buy` excludes or replaces what goes on the shopping list.
#assert.eq(summary(ing("reserved fat", 1, "tbsp", buy: none)), ())
#assert.eq(
  summary(ing("chipotle chile", 1, buy: ing("chipotles in adobo", 1, "can"))),
  (("chipotles in adobo", "1 can"),),
)

// Aisle comes from the first use that names one.
#assert.eq(aggregate((ing("salt"), ing("salt", aisle: "Pantry"))).first().aisle, "Pantry")

// Known aisles follow store order, custom aisles follow, unlabelled items come last.
#assert.eq(
  by-aisle(aggregate((
    ing("misc"),
    ing("salt", aisle: "Pantry"),
    ing("foil", aisle: "Hardware"),
    ing("lime", aisle: "Produce"),
  ))).map(((aisle, items)) => (aisle, items.map(i => i.name))),
  (
    ("Produce", ("lime",)),
    ("Pantry", ("salt",)),
    ("Hardware", ("foil",)),
    ("Other", ("misc",)),
  ),
)

// Aisle sections split into two columns of similar height without reordering.
#let split-sizes(..counts) = split-columns(
  counts.pos().enumerate().map(((i, n)) => (str(i), range(n))),
).map(column => column.map(((aisle, _)) => aisle))

#assert.eq(split-sizes(), ((), ()))
#assert.eq(split-sizes(3), (("0",), ()))
#assert.eq(split-sizes(3, 3), (("0",), ("1",)))
#assert.eq(split-sizes(5, 2, 1, 8, 4), (("0", "1", "2"), ("3", "4")))
#assert.eq(split-sizes(1, 9, 1), (("0", "1"), ("2",)))

// Purchase notes and optional flags reach the shopping list.
#let item(..ingredients) = aggregate(ingredients.pos()).first()

#assert.eq(item(ing("cayenne", optional: true)).optional, true)
#assert.eq(item(ing("salt")).optional, false)
#assert.eq(item(ing("salt")).notes, ())
// An item is optional only when every use of it is.
#assert.eq(item(ing("onion", optional: true), ing("onion", 1)).optional, false)
#assert.eq(item(ing("onion", 1), ing("onion", optional: true)).optional, false)
// Each distinct note is kept once, in order of use.
#assert.eq(
  item(
    ing("fish sauce", note: "or soy sauce"),
    ing("fish sauce"),
    ing("fish sauce", note: "Thai"),
    ing("fish sauce", note: "or soy sauce"),
  ).notes,
  ("or soy sauce", "Thai"),
)
// A substitute purchase brings its own note and keeps the use's optional flag.
#let substitute = item(
  ing("chipotle", 1, note: "unused", optional: true, buy: ing("chipotles", 1, "can", note: "in adobo")),
)
#assert.eq((substitute.notes, substitute.optional), (("in adobo",), true))
