// An inline amount naming an ingredient the recipe lacks.
#import "../../lib.typ": qty, recipe, step

#recipe(
  title: "Bad amount",
  time: "1 min",
  cost: "$1",
  equipment: (),
  diet: "vegetarian",
  step[Add #qty("butter").],
)
