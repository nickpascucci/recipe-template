#import "../lib.typ": active, group, ing, pause, qty, recipe, step, timer, wait

#recipe(
  title: "Instant Pot Potato & Leek Soup",
  source: [Amy + Jacky, PressureCookRecipes.com],
  time: "50 min",
  timeline: (
    active(15, "sauté"),
    wait(15, "pressure cook"),
    wait(15, "release"),
    active(5, "finish"),
  ),
  cost: "£4.40",
  equipment: ("Instant Pot", "Immersion blender"),
  diet: "vegetarian",
  freezable: true,
  servings: "6–8",

  step(
    group("Leek base",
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
    - Add the leek base.
    #timer("about 4 min")[until the leeks are softened]
    - Add the aromatics.
    #timer("30 sec")[until fragrant]
  ],

  step(
    group("Soup base",
      ing("unsalted vegetable stock", 4, "cup", aisle: "Pantry", called: "stock"),
      ing("soy sauce", 2, "tbsp", aisle: "Pantry"),
      ing("Yukon gold potatoes", 4, note: "about 1\u{a0}1/2\u{a0}lb", prep: "diced", aisle: "Produce", called: "potatoes"),
    ),
  )[
    - Pour in the soup base.
    - Stir everything together.
    - Seal the lid.
    - Pressure cook on *High*.
    #timer("5 min")[at pressure, until the cooker beeps]
    #pause("15 min")[Let the pressure release naturally.]
    - Release any remaining pressure before opening.
  ],

  step(
    group("Cream & salt",
      ing("heavy cream", 1, "cup", aisle: "Dairy & Eggs", called: "cream"),
      ing("salt", prep: "to taste", aisle: "Spices"),
    ),
  )[
    - Remove the bay leaves.
    - Add #qty("cream").
    - For a thicker soup, blend with the immersion blender.
    - Add salt to taste, about 2 large pinches.
  ],

  step(
    group("Toppings",
      ing("green onions", prep: "finely sliced", optional: true, aisle: "Produce"),
      ing("black pepper", prep: "freshly ground, to taste", aisle: "Spices", called: "pepper"),
    ),
  )[
    - Add the toppings.
    - If you like, add crisp fried leek or fresh herbs.
    - Serve at once.
  ],
)
