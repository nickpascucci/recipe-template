#import "../lib.typ": active, group, ing, pause, qty, recipe, step, timer, wait

// Cost is an estimate from Waitrose listings, pro-rated to the amounts used
// (6 to 8 servings). Beef is pro-rated from a third-party price of £6.00 for
// 400 g of Waitrose braising steak, the only weight-matched listing found; it
// is over half the total and should be checked in store. Wine is pro-rated from
// a Waitrose red at £10 a litre. Mashed potato or bread is not priced.
#recipe(
  title: "Slow Cooker Beef Bourguignon",
  source: [Anna Glover, Good Food],
  time: "7–9 hr",
  time-note: "20 min prep, 6–8 hr slow cooking, 35 min to finish",
  timeline: (
    active(25, "prep and brown"),
    wait(360, "slow cook", shown: "6–8 hr"),
    active(35, "finish"),
  ),
  cost: "£37",
  equipment: ("Slow cooker", "Large frying pan"),
  diet: "carnivore",
  freezable: true,
  servings: "6–8",

  step(
    group("Oil",
      ing("vegetable oil", 2, "tbsp", aisle: "Pantry", called: "oil"),
    ),
    group("Beef",
      ing("stewing steak", 1.5, "kg", note: "or braising steak", prep: "cut into small chunks", aisle: "Meat & Seafood", called: "beef"),
    ),
  )[
    - Turn the slow cooker to low.
    - Heat #qty("oil") in a large frying pan.
    - Season the #qty("beef") and fry it in batches.
    #timer("3–4 min")[until browned all over]
    - Scoop each batch out with a slotted spoon and set it on a plate.
  ],

  step(
    group("Vegetables",
      ing("large onions", 2, prep: "chopped", aisle: "Produce", called: "onion"),
      ing("carrots", 2, prep: "chopped", aisle: "Produce", called: "carrot"),
      ing("celery stalks", 2, prep: "chopped", aisle: "Produce", called: "celery"),
    ),
    group("Herbs",
      ing("bay leaf", 2, aisle: "Spices", called: "bay"),
      ing("thyme", 2, "sprigs", note: "or rosemary sprigs", aisle: "Produce", called: "thyme"),
    ),
    group("Flour",
      ing("plain flour", 3, "tbsp", aisle: "Pantry", called: "flour"),
    ),
    group("Paste",
      ing("beef stock cube", 1, aisle: "Pantry", called: "stock cube"),
      ing("caster sugar", 1, "tsp", aisle: "Pantry", called: "sugar"),
      ing("tomato purée", 2, "tbsp", aisle: "Pantry", called: "purée"),
    ),
    group("Wine",
      ing("red wine", 750, "ml", aisle: "Pantry", called: "wine"),
    ),
  )[
    - Tip the vegetables into the pan and fry them.
    #timer("5–10 min")[until soft]
    - Add the herbs and the flour.
    #timer("2 min")[stirring]
    - Pour a splash of the wine into a bowl. Add the stock cube, sugar and purée, and mix to a paste.
    - Scrape the paste into the vegetables and pour in the remaining wine.
    - Bring to a bubble, then transfer everything to the slow cooker.
    - Stir in the browned beef, topping up with a splash of water if the meat is not covered.
    #pause("6–8 hr")[Simmer on low until the meat is falling apart but still holding its shape.]
  ],

  step(
    group("Bacon",
      ing("unsmoked bacon lardons", 100, "g", aisle: "Meat & Seafood", called: "bacon"),
    ),
    group("Shallots",
      ing("small shallots", 6, note: "or baby onions", prep: "halved or quartered", aisle: "Produce", called: "shallots"),
    ),
    group("Mushrooms",
      ing("closed cup mushrooms", 300, "g", prep: "halved or quartered", aisle: "Produce", called: "mushrooms"),
    ),
    group("Extra oil",
      ing("vegetable oil", 1, "tbsp", aisle: "Pantry", called: "remaining oil"),
    ),
  )[
    - About 35 minutes before serving, heat the remaining oil in a pan.
    - Fry the bacon, shallots and mushrooms.
    #timer("5–8 min")[until caramelised and the vegetables are starting to soften]
    - Tip everything into the slow cooker.
    - Simmer gently on high.
    #timer("30 min")[with the lid on]
    - For a thicker gravy, use the reduce function or leave the stew uncovered.
  ],

  step(
    group("Potatoes",
      ing("mashed potatoes", note: "or crusty bread, to serve", aisle: "Produce"),
    ),
  )[
    - Serve with the mashed potatoes or crusty bread, if you like.
  ],
)
