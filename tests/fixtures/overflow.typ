// A recipe too long for one page even at the smallest type size.
#import "../../lib.typ": group, ing, recipe, step

#recipe(
  title: "Overflow",
  time: "1 hr",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  ..range(40).map(n => step(
    group("Bowl", ing("item " + str(n), 1, "cup")),
  )[#lorem(40)]),
)
