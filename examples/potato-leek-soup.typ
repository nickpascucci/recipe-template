#import "../lib.typ": group, ing, qty, recipe, step, timer

#recipe(
  title: "Instant Pot Potato Leek Soup",
  source: [Amy + Jacky, PressureCookRecipes.com],
  time: "50 min",
  cost: "$12",
  equipment: ("Instant Pot", "Immersion blender"),
  diet: "carnivore",
  servings: "6–8",

  step(
    group("Sweat",
      ing("unsalted butter", 2, "tbsp", aisle: "Dairy & Eggs", called: "butter"),
      ing("large leeks", 2, note: "about 375\u{a0}g", prep: "trimmed, chopped", aisle: "Produce", called: "leeks"),
      ing("salt", prep: "a pinch", aisle: "Spices"),
    ),
    group("Aromatics",
      ing("bay leaves", 2, aisle: "Spices"),
      ing("dried thyme", 1, "tsp", aisle: "Spices", called: "thyme"),
      ing("garlic", 3, "clove", prep: "minced", aisle: "Produce"),
    ),
  )[
    - Set the Instant Pot to *Sauté (More)*.
    #timer("about 8 min")[until it reads HOT]
    - Add #qty("butter"), #qty("leeks") and a pinch of salt.
    #timer("about 4 min")[until the leeks are softened]
    - Add #qty("bay leaves"), #qty("thyme") and #qty("garlic").
    #timer("30 sec")[of sautéing]
  ],

  step(
    group("Pressure cook",
      ing("unsalted chicken stock", 4, "cup", aisle: "Pantry", called: "stock"),
      ing("fish sauce", 2, "tbsp", note: "or regular soy sauce", aisle: "Pantry"),
      ing("Yukon gold potatoes", 4, note: "about 1\u{a0}1/2\u{a0}lb", prep: "diced", aisle: "Produce", called: "potatoes"),
    ),
  )[
    - Pour in #qty("stock") and #qty("fish sauce").
    - Add #qty("potatoes") and give it a quick stir.
    - Seal the lid.
    - Pressure cook on *High*.
    #timer("5 min")[at high pressure]
    #timer("15 min")[of natural pressure release]
  ],

  step(
    group("Finish",
      ing("heavy cream", 1, "cup", aisle: "Dairy & Eggs", called: "cream"),
      ing("salt", prep: "to taste", aisle: "Spices"),
    ),
  )[
    - Remove the bay leaves.
    - Add #qty("cream").
    - For a thicker soup, blend with the immersion blender.
    - Taste and add salt as needed, about 2 large pinches.
  ],

  step(
    group("Garnish",
      ing("green onions", prep: "finely sliced", optional: true, aisle: "Produce"),
      ing("black pepper", prep: "freshly ground, to taste", aisle: "Spices", called: "pepper"),
    ),
  )[
    - Top with green onions (bacon bits, crisp fried leek or fresh herbs also work).
    - Add black pepper and serve at once.
  ],
)
