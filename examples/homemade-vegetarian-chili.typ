#import "../lib.typ": group, ing, qty, recipe, step, timer

// Cost is an estimate from Waitrose listings, pro-rated to the amounts used
// (4 to 6 servings). Stock is pro-rated from a 500 ml carton at £3.30, the only
// Waitrose listing found; water works as a substitute and would cut the total
// by about a third. Pinto beans use the Waitrose essential 400 g can price as
// a stand-in, since no Waitrose pinto can was found. Spices are pro-rated from
// 40 g jars. Optional garnishes are not priced.
#recipe(
  title: "Homemade Vegetarian Chili",
  source: [Cookie and Kate],
  time: "1 hr",
  time-note: "20 min prep, 40 min cook",
  cost: "£11",
  equipment: ("Large Dutch oven or heavy pot", "Blender or immersion blender"),
  diet: "vegetarian",
  freezable: true,
  servings: "4–6",

  step(
    group("Oil",
      ing("olive oil", 2, "tbsp", aisle: "Pantry", called: "oil"),
    ),
    group("Vegetables",
      ing("red onion", 1, prep: "chopped", aisle: "Produce", called: "onion"),
      ing("red bell pepper", 1, note: "large", prep: "chopped", aisle: "Produce", called: "pepper"),
      ing("carrots", 2, note: "medium", prep: "chopped", aisle: "Produce", called: "carrot"),
      ing("celery sticks", 2, prep: "chopped", aisle: "Produce", called: "celery"),
    ),
    group("Salt",
      ing("salt", 0.5, "tsp", note: "divided", aisle: "Spices", called: "salt"),
    ),
  )[
    - Warm the #qty("oil") in a large Dutch oven over a medium heat until shimmering.
    - Add the vegetables and ¼ tsp of the salt. Stir to combine.
    #timer("7–10 min")[until the vegetables are tender and the onion is translucent]
  ],

  step(
    group("Garlic",
      ing("garlic cloves", 4, prep: "pressed or minced", aisle: "Produce", called: "garlic"),
    ),
    group("Spices",
      ing("chili powder", 2, "tbsp", note: "halve if sensitive to spice", aisle: "Spices", called: "chili powder"),
      ing("ground cumin", 2, "tsp", aisle: "Spices", called: "cumin"),
      ing("smoked paprika", 1.5, "tsp", aisle: "Spices", called: "paprika"),
      ing("dried oregano", 1, "tsp", aisle: "Spices", called: "oregano"),
    ),
  )[
    - Add the garlic and the spices, stirring constantly.
    #timer("1 min")[until fragrant]
  ],

  step(
    group("Tomatoes",
      ing("diced tomatoes", 2, "can", note: "400 g each, with their juices", aisle: "Pantry", called: "tomatoes"),
    ),
    group("Black beans",
      ing("black beans", 2, "can", note: "400 g, rinsed and drained", aisle: "Pantry", called: "black beans"),
    ),
    group("Pinto beans",
      ing("pinto beans", 1, "can", note: "400 g, rinsed and drained", aisle: "Pantry", called: "pinto beans"),
    ),
    group("Broth",
      ing("vegetable broth", 500, "ml", note: "or water", aisle: "Pantry", called: "broth"),
    ),
    group("Bay leaf",
      ing("bay leaf", 1, aisle: "Spices", called: "bay"),
    ),
  )[
    - Add the tomatoes, both kinds of beans, the broth and the bay leaf.
    - Bring to a simmer, then reduce the heat as needed to keep it gentle.
    #timer("30 min")[stirring occasionally, until simmered]
  ],

  step[
    - Take the pot off the heat and discard the bay leaf.
    - Blend about 350 ml of the chili until smooth, taking some of the liquid. Watch for hot steam, then pour it back into the pot.
    - Or blend the chili briefly with an immersion blender, or mash it with a potato masher until it is thicker.
  ],

  step(
    group("Coriander",
      ing("fresh coriander", 2, "tbsp", note: "chopped, plus more to garnish", aisle: "Produce", called: "coriander"),
    ),
    group("Vinegar",
      ing("sherry vinegar", (1, 2), "tsp", note: "or red wine vinegar or lime juice, to taste", aisle: "Pantry", called: "vinegar"),
    ),
  )[
    - Stir in the coriander, then the vinegar to taste.
    - Add the remaining ¼ tsp of salt, and more to taste.
    - Divide the chili between bowls.
  ],

  step(
    group("Garnishes",
      ing("avocado", 1, note: "sliced", optional: true, aisle: "Produce"),
      ing("tortilla chips", optional: true, aisle: "Pantry"),
      ing("sour cream", note: "or crème fraîche", optional: true, aisle: "Dairy & Eggs"),
      ing("cheddar", note: "grated", optional: true, aisle: "Dairy & Eggs"),
    ),
  )[
    - Top with any garnishes you like.
    - Keep in the fridge for about 4 days, or freeze for longer.
  ],
)
