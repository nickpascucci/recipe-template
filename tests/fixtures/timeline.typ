// A recipe with a timeline and no time note, so the note is the time summary.
#import "../../lib.typ": active, group, ing, recipe, step, wait

#recipe(
  title: "Timeline",
  time: "1 hr 10 min",
  cost: "$1",
  equipment: ("Oven",),
  diet: "vegetarian",
  timeline: (active(10, "prep"), wait(45, "bake"), wait(10, "rest"), active(5, "serve")),
  step(group("Bread", ing("bread", 1)))[Bake the bread.],
)
