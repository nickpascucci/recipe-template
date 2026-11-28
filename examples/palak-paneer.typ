#import "../lib.typ": group, ing, qty, recipe, step, timer

#recipe(
  title: "Palak Paneer",
  source: [Dassana Amit, Vegrecipesofindia],
  time: "40 min",
  time-note: "30 min prep · 10 min cook",
  cost: "£5.64",
  equipment: ("Stove", "Large pan", "Large pot", "Blender"),
  diet: "vegetarian",
  servings: "4",

  step(
    group("Spinach",
      ing("spinach", 250, "g", note: "or 5 to 6 cups roughly chopped", prep: "rinsed, stringy stems removed", aisle: "Produce", called: "spinach"),
    ),
    group("Blanching water",
      ing("water", 3, "cup", note: "for blanching", buy: none),
      ing("salt", 0.25, "tsp", aisle: "Spices", called: "salt"),
    ),
  )[
    - Boil the blanching water in the large pot.
    - Stir in the salt.
    - Turn off the heat and add the spinach.
    #timer("1 min")[in the hot water, then lift out with tongs]
  ],

  step(
    group("Ice bath",
      ing("ice cubes", (8, 10), aisle: "Other"),
      ing("water", 3, "cup", note: "for the ice bath", buy: none),
    ),
  )[
    - Stir the ice cubes into the ice bath water.
    - Move the spinach straight into the ice bath.
    #timer("1 min")[until cold]
    - Drain the spinach.
  ],

  step(
    group("Puree aromatics",
      ing("green chilies", (1, 2), prep: "chopped", aisle: "Produce", called: "chilies"),
      ing("garlic", (1, 2), "clove", prep: "roughly chopped", optional: true, aisle: "Produce"),
      ing("ginger", 1, "inch", prep: "roughly chopped", aisle: "Produce", called: "ginger"),
    ),
  )[
    - Put the spinach in a blender with the puree aromatics.
    - Blend into a smooth *spinach puree*. No water is needed.
  ],

  step(
    group("Tempering",
      ing("oil", 2, "tbsp", note: "or ghee or butter", aisle: "Pantry", called: "oil"),
      ing("cumin seeds", 0.5, "tsp", aisle: "Spices", called: "cumin"),
      ing("tej patta", 1, note: "Indian bay leaf", aisle: "Spices", called: "tej patta"),
    ),
  )[
    - Heat the oil in the large pan.
    - If using butter, melt it over low heat so it does not brown.
    - Add the cumin seeds and let them splutter.
    - Add the tej patta.
  ],

  step(
    group("Onion",
      ing("onion", 1 / 3, "cup", note: "or 1 small to medium onion", prep: "finely chopped", aisle: "Produce", called: "onion"),
    ),
  )[
    - Add the onion.
    - Sauté until golden.
  ],

  step(
    group("Garlic",
      ing("garlic", 1, "tsp", note: "or 4 to 5 small garlic cloves", prep: "finely chopped", aisle: "Produce", called: "garlic"),
    ),
    group("Tomato",
      ing("tomato", 1 / 3, "cup", note: "or 1 small to medium tomato", prep: "finely chopped", aisle: "Produce", called: "tomatoes"),
    ),
  )[
    - Add the garlic and sauté until its raw smell is gone. Do not brown it.
    - Add the tomatoes and sauté until soft and the fat separates from the sides.
  ],

  step(
    group("Ground spices",
      ing("turmeric", 0.25, "tsp", note: "ground turmeric", aisle: "Spices", called: "turmeric"),
      ing("red chili powder", 0.5, "tsp", note: "or cayenne or paprika", aisle: "Spices", called: "chili powder"),
      ing("asafoetida", prep: "a pinch, hing", optional: true, aisle: "Spices", called: "asafoetida"),
    ),
  )[
    - Add the ground spices and mix well.
  ],

  step(
    group("Water",
      ing("water", 0.5, "cup", note: "or as required", buy: none),
    ),
  )[
    - Add the spinach puree and mix well.
    - Add the water and mix.
    #timer("6–7 min")[until the spinach is cooked and the gravy thickens]
    - Season with salt.
  ],

  step(
    group("Garam masala",
      ing("garam masala", (0.25, 0.5), "tsp", note: "add more if required", aisle: "Spices", called: "garam masala"),
    ),
  )[
    - Stir in the garam masala.
  ],

  step(
    group("Paneer",
      ing("paneer", (200, 250), "g", note: "or tofu", aisle: "Dairy & Eggs", called: "paneer"),
    ),
  )[
    - Add the paneer and mix gently.
    - Turn off the heat.
    - Keep the paneer in the gravy for no more than 30 sec to 1 min, or it turns chewy.
  ],

  step(
    group("Cream",
      ing("low fat cream", 2, "tbsp", note: "or 1 tbsp heavy whipping cream", aisle: "Dairy & Eggs", called: "cream"),
    ),
    group("Kasuri methi",
      ing("kasuri methi leaves", 1, "tsp", note: "dry fenugreek leaves, optional", prep: "crushed", optional: true, aisle: "Spices", called: "kasuri methi"),
    ),
  )[
    - If using, crush the kasuri methi between your palms and add it.
    - Add the #qty("cream") and stir gently so it mixes in evenly.
  ],

  step(
    group("Garnish",
      ing("cream", (1, 2), "tsp", note: "or butter", optional: true, aisle: "Dairy & Eggs", called: "garnish cream"),
      ing("ginger", (0.5, 1), "inch", prep: "julienne", aisle: "Produce", called: "ginger julienne"),
      ing("lemon", 1, note: "or lime, cut in wedges", optional: true, aisle: "Produce", called: "lemon"),
    ),
  )[
    - Pour the palak paneer into serving bowls.
    - Top with the garnish cream, if you like.
    - Drizzle with lemon juice and add the ginger julienne, if you like.
    - Serve hot with roti, naan or paratha, or with rice.
  ],
)
