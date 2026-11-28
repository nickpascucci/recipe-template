#import "../lib.typ": active, group, ing, pause, qty, recipe, step, timer, wait

#recipe(
  title: "Slow Cooker Venison Chili",
  source: [Christi, ranchstylekitchen.com],
  time: "4 hr 10 min",
  timeline: (
    active(10, "brown"),
    wait(210, "slow cook", shown: "High 3–4 hr or Low 6–8 hr"),
    active(5, "slurry"),
    wait(15, "thicken"),
    active(10, "serve"),
  ),
  cost: "£22.01",
  equipment: ("Stove", "Large skillet", "Slow cooker"),
  diet: "carnivore",
  servings: "4",
  freezable: true,

  step(
    group("Oil",
      ing("olive oil", 2, "tbsp", aisle: "Pantry", called: "oil"),
    ),
    group("Venison",
      ing("ground venison", 2, "lb", aisle: "Meat & Seafood", called: "venison"),
    ),
  )[
    - Heat #qty("oil") in the skillet over medium-high.
    - Add #qty("venison").
    - Break it up with a spatula as it cooks.
    #timer("7–10 min")[until completely browned]
    - If there is excess fat, drain it off.
    - Move the venison to the slow cooker.
  ],

  step(
    group("Liquids",
      ing("diced tomatoes and green chilies", 1, "can", note: "10\u{a0}oz", aisle: "Pantry"),
      ing("tomato sauce", 1, "can", note: "8\u{a0}oz", aisle: "Pantry"),
      ing("chicken broth", 1, "cup", aisle: "Pantry"),
      ing("Worcestershire sauce", 1, "tbsp", aisle: "Pantry"),
    ),
    group("Aromatics",
      ing("small white onion", 1, prep: "diced", aisle: "Produce", called: "onion"),
      ing("garlic", 3, "clove", prep: "minced (about 1\u{a0}1/2 tsp)", aisle: "Produce"),
    ),
    group("Spices",
      ing("chili powder", 2, "tbsp", aisle: "Spices"),
      ing("ground cumin", 2, "tsp", aisle: "Spices"),
      ing("brown sugar", 1, "tsp", aisle: "Pantry"),
      ing("ground black pepper", 1, "tsp", aisle: "Spices"),
      ing("ground oregano", 1, "tsp", aisle: "Spices"),
      ing("paprika", 1, "tsp", aisle: "Spices"),
      ing("salt", 1, "tsp", aisle: "Spices"),
      ing("seasoned salt", 1, "tsp", aisle: "Spices"),
      ing("cayenne pepper", 0.5, "tsp", optional: true, aisle: "Spices"),
    ),
  )[
    - Add the liquids to the venison.
    - Add the aromatics.
    - Add the spices.
    - Stir to make the *chili*.
    - Close the lid.
    #pause("High 3–4 hr or Low 6–8 hr")[Cook with the lid closed.]
  ],

  step(
    group("Slurry",
      ing("masa harina", 1, "tbsp", aisle: "Pantry"),
      ing("warm water", 0.5, "cup", buy: none),
    ),
  )[
    - Stir the *slurry* together in a small bowl.
    - Pour the slurry into the chili and stir.
    - Replace the lid.
    #timer("15 min")[until slightly thickened]
  ],

  step(
    group("Toppings",
      ing("corn chips", aisle: "Pantry"),
      ing("sour cream", aisle: "Dairy & Eggs"),
      ing("green onions", prep: "chopped", aisle: "Produce"),
      ing("cheddar cheese", prep: "shredded", aisle: "Dairy & Eggs", called: "cheddar"),
    ),
    group("Sides",
      ing("crackers", note: "or cornbread", aisle: "Bakery", called: "cornbread"),
    ),
  )[
    - Add the toppings.
    - Serve with crackers or cornbread.
  ],
)
