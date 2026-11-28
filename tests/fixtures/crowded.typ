// Fits one page only with bowls two abreast.
#import "../../lib.typ": group, ing, recipe, step

#recipe(
  title: "Crowded",
  time: "1 hr",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  ..range(3).map(s => step(
    ..range(4).map(b => group(
      "Bowl",
      ..range(3).map(n => ing("item " + str(s * 12 + b * 3 + n), 1, "cup")),
    )),
  )[Combine.]),
)
