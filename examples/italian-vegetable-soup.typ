#import "../lib.typ": group, ing, qty, recipe, step, timer

// Cost is an estimate from Waitrose listings, pro-rated to the amounts used
// (8 servings). Stock is pro-rated from a 500 ml pack, the only 1.2 litre
// equivalent found; it is over a third of the total and should be checked in
// store. Basil is pro-rated from a 16 g pack for a small bunch of about 20 g.
#recipe(
  title: "Italian Vegetable Soup",
  source: [Good Food team, Good Food],
  time: "1 hr 10 min",
  cost: "£19",
  equipment: ("Large saucepan",),
  diet: "vegetarian",
  freezable: true,
  servings: "8",

  step(
    group("Oil",
      ing("olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
    ),
    group("Vegetables",
      ing("onion", 2, prep: "chopped", aisle: "Produce", called: "onion"),
      ing("carrot", 2, prep: "chopped", aisle: "Produce", called: "carrot"),
      ing("celery stick", 4, prep: "chopped", aisle: "Produce", called: "celery"),
    ),
  )[
    - Gently cook the vegetables in the #qty("oil") in a large saucepan.
    - Splash in water if they stick.
    #timer("20 min")[until soft]
  ],

  step(
    group("Sugar",
      ing("sugar", 2, "tbsp", aisle: "Pantry", called: "sugar"),
    ),
    group("Garlic",
      ing("garlic clove", 4, prep: "crushed", aisle: "Produce", called: "garlic"),
    ),
    group("Tomato purée",
      ing("tomato purée", 2, "tbsp", aisle: "Pantry", called: "purée"),
    ),
    group("Herbs",
      ing("bay leaf", 2, aisle: "Spices", called: "bay"),
      ing("thyme", note: "few sprigs", aisle: "Produce", called: "thyme"),
    ),
    group("Courgettes",
      ing("courgette", 3, prep: "chopped", aisle: "Produce", called: "courgette"),
    ),
  )[
    - Add the sugar, garlic, purée, herbs and courgettes.
    #timer("4–5 min")[on a medium heat, until the courgettes brown a little]
  ],

  step(
    group("Beans",
      ing("butter beans", 1, "can", note: "400 g, drained", aisle: "Pantry", called: "beans"),
    ),
    group("Tomatoes",
      ing("chopped tomatoes", 1, "can", note: "400 g", aisle: "Pantry", called: "tomatoes"),
    ),
    group("Stock",
      ing("vegetable stock", 1.2, "litre", aisle: "Pantry", called: "stock"),
    ),
  )[
    - Pour in the #qty("beans"), the #qty("tomatoes") and the #qty("stock").
    #timer("20 min")[at a simmer]
    - If freezing, cool the soup and freeze it now for up to three months.
  ],

  step(
    group("Parmesan",
      ing("parmesan", 100, "g", note: "or vegetarian equivalent", prep: "grated", aisle: "Dairy & Eggs", called: "cheese"),
    ),
    group("Pasta",
      ing("small pasta", 140, "g", note: "shapes", aisle: "Pantry", called: "pasta"),
    ),
    group("Basil",
      ing("basil", note: "small bunch", prep: "shredded", aisle: "Produce"),
    ),
  )[
    - If frozen, defrost and reheat the soup first.
    - Add the #qty("pasta") and half the parmesan.
    #timer("6–8 min")[until the pasta is cooked]
    - Sprinkle with the basil and the remaining parmesan.
  ],
)
