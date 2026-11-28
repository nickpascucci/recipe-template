#import "../src/highlight.typ": *
#import "../src/shopping.typ": ing
#import "../src/steps.typ": qty

#assert.eq(as-terms(()), ())
#assert.eq(as-terms("sprouts"), ("sprouts",))
#assert.eq(as-terms(("zest", "lemon")), ("zest", "lemon"))

#let bowl(step, called: (), name: none, ..items) = {
  (step: step, name: name, called: called, items: items.pos())
}
#let bowls = (
  bowl(1, ing("Brussels sprouts", called: "sprouts")),
  bowl(2, called: ("spices",), ing("black pepper", called: "pepper"), ing("olive oil", called: "oil")),
  bowl(3, ing("olive oil", called: "oil")),
)

// A step sees the names and aliases of bowls used up to and including it.
#assert.eq(mentions(bowls, 1), ("brussels sprouts": 0, "sprouts": 0))
#assert.eq(mentions(bowls, 2), (
  "brussels sprouts": 0, "sprouts": 0,
  "spices": 1, "black pepper": 1, "pepper": 1, "olive oil": 1, "oil": 1,
))
// A bowl's title names it without being listed in `called`.
#assert.eq(
  mentions((bowl(1, name: "Seasoned butter", ing("butter")),), 1),
  ("seasoned butter": 0, "butter": 0),
)

// The most recent bowl claims a repeated term.
#assert.eq(mentions(bowls, 3).at("oil"), 2)
#assert.eq(mentions(bowls, 3).at("pepper"), 1)

#assert.eq(mention-pattern(()), none)
#let found(terms, text) = text.matches(regex(mention-pattern(terms))).map(m => m.text)
// Matching ignores case and respects word boundaries.
#assert.eq(found(("oil",), "Oil the foil, then boil the oil."), ("Oil", "oil"))
// The longest term wins where terms overlap.
#assert.eq(
  found(("pepper", "pepper flakes"), "pepper flakes and pepper"),
  ("pepper flakes", "pepper"),
)
// Punctuation in a name is literal, including at either end.
#assert.eq(found(("gnocchi (18 oz)",), "the gnocchi (18 oz), seared"), ("gnocchi (18 oz)",))
#assert.eq(found(("half.half",), "halfxhalf half.half"), ("half.half",))
// A term broken across lines still matches.
#assert.eq(found(("pepper flakes",), "pepper\nflakes"), ("pepper\nflakes",))

// A small set of muted tints, each distinct from the others at a glance.
#assert.eq(palette.len(), 6)

// Without conflicts, colors cycle, so neighbouring bowls differ.
#assert.eq(assign-colors(3, ()), (0, 1, 2))
#assert.eq(assign-colors(8, ()), (0, 1, 2, 3, 4, 5, 0, 1))
// Bowls in conflict, such as two named in one step, differ. A bowl takes the
// least recently used color still free.
#assert.eq(assign-colors(7, ((0, 6),)), (0, 1, 2, 3, 4, 5, 1))
#assert.eq(assign-colors(7, ((6, 0), (1, 6))), (0, 1, 2, 3, 4, 5, 2))
// When every color conflicts, the least recently used is reused.
#let all-pairs(n) = range(n).map(a => range(a + 1, n).map(b => (a, b))).join()
#assert.eq(assign-colors(7, all-pairs(7)), (0, 1, 2, 3, 4, 5, 0))

// The bowls a step's text names, through words or inline amounts.
#assert.eq(named-bowls(bowls, 1, [Nothing here.]), ())
#assert.eq(named-bowls(bowls, 1, [- Trim the *sprouts*.]), (0,))
#assert.eq(named-bowls(bowls, 2, [Toss the sprouts with oil.]), (0, 1))
#assert.eq(named-bowls(bowls, 3, [Add #qty("oil") and the pepper.]), (1, 2))

// An inline amount resolves a term to one measured ingredient a step can see.
#let measured = (
  bowl(1, ing("Brussels sprouts", 1, "lb", called: "sprouts")),
  bowl(2, called: ("spices",),
    ing("ancho chiles", 2, called: "chiles"),
    ing("pasilla chiles", 2, called: "chiles"),
    ing("olive oil", 3, "tbsp", called: "oil"),
    ing("salt"),
  ),
  bowl(3, ing("olive oil", 1, "tbsp", called: "oil")),
)

#let resolved(step, term) = {
  let found = find-use(measured, step, term)
  (found.bowl, found.use.qty, found.use.unit)
}
#assert.eq(resolved(2, "oil"), (1, 3, "tbsp"))
#assert.eq(resolved(2, "Olive  Oil"), (1, 3, "tbsp"))
#assert.eq(resolved(3, "oil"), (2, 1, "tbsp"))
#assert.eq(resolved(3, "sprouts"), (0, 1, "lb"))

#let refusal(step, term) = find-use(measured, step, term).at("error", default: "")
#assert(refusal(1, "oil").contains("no ingredient"))
#assert(refusal(2, "butter").contains("no ingredient"))
#assert(refusal(2, "spices").contains("not a single ingredient"))
#assert(refusal(2, "chiles").contains("not a single ingredient"))
#assert(refusal(2, "salt").contains("no quantity"))
#assert(refusal(2, "salt").contains("step 2"))

// An inline amount adds no space of its own to the sentence around it.
#assert.eq(qty("oil").func(), metadata)
