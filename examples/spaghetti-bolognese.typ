#import "../lib.typ": active, group, ing, pause, qty, recipe, step, timer, wait

#recipe(
  title: "Spaghetti Bolognese",
  source: [Andrew Balmer, Good Food],
  time: "2 hr 15 min",
  timeline: (
    active(25, "prep"),
    active(25, "brown"),
    wait(75, "simmer"),
    active(10, "serve"),
  ),
  cost: "£15",
  equipment: ("Large saucepan with lid",),
  diet: "carnivore",
  freezable: true,
  servings: "6",

  step(
    group("Oil",
      ing("olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
    ),
  )[
    - Put a large saucepan on medium heat.
    - Add #qty("oil").
  ],

  step(
    group("Bacon",
      ing("smoked streaky bacon", 4, "rashers", prep: "finely chopped", aisle: "Meat & Seafood", called: "bacon"),
    ),
  )[
    - Add #qty("bacon") and fry.
    #timer("10 min")[until golden and crisp]
  ],

  step(
    group("Aromatics",
      ing("medium onions", 2, prep: "finely chopped", aisle: "Produce", called: "onion"),
      ing("carrots", 2, prep: "trimmed and finely chopped", aisle: "Produce", called: "carrot"),
      ing("celery sticks", 2, prep: "finely chopped", aisle: "Produce", called: "celery"),
      ing("garlic cloves", 2, prep: "finely chopped", aisle: "Produce", called: "garlic"),
      ing("rosemary", (2, 3), "sprigs", prep: "leaves picked and finely chopped", aisle: "Produce", called: "rosemary"),
    ),
  )[
    - Reduce the heat.
    - Add the aromatics.
    - Stir often as they soften.
    #timer("10 min")[until the vegetables have softened]
  ],

  step(
    group("Beef",
      ing("beef mince", 500, "g", aisle: "Meat & Seafood", called: "mince"),
    ),
  )[
    - Increase the heat to medium-high.
    - Add the #qty("mince") and stir.
    #timer("3–4 min")[until browned all over]
  ],

  step(
    group("Tomatoes",
      ing("plum tomatoes", 2, "can", note: "400 g each", aisle: "Pantry"),
      ing("cherry tomatoes", 6, prep: "sliced in half", aisle: "Produce"),
      ing("tomato purée", 2, "tbsp", aisle: "Pantry"),
    ),
    group("Liquids",
      ing("beef stock", 1, aisle: "Pantry"),
      ing("red wine", 125, "ml", aisle: "Pantry"),
    ),
    group("Herbs",
      ing("dried oregano", 1, "tsp", aisle: "Spices"),
      ing("fresh bay leaves", 2, aisle: "Produce"),
    ),
    group("Basil",
      ing("basil", note: "small pack", prep: "leaves picked, ¾ finely chopped and the rest left whole for garnish", aisle: "Produce"),
    ),
    group("Chilli",
      ing("red chilli", 1, prep: "deseeded and finely chopped", optional: true, aisle: "Produce"),
    ),
  )[
    - Add the tomatoes and the tomato purée.
    - Add the liquids and the herbs.
    - Add the chilli, if using.
    - Add the finely chopped leaves from ¾ of the basil.
    - Stir with a wooden spoon, breaking up the plum tomatoes.
  ],

  step[
    - Bring to the boil, then reduce to a gentle simmer.
    - Cover with the lid.
    #pause("1 hr 15 min")[Stir occasionally until the sauce is rich and thick.]
  ],

  step(
    group("Parmesan",
      ing("parmesan", 75, "g", prep: "grated", aisle: "Dairy & Eggs", called: "cheese"),
    ),
  )[
    - Add the #qty("parmesan").
    - Check the seasoning and stir.
  ],

  step(
    group("Spaghetti",
      ing("spaghetti", 400, "g", aisle: "Pantry"),
    ),
  )[
    - When the sauce is nearly finished, cook the #qty("spaghetti") following the pack instructions.
  ],

  step(
    group("Bread",
      ing("crusty bread", optional: true, aisle: "Bakery"),
    ),
  )[
    - Drain the spaghetti, then stir it into the sauce or serve the sauce on top.
    - Serve with more grated parmesan, the remaining basil and the crusty bread, if you like.
  ],
)
