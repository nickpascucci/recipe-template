// A timeline phase given as a bare number instead of active(..) or wait(..).
#import "../../lib.typ": group, ing, recipe, step

#recipe(
  title: "Bad timeline",
  time: "1 min",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  timeline: (40,),
  step(group("Bread", ing("bread", 1)))[Eat the bread.],
)
