#import "../src/timeline.typ": *

// Phases record what kind of time they are, and how long.
#assert.eq(active(40, "prep"), (kind: "active", minutes: 40, label: "prep", shown: none))
#assert.eq(wait(240, "chill", shown: "4–36 hr").shown, "4–36 hr")
#assert.eq(wait(15, "rest").kind, "wait")

// Durations read as a cook says them.
#assert.eq(format-minutes(5), "5 min")
#assert.eq(format-minutes(60), "1 hr")
#assert.eq(format-minutes(80), "1 hr 20 min")
#assert.eq(format-minutes(680), "11 hr 20 min")

// Hands-on and waiting time add up separately.
#assert.eq(
  totals((active(10, "a"), wait(30, "b"), active(5, "c"))),
  (active: 15, wait: 30),
)

// Segments share the width in proportion to their minutes, after the gaps
// between them and a minimum width each.
#assert.eq(
  segments((active(10, "a"), wait(30, "b")), 100pt, gap: 2pt, minimum: 2pt),
  ((x: 0pt, width: 25.5pt), (x: 27.5pt, width: 72.5pt)),
)
#assert.eq(segments((wait(5, "a"),), 50pt, gap: 2pt, minimum: 2pt), ((x: 0pt, width: 50pt),))

// Labels that would collide join into one run, measured with the separator
// between them.
#assert.eq(
  merge-labels(((x: 0pt, width: 30pt), (x: 20pt, width: 30pt), (x: 100pt, width: 10pt)), gap: 4pt, separator: 6pt),
  ((x: 0pt, width: 66pt, members: (0, 1)), (x: 100pt, width: 10pt, members: (2,))),
)
#assert.eq(
  merge-labels(((x: 0pt, width: 30pt), (x: 34pt, width: 10pt)), gap: 4pt, separator: 6pt),
  ((x: 0pt, width: 30pt, members: (0,)), (x: 34pt, width: 10pt, members: (1,))),
)
#assert.eq(merge-labels((), gap: 4pt, separator: 6pt), ())

// A label drops to the first row where it clears the label before it.
#assert.eq(
  label-rows(((x: 0pt, width: 30pt), (x: 20pt, width: 30pt), (x: 60pt, width: 10pt)), gap: 4pt),
  (0, 1, 0),
)
#assert.eq(label-rows((), gap: 4pt), ())
