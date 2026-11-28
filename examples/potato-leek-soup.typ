#import "../lib.typ": group, ing, recipe, step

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
    Set the Instant Pot to *Sauté (More)* and wait until it reads HOT, *about
    8 min*. Add the butter, leeks and salt and cook until softened, *about
    4 min*. Add the bay leaves, thyme and garlic and sauté *30 sec*.
  ],

  step(
    group("Pressure cook",
      ing("unsalted chicken stock", 4, "cup", aisle: "Pantry", called: "stock"),
      ing("fish sauce", 2, "tbsp", note: "or regular soy sauce", aisle: "Pantry"),
      ing("Yukon gold potatoes", 4, note: "about 1\u{a0}1/2\u{a0}lb", prep: "diced", aisle: "Produce", called: "potatoes"),
    ),
  )[
    Pour in the stock and fish sauce, add the potatoes and give it a quick stir.
    Pressure cook on *High for 5 min*, then let the pressure release naturally
    for *15 min*.
  ],

  step(
    group("Finish",
      ing("heavy cream", 1, "cup", aisle: "Dairy & Eggs", called: "cream"),
      ing("salt", prep: "to taste", aisle: "Spices"),
    ),
  )[
    Remove the bay leaves and add the cream. For a thicker soup, blend with the
    immersion blender. Taste and add salt as needed (about 2 large pinches).
  ],

  step(
    group("Garnish",
      ing("green onions", prep: "finely sliced", optional: true, aisle: "Produce"),
      ing("black pepper", prep: "freshly ground, to taste", aisle: "Spices", called: "pepper"),
    ),
  )[
    Top with green onions (bacon bits, crisp fried leek or fresh herbs also work)
    and black pepper. Serve at once.
  ],
)
