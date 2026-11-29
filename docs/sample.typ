// A sample recipe that uses every feature of the template, for the annotated
// accessibility guide. Built by docs/build.sh.
#import "../lib.typ": active, ahead, group, ing, option, pause, qty, recipe, step, timer, wait

#recipe(
  title: "Braised Chicken with White Beans",
  source: [Template sample],
  time: "1 hr 35 min",
  cost: "$14",
  equipment: ("Stove", "Oven", "Dutch oven"),
  diet: "carnivore",
  servings: "4",
  freezable: true,
  timeline: (
    active(25, "brown & build"),
    wait(45, "braise"),
    active(5, "beans"),
    wait(15, "finish"),
    active(5, "serve"),
  ),

  step(
    group("Chicken",
      ing("bone-in chicken thighs", 6, note: "skin on", prep: "patted dry", aisle: "Meat & Seafood", called: "chicken"),
      ing("kosher salt", 1.5, "tsp", aisle: "Spices", called: "salt"),
    ),
    group("Oil",
      ing("olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
    ),
  )[
    - Heat the oven to *325°F*.
    - Season the chicken with #qty("salt").
    - Heat #qty("oil") in the Dutch oven over medium-high.
    - Add the chicken, skin side down.
    #timer("6–8 min")[until the skin is deep golden]
    - Move the chicken to a plate.
  ],

  step(
    group("Aromatics",
      ing("yellow onion", 1, prep: "diced", aisle: "Produce", called: "onion"),
      ing("garlic", 4, "clove", prep: "sliced", aisle: "Produce"),
      ing("fresh thyme", 4, "sprig", aisle: "Produce", called: "thyme"),
    ),
    group("Liquid",
      ing("dry white wine", 0.5, "cup", note: "or more stock", aisle: "Other", called: "wine"),
      ing("low-sodium chicken stock", 1.5, "cup", aisle: "Pantry", called: "stock"),
    ),
  )[
    - Pour off all but 2 tbsp of the fat.
    - Add the aromatics.
    #timer("4 min")[until the onion is soft]
    - Add the liquid and scrape up the browned bits.
    - Return the chicken, skin side up, to make the *braise*.
    #ahead[rinse the beans for step 3 while the braise cooks.]
    #pause("45 min")[Braise in the oven, uncovered.]
  ],

  step(
    group("Beans",
      ing("cannellini beans", 2, "can", note: "15 oz each", prep: "drained, rinsed", aisle: "Pantry", called: "beans"),
      ing("olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
    ),
  )[
    - Stir the beans into the liquid around the chicken.
    - Drizzle #qty("oil") over the beans.
    Choose one way to finish.
    #option("Oven: hands-off")[
      - Return the pot to the oven.
      #timer("15 min")[until the sauce thickens]
    ]
    #option("Broiler: crisper skin")[
      - Set the broiler to *High*.
      - Broil on the middle rack.
      #timer("4–5 min")[until the skin blisters]
    ]
  ],

  step(
    group("Greens",
      ing("baby spinach", 5, "oz", aisle: "Produce", called: "spinach"),
      ing("lemon juice", 1, "tbsp", aisle: "Produce", buy: ing("lemon", 1, aisle: "Produce")),
    ),
  )[
    - Move the chicken to a platter.
    - Stir #qty("spinach") into the beans until wilted.
    - Season with #qty("lemon juice").
  ],

  step(
    group("To serve",
      ing("parsley", 0.25, "cup", prep: "chopped", aisle: "Produce"),
      ing("lemon", 1, prep: "cut in wedges", aisle: "Produce", called: "lemon wedges"),
      ing("crusty bread", optional: true, aisle: "Bakery", called: "bread"),
    ),
  )[
    - Spoon the beans into shallow bowls.
    - Top with the chicken and the parsley.
    - Serve with the lemon wedges and bread.
  ],
)
