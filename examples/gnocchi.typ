#import "../lib.typ": group, ing, recipe, step

#recipe(
  title: "Crisp Gnocchi With Brussels Sprouts and Brown Butter",
  source: [Ali Slagle, NYT Cooking],
  time: "20 min",
  cost: "$12",
  equipment: ("Stove", "12-inch skillet with lid"),
  diet: "vegetarian",
  servings: "4",

  step(
    group("Sprouts & zest",
      ing("brussels sprouts", 1, "lb", note: "or broccoli, cauliflower or cabbage", prep: "trimmed, halved", aisle: "Produce", called: "sprouts"),
      ing("lemon", 1, prep: "zest peeled, chopped (about 2 tsp)", aisle: "Produce", called: "zest"),
    ),
  )[
    Trim and halve the sprouts. Peel wide strips of zest from the lemon with a
    vegetable peeler and chop them coarsely.
  ],

  step(
    group("Sear",
      ing("extra-virgin olive oil", 3, "tbsp", aisle: "Pantry", called: "oil"),
      ing("kosher salt", 0.5, "tsp", aisle: "Spices", called: "salt"),
      ing("black pepper", prep: "a few grinds", aisle: "Spices", called: "pepper"),
    ),
    group("Heat",
      ing("red-pepper flakes", 0.5, "tsp", aisle: "Spices", called: "pepper flakes"),
    ),
  )[
    Heat the oil in the skillet over medium-high. Add the sprouts, salt and
    pepper, and arrange them cut side down in one layer. Scatter the zest on top
    and leave undisturbed until well browned underneath, *3–5 min*. Stir in the
    pepper flakes and cook until crisp-tender, *2–3 min*. Move to a medium bowl.
  ],

  step(
    group("Gnocchi",
      ing("extra-virgin olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
      ing("potato gnocchi (18\u{a0}oz)", 1, "pkg", note: "shelf-stable or refrigerated", prep: "clumps broken up", aisle: "Pantry", called: "gnocchi"),
    ),
    group("Brown butter",
      ing("unsalted butter", 6, "tbsp", prep: "cut in 6 pieces", aisle: "Dairy & Eggs", called: "butter"),
      ing("honey", 0.5, "tsp", aisle: "Pantry"),
      ing("kosher salt", prep: "to taste", aisle: "Spices", called: "salt"),
      ing("black pepper", prep: "generous", aisle: "Spices", called: "pepper"),
    ),
  )[
    In the same skillet, heat the oil over medium-high. Add the gnocchi, cover,
    and cook without stirring until golden on one side, *2–4 min*. Add the
    butter, honey, salt and plenty of pepper. Stir until the butter foams, turns
    golden and smells nutty, *1–2 min*. Fold in the sprouts to warm through.
  ],

  step(
    group("Serve",
      ing("Parmesan", prep: "freshly grated", aisle: "Dairy & Eggs"),
    ),
  )[
    Serve topped with Parmesan.
  ],
)
