// A recipe marked as freezable.
#import "../../lib.typ": group, ing, recipe, step

#recipe(
  title: "Freezable",
  time: "1 min",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  freezable: true,
  step(group("Soup", ing("soup", 1)))[Heat the soup.],
)
