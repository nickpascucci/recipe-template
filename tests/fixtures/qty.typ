// A step stating an amount inline.
#import "../../lib.typ": group, ing, qty, recipe, step

#recipe(
  title: "Amounts",
  time: "1 min",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  step(
    group("Oil", ing("olive oil", 3, "tbsp", called: "oil")),
  )[
    - Heat #qty("oil").
  ],
)
