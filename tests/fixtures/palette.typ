// Seven bowls, more than the palette holds. The last step names the first bowl
// beside its own, so cycling colors would paint both the same.
#import "../../lib.typ": group, ing, recipe, step

#recipe(
  title: "Palette",
  time: "1 min",
  cost: "$1",
  equipment: ("Stove",),
  diet: "vegetarian",
  step(group("A", ing("apple", 1)))[Wait.],
  step(group("B", ing("banana", 1)))[Wait.],
  step(group("C", ing("cherry", 1)))[Wait.],
  step(group("D", ing("date", 1)))[Wait.],
  step(group("E", ing("elderberry", 1)))[Wait.],
  step(group("F", ing("fig", 1)))[Wait.],
  step(group("G", ing("grape", 1)))[Toss the apple with the grape.],
)
