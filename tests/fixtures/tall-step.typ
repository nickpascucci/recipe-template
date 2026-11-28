// One step whose bowls together are taller than a page.
#import "../../lib.typ": group, ing, recipe, step

#recipe(
  title: "Tall step",
  time: "1 hr",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  step(
    ..range(20).map(b => group(
      "Bowl " + str(b),
      ..range(5).map(n => ing("item " + str(b) + "-" + str(n), 1, "cup")),
    )),
  )[Combine everything.],
)
