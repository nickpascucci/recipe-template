#import "../src/fit.typ": paginate, pick-fit, pick-paged

#let sizes = (12pt, 11.5pt, 11pt)
// `limits` is the largest size that fits with one and two bowl columns.
#let pick(one, two) = pick-fit(sizes, (columns, size) => {
  size <= if columns == 1 { one } else { two }
})

// One column whenever it fits one page, even if two could go larger.
#assert.eq(pick(12pt, 12pt), (columns: 1, size: 12pt))
#assert.eq(pick(11pt, 12pt), (columns: 1, size: 11pt))
// Two columns when only they bring the recipe onto one page.
#assert.eq(pick(0pt, 11.5pt), (columns: 2, size: 11.5pt))
// Too long for one page either way: one column at the minimum size.
#assert.eq(pick(0pt, 0pt), (columns: 1, size: 11pt))

// Rows fill each page in order; the first page may hold less than later ones.
#assert.eq(paginate((4pt, 4pt), 10pt, 10pt), ((0, 1),))
#assert.eq(paginate((5pt, 5pt), 10pt, 10pt), ((0, 1),))
#assert.eq(paginate((4pt, 4pt, 4pt), 10pt, 10pt), ((0, 1), (2,)))
#assert.eq(paginate((4pt, 4pt, 4pt), 5pt, 10pt), ((0,), (1, 2)))
// A row taller than a page takes one to itself, and no page is left empty.
#assert.eq(paginate((12pt, 4pt), 10pt, 10pt), ((0,), (1,)))
#assert.eq(paginate((4pt, 12pt, 4pt), 10pt, 10pt), ((0,), (1,), (2,)))
#assert.eq(paginate((8pt, 4pt), 5pt, 10pt), ((0,), (1,)))

// A longer recipe takes the largest size needing no more pages than the smallest.
#let counts(at-12, at-11-5, at-11) = pick-paged(
  sizes,
  size => if size == 12pt { at-12 } else if size == 11.5pt { at-11-5 } else { at-11 },
)
#assert.eq(counts(2, 2, 2), 12pt)
#assert.eq(counts(3, 2, 2), 11.5pt)
#assert.eq(counts(3, 3, 2), 11pt)
