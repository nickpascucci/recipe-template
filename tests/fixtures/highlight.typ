// Step text exercising which mentions are highlighted, and in which color.
#import "../../lib.typ": group, ing, recipe, step

#recipe(
  title: "Highlight",
  time: "1 min",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  step(
    group("First", ing("olive oil", 1, "tbsp", called: "oil")),
  )[Oil the foil before adding the *lemon*.],
  step(
    group("Second", called: "dressing",
      ing("lemon", 1),
      ing("red-pepper flakes", called: "pepper flakes"),
    ),
    group("Third", ing("olive oil", 1, "tbsp", called: "oil")),
  )[Whisk the dressing with pepper
    flakes, *lemon* and oil.],
)
