#import "../lib.typ": ahead, group, ing, option, pause, qty, recipe, step, timer

#recipe(
  title: "Homemade Tacos al Pastor",
  source: [J. Kenji López-Alt, Serious Eats],
  time: "11 hr 20 min",
  time-note: "40 min prep · 4 hr 40 min cook · 6 hr chill",
  cost: "$30",
  equipment: ("Stove", "Oven or grill", "Blender", "Disposable loaf pan"),
  diet: "carnivore",
  servings: "6–8",

  step(
    group("Chiles", called: "chiles",
      ing("ancho chiles", 2, prep: "stemmed, seeded", aisle: "Pantry"),
      ing("pasilla or guajillo chiles", 2, prep: "stemmed, seeded", aisle: "Pantry"),
    ),
    group("Soak",
      ing("low-sodium chicken stock", 0.5, "cup", aisle: "Pantry", called: ("stock", "soaking liquid")),
    ),
  )[
    - Put the chiles in a large saucepan over medium-high.
    - Turn them occasionally.
    #timer("about 5 min")[until puffed, pliable, spotted brown and fragrant]
    - Add #qty("stock"). It should boil at once.
    - Pour everything into a small bowl.
    - Cover loosely and set aside.
  ],

  step(
    group("Oil",
      ing("vegetable oil", 2, "tsp", aisle: "Pantry", called: "oil"),
    ),
    group("Spices", called: "spices",
      ing("ground cumin", 1, "tsp", aisle: "Spices", called: "cumin"),
      ing("dried Mexican oregano", 1, "tsp", aisle: "Spices", called: "oregano"),
      ing("achiote powder or paste", 1, "tbsp", aisle: "Spices", called: "achiote"),
    ),
    group("Chipotle",
      ing("chipotle chile in adobo", 1,
        buy: ing("chipotle chiles in adobo", 1, "can", aisle: "Pantry"), called: "chipotle"),
      ing("adobo sauce", 2, "tsp", prep: "from the can", buy: none, called: "sauce"),
    ),
    group("Seasoning", called: "seasoning",
      ing("distilled white vinegar", 0.25, "cup", aisle: "Pantry"),
      ing("kosher salt", 2.5, "tsp", aisle: "Spices"),
      ing("sugar", 2, "tsp", aisle: "Pantry"),
    ),
  )[
    - Wipe out the pan.
    - Heat #qty("oil") until shimmering.
    - Add the spices and stir.
    #timer("30 sec")[until fragrant but not browned]
    - Add #qty("chipotle") and #qty("sauce").
    #timer("30 sec")[until fragrant]
    - Stir in the seasoning.
    - Take the pan off the heat.
  ],

  step(
    group("Blender",
      ing("garlic", 3, "clove", aisle: "Produce"),
    ),
  )[
    - Scrape the pan into a blender.
    - Add #qty("garlic"), the chiles and the soaking liquid.
    - Blend on high, scraping down the sides as needed.
    #timer("about 1 min")[until completely smooth]
    - This is the *marinade*. Set it aside to cool slightly.
  ],

  step(
    group("Pork",
      ing("boneless pork loin or sirloin roast", 2, "lb", note: "blade end", aisle: "Meat & Seafood", called: "pork"),
    ),
  )[
    - If the pork is too soft to slice, freeze it first.
    #timer("15 min")[to firm up, only if needed]
    - Slice #qty("pork") as thin as possible.
    - Split the sides of a heavy zip-top bag.
    - Put one slice inside and pound it to under 1/4 inch with a heavy skillet or meat pounder.
    - Move it to a large bowl. Repeat with every slice.
  ],

  step[
    - Add the marinade to the bowl.
    - Toss by hand until every piece is coated.
  ],

  step(
    group("Layer",
      ing("sliced bacon", 8, "oz", aisle: "Meat & Seafood", called: "bacon"),
    ),
  )[
    - Line the bottom of the loaf pan with bacon.
    - Add a layer of marinated pork.
    - Keep alternating bacon and pork until the meat is used up. Heaping above the rim is fine.
    - Wrap tightly in plastic.
    #pause("4–36 hr")[Refrigerate.]
  ],

  step[
    *Choose one* way to cook.
    #option("Indoors: oven")[
      - Heat the oven to *275°F*.
      - Unwrap the pan and set it on a foil-lined rimmed sheet.
      - Roast. Expect plenty of dripping fat.
      #timer("about 4 hr")[until completely tender]
    ]
    #option("Outdoors: grill")[
      - Light half a chimney of charcoal and wait until the coals are mostly gray.
      - Bank them under one side of the grate, or set one side of a gas grill to low.
      - Put the unwrapped pan on the cool side and cover the grill.
      - Hold about *275°F*, adding coals or adjusting burners.
      #timer("about 4 hr")[until the center reads 180–190°F]
    ]
    - Cool slightly, then cover with foil.
    #pause("2 hr to overnight")[Refrigerate.]
  ],

  step[
    - Heat the oven to *350°F*.
    - Unmold the meat and scrape off the fat and jellied juices.
    - Save the fat and the juices separately.
    - Shave the meat as thin as possible into a bowl.
  ],

  step(
    group("Pineapple",
      ing("small pineapple", 1, prep: "peeled, cored, quartered lengthwise", aisle: "Produce", called: "pineapple"),
    ),
  )[
    - If the saved fat is solid, melt it in the microwave or oven.
    - Put #qty("pineapple") on a foil-lined rimmed sheet.
    - Brush it with the fat.
    #ahead[start step 10 when *10 min* remain on this timer.]
    - Roast.
    #timer("about 25 min")[until completely tender]
    - Cool slightly.
  ],

  step[
    - Put the meat and *1 tbsp* of the saved fat in a large cast-iron or nonstick skillet.
    - Heat over medium-high, stirring occasionally, until crisp and deeply browned in spots.
    - Add any saved juices and toss.
    - Cook down to a moist glaze.
    - Move to a warm serving bowl.
  ],

  step(
    group("Tacos",
      ing("corn tortillas", (32, 48), prep: "warmed", aisle: "Bakery", called: "tortillas"),
      ing("medium white onion", 1, prep: "finely diced (about 1 cup)", aisle: "Produce", called: "onion"),
      ing("fresh cilantro", 0.5, "cup", prep: "leaves and tender stems, minced", aisle: "Produce", called: "cilantro"),
      ing("salsa verde", 1, "cup", note: "or another salsa", aisle: "Pantry", called: "salsa"),
      ing("limes", (3, 4), prep: "8 wedges each", aisle: "Produce", called: "lime"),
    ),
  )[
    - Chop the pineapple into large chunks.
    - Warm #qty("tortillas").
    - Serve at once with the meat, pineapple, onion, cilantro, salsa and lime.
    - Pack the meat into doubled tortillas.
  ],
)
