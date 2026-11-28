#import "../lib.typ": ahead, group, ing, qty, recipe, step, timer

#recipe(
  title: "Easy Mushroom Stroganoff",
  source: [Kenny Atkinson, BBC Food],
  time: "Under 1 hr",
  time-note: "Under 30 min prep · 10–30 min cook",
  cost: "£4.05",
  equipment: ("Stove", "Wide frying pan", "Saucepan"),
  diet: "vegetarian",
  servings: "4",

  step(
    group("Oil",
      ing("olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
    ),
    group("Onion",
      ing("onion", 1, prep: "finely chopped", aisle: "Produce"),
      ing("salt", prep: "a pinch", aisle: "Spices"),
    ),
  )[
    - Heat the frying pan over medium.
    - Add #qty("oil").
    - Once the oil is hot, add the onion and a pinch of salt.
    #timer("5–7 min")[cooking gently, until soft]
  ],

  step(
    group("Garlic",
      ing("garlic", 2, "clove", prep: "crushed", aisle: "Produce"),
    ),
    group("Mushrooms",
      ing("mushrooms", 500, "g", note: "1\u{a0}lb 2\u{a0}oz, such as white closed cup", prep: "cleaned, sliced", aisle: "Produce"),
    ),
  )[
    - Add #qty("garlic").
    #timer("2 min")[until fragrant]
    - Add #qty("mushrooms").
    #timer("5–6 min")[cooking gently, until tender and golden brown]
  ],

  step(
    group("Seasoning",
      ing("English mustard", 0.5, "tsp", aisle: "Pantry", called: "mustard"),
      ing("paprika", 1, "tsp", aisle: "Spices"),
    ),
    group("Stock",
      ing("vegetable stock", 250, "ml", note: "9\u{a0}fl\u{a0}oz", prep: "made from a stock cube", aisle: "Pantry", called: "stock",
        buy: ing("vegetable stock cube", 1, aisle: "Pantry")),
    ),
  )[
    - Add the seasoning.
    - Stir until everything is coated.
    - Pour in #qty("stock"), stirring as you pour.
    #ahead[start the rice in step 4 now.]
    #timer("5 min")[at a gentle simmer]
  ],

  step(
    group("Rice",
      ing("rice", 200, "g", note: "7\u{a0}oz", aisle: "Pantry"),
    ),
  )[
    - Cook #qty("rice") in the saucepan, following the packet.
    #timer("Packet time")[until tender]
  ],

  step(
    group("Cream & lemon",
      ing("soured cream", 200, "ml", note: "7\u{a0}fl\u{a0}oz", aisle: "Dairy & Eggs", called: "cream"),
      ing("lemon wedges", 2, prep: "from 1 lemon cut in six", aisle: "Produce",
        buy: ing("lemon", 1, aisle: "Produce")),
      ing("salt", prep: "to taste", aisle: "Spices"),
      ing("black pepper", prep: "freshly ground, to taste", aisle: "Spices"),
    ),
  )[
    - Once the rice is cooked, take the frying pan off the heat.
    - Stir in #qty("soured cream").
    - Squeeze in the juice of #qty("lemon wedges").
    - Mix everything into the *stroganoff*.
    - Add salt and black pepper to taste.
  ],

  step(
    group("Lemon to serve",
      ing("lemon wedges", 4, prep: "the rest of the lemon", buy: none),
    ),
  )[
    - Serve the stroganoff with the rice.
    - Set #qty("lemon wedges") alongside.
  ],
)
