#import "../lib.typ": group, ing, qty, recipe, step, timer

#recipe(
  title: "Easy Chocolate Chip Cookies",
  source: [Sophie Godwin, BBC Good Food],
  time: "32 min",
  cost: "£4",
  equipment: ("Oven", "2 baking sheets", "Parchment", "Electric whisk or wooden spoon"),
  diet: "vegetarian",
  freezable: true,
  servings: "10 cookies",

  step()[
    - Heat the oven to *180°C* (160°C fan, gas 4).
    - Line two baking sheets with parchment.
  ],

  step(
    group("Butter & sugars",
      ing("butter", 120, "g", prep: "softened", aisle: "Dairy & Eggs"),
      ing("light brown sugar", 75, "g", aisle: "Pantry", called: "brown sugar"),
      ing("golden caster sugar", 75, "g", aisle: "Pantry", called: "caster sugar"),
    ),
    group("Egg & vanilla",
      ing("medium egg", 1, aisle: "Dairy & Eggs", called: "egg"),
      ing("vanilla extract", 1, "tsp", aisle: "Pantry", called: "vanilla"),
    ),
  )[
    - Cream the butter & sugars together in a large bowl until very light and fluffy.
    - Beat in the egg & vanilla.
  ],

  step(
    group("Dry ingredients",
      ing("plain flour", 180, "g", aisle: "Pantry", called: "flour"),
      ing("bicarbonate of soda", 0.5, "tsp", aisle: "Pantry", called: "bicarb"),
      ing("salt", 0.25, "tsp", aisle: "Spices"),
    ),
    group("Chocolate",
      ing("dark chocolate", 150, "g", prep: "cut into chunks", aisle: "Pantry", called: "chunks"),
    ),
  )[
    - Stir in the dry ingredients.
    - Stir in the chocolate.
  ],

  step()[
    - Scoop 10 large tablespoons of dough onto the baking sheets.
    - Leave space between each to allow for spreading.
    #timer("10–12 min")[until firm at the edges but still soft in the middle]
  ],

  step()[
    - Leave the cookies on the baking sheet for a few minutes before eating warm.
    - Or move them to a wire rack to cool completely.
    - Keep for up to three days in an airtight container.
  ],
)
