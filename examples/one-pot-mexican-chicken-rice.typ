#import "../lib.typ": active, group, ing, pause, qty, recipe, step, timer, wait

#recipe(
  title: "One Pot Mexican Chicken and Rice",
  source: [Nagi, RecipeTin Eats],
  time: "1 hr 15 min",
  timeline: (
    active(20, "prep & sear"),
    wait(25, "bake covered"),
    wait(15, "uncovered"),
    wait(10, "rest"),
    active(5, "serve"),
  ),
  cost: "£7.37",
  freezable: true,
  equipment: ("Oven", "Large ovenproof skillet with lid"),
  diet: "carnivore",
  servings: "5",

  step(
    group("Spice mix",
      ing("garlic powder", 2, "tsp", note: "or 2 garlic cloves, minced", aisle: "Spices"),
      ing("paprika", 2, "tsp", aisle: "Spices"),
      ing("ground cumin", 2, "tsp", aisle: "Spices", called: "cumin"),
      ing("salt", 1.75, "tsp", aisle: "Spices"),
      ing("cayenne pepper", 0.5, "tsp", optional: true, note: "reduce or omit for less heat", aisle: "Spices"),
      ing("black pepper", prep: "to taste", aisle: "Spices"),
    ),
  )[
    - Heat the oven to *350°F* (*180°C*).
    - Stir the spices together in a small bowl to make the *spice mix*.
  ],

  step(
    group("Chicken",
      ing("bone-in chicken thighs", 5, note: "skin on", aisle: "Meat & Seafood", called: "chicken"),
    ),
    group("Rub",
      ing("olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
      ing("lime juice", 1, "tbsp", aisle: "Produce", called: "lime juice",
        buy: ing("lime", 1, aisle: "Produce")),
    ),
  )[
    - Put 1 1/2 tbsp of the spice mix in a large bowl, keeping the rest.
    - Add #qty("oil") and #qty("lime juice").
    - Mix into a paste.
    - Add the chicken and toss to coat.
    #pause("1 hr to overnight")[Refrigerate, or cook right away if short on time.]
  ],

  step(
    group("Oil",
      ing("olive oil", 1, "tbsp", aisle: "Pantry", called: "oil"),
    ),
  )[
    - Heat #qty("oil") in the skillet over medium-high.
    - Sear the chicken, skin side down.
    #timer("4 min")[until light golden]
    - Turn the chicken over and sear the flesh side.
    #timer("90 sec")[until lightly browned]
    - Move the chicken to a plate.
  ],

  step(
    group("Vegetables",
      ing("small onion", 1, note: "or 1/2 large", prep: "peeled, diced", aisle: "Produce", called: "onion"),
      ing("garlic", 1, "clove", prep: "minced", aisle: "Produce", called: "garlic"),
      ing("red capsicum", 1, note: "or red bell pepper", prep: "diced or sliced", aisle: "Produce", called: "capsicum"),
    ),
  )[
    - If a lot of burnt spice has built up on the base, scrape some off and discard it.
    - In the same skillet over medium-high, add the vegetables.
    #timer("3 min")[until the onion softens]
  ],

  step(
    group("Rice",
      ing("long grain rice", 1, "cup", note: "basmati or medium-grain also work", aisle: "Pantry", called: "rice"),
    ),
    group("Liquids",
      ing("low-sodium chicken stock", 1, "cup", note: "or vegetable stock", aisle: "Pantry", called: "stock"),
      ing("tomato passata", 0.75, "cup", note: "or canned crushed tomatoes, less red", aisle: "Pantry", called: "passata"),
    ),
    group("Corn & beans",
      ing("frozen corn", 1, "cup", note: "or canned, drained", aisle: "Frozen", called: "corn"),
      ing("black beans", 1, "can", note: "400 g, drained and rinsed; or red kidney beans", aisle: "Pantry", called: "beans"),
    ),
  )[
    - Add the rice and stir.
    - Add the liquids.
    - Add the corn and beans.
    - Stir in the rest of the spice mix.
  ],

  step[
    - Bring to a simmer.
    - Put the chicken on the rice, skin side up.
    - Keep most of the skin above the liquid.
    - Cover with a lid or foil.
    #pause("25 min")[Bake covered at *350°F*.]
  ],

  step[
    - Remove the lid or foil.
    #pause("15 min")[Bake uncovered until only small puddles of liquid remain on the rice.]
    - Take the skillet out of the oven.
    #pause("10 min")[Rest uncovered. The last of the liquid evaporates.]
  ],

  step(
    group("Garnish",
      ing("coriander", prep: "leaves", aisle: "Produce", called: "coriander"),
      ing("jalapeño", prep: "sliced", optional: true, aisle: "Produce", called: "jalapeño"),
      ing("lime", 1, prep: "cut in wedges", aisle: "Produce", called: "lime wedges"),
    ),
  )[
    - Remove the chicken or push it aside.
    - Fluff the rice.
    - Garnish with coriander and, if you like, jalapeño.
    - Serve with #qty("lime wedges") to squeeze over.
  ],
)
