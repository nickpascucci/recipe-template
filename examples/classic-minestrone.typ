#import "../lib.typ": group, ing, qty, recipe, step, timer

// Cost is an estimate from Waitrose listings, pro-rated to the amounts used
// (4 to 6 servings). Stock is pro-rated from a 500 ml pack, the only 1.2 litre
// equivalent found; it dominates the total and should be checked in store.
#recipe(
  title: "Classic Minestrone",
  source: [Esther Clark, Good Food],
  time: "1 hr 5 min",
  cost: "£16",
  equipment: ("Large saucepan or casserole pot",),
  diet: "carnivore",
  servings: "4–6",

  step(
    group("Oil",
      ing("olive oil", 3, "tbsp", note: "plus extra to serve", aisle: "Pantry", called: "oil"),
    ),
    group("Pancetta",
      ing("smoked pancetta", 70, "g", prep: "diced", aisle: "Meat & Seafood", called: "pancetta"),
    ),
    group("Vegetables",
      ing("onion", 1, prep: "finely chopped", aisle: "Produce", called: "onion"),
      ing("celery stick", 1, prep: "finely chopped", aisle: "Produce", called: "celery"),
      ing("carrot", 1, prep: "peeled and finely chopped", aisle: "Produce", called: "carrot"),
      ing("courgette", 1, prep: "finely chopped", aisle: "Produce", called: "courgette"),
    ),
  )[
    - Heat #qty("oil") in a large saucepan over a low-medium heat.
    - Add the #qty("pancetta") and the vegetables.
    #timer("10 min")[until the vegetables have softened]
  ],

  step(
    group("Garlic",
      ing("garlic clove", 1, note: "large", prep: "crushed", aisle: "Produce", called: "garlic"),
    ),
    group("Oregano",
      ing("dried oregano", 0.5, "tsp", aisle: "Spices", called: "oregano"),
    ),
  )[
    - Add the #qty("garlic") and the #qty("oregano").
    #timer("1 min")[until fragrant]
  ],

  step(
    group("Beans",
      ing("cannellini beans", 1, "can", note: "400 g", aisle: "Pantry", called: "beans"),
    ),
    group("Tomatoes",
      ing("chopped tomatoes", 1, "can", note: "400 g", aisle: "Pantry", called: "tomatoes"),
      ing("tomato purée", 2, "tbsp", aisle: "Pantry", called: "purée"),
    ),
    group("Stock",
      ing("vegetable stock", 1.2, "litre", aisle: "Pantry", called: "stock"),
    ),
    group("Bay leaf",
      ing("bay leaf", 1, aisle: "Spices", called: "bay"),
    ),
  )[
    - Add the beans, tomatoes, stock and bay leaf.
    - Season to taste.
    - Bring to a simmer.
    #timer("30 min")[until the vegetables are tender]
  ],

  step(
    group("Pasta",
      ing("small pasta", 70, "g", aisle: "Pantry", called: "pasta"),
    ),
    group("Greens",
      ing("kale", 100, "g", note: "chard or cavolo nero work well", aisle: "Produce", called: "greens"),
    ),
  )[
    - Add the #qty("pasta") and the #qty("greens").
    #timer("10 min")[until the pasta is cooked]
  ],

  step(
    group("Basil",
      ing("basil", note: "handful", prep: "leaves picked", aisle: "Produce"),
    ),
    group("Parmesan",
      ing("parmesan", prep: "finely grated", note: "to serve", aisle: "Dairy & Eggs", called: "parmesan"),
    ),
  )[
    - Ladle the soup into bowls.
    - Scatter each with the basil and some parmesan.
  ],
)
