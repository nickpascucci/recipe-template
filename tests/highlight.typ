#import "../src/highlight.typ": *
#import "../src/shopping.typ": ing

#assert.eq(as-terms(()), ())
#assert.eq(as-terms("sprouts"), ("sprouts",))
#assert.eq(as-terms(("zest", "lemon")), ("zest", "lemon"))

#let bowl(step, called: (), ..items) = (step: step, called: called, items: items.pos())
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

// Neighbouring bowls differ, and the palette repeats once exhausted.
#assert.eq(range(12).map(bowl-color).dedup().len(), 12)
#assert.eq(bowl-color(12), bowl-color(0))
