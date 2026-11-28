#import "../lib.typ": active, ahead, group, ing, option, pause, qty, recipe, step, timer, wait

#recipe(
  title: "Homemade Tacos al Pastor",
  source: [J. Kenji López-Alt, Serious Eats],
  time: "11 hr 20 min",
  timeline: (
    active(40, "prep"),
    wait(240, "chill", shown: "4–36 hr"),
    wait(240, "roast", shown: "about 4 hr"),
    wait(120, "chill", shown: "2 hr to overnight"),
    active(40, "crisp & serve"),
  ),
  cost: "£27.30",
  equipment: ("Stove", "Oven or grill", "Blender", "Disposable loaf pan"),
  diet: "carnivore",
  servings: "6–8",

  step(
    group("Chiles",
      ing("ancho chiles", 2, prep: "stemmed, seeded", aisle: "Pantry"),
      ing("pasilla chiles", 2, note: "or guajillo", prep: "stemmed, seeded", aisle: "Pantry"),
    ),
    group("Stock",
      ing("low-sodium chicken stock", 0.5, "cup", aisle: "Pantry", called: ("stock", "soaking liquid")),
    ),
  )[
    - Put the chiles in a large saucepan over medium-high.
    - Turn them occasionally as they toast.
    #timer("about 5 min")[until puffed, pliable, spotted brown and fragrant]
    - Add #qty("stock"), which should boil at once.
    - Pour the chiles and *soaking liquid* into a small bowl.
    - Set the bowl aside, loosely covered.
  ],

  step(
    group("Oil",
      ing("vegetable oil", 2, "tsp", aisle: "Pantry", called: "oil"),
    ),
    group("Spices",
      ing("ground cumin", 1, "tsp", aisle: "Spices", called: "cumin"),
      ing("dried Mexican oregano", 1, "tsp", aisle: "Spices", called: "oregano"),
      ing("achiote", 1, "tbsp", note: "powder or paste", aisle: "Spices"),
    ),
    group("Chipotle mix",
      ing("chipotle chile in adobo", 1,
        buy: ing("chipotle chiles in adobo", 1, "can", aisle: "Pantry"), called: "chipotle"),
      ing("adobo sauce", 2, "tsp", prep: "from the can", buy: none, called: "sauce"),
    ),
    group("Seasoning",
      ing("distilled white vinegar", 0.25, "cup", aisle: "Pantry"),
      ing("kosher salt", 2.5, "tsp", aisle: "Spices"),
      ing("sugar", 2, "tsp", aisle: "Pantry"),
    ),
  )[
    - Wipe out the saucepan.
    - Heat #qty("oil") until shimmering.
    - Stir in the spices.
    #timer("30 sec")[until fragrant but not browned]
    - Add the chipotle mix.
    #timer("30 sec")[until fragrant]
    - Stir in the seasoning.
    - Take the saucepan off the heat.
  ],

  step(
    group("Garlic",
      ing("garlic", 3, "clove", aisle: "Produce"),
    ),
  )[
    - Scrape the saucepan into a blender.
    - Add #qty("garlic"), the chiles and the soaking liquid.
    - Blend on high, scraping down the sides as needed.
    #timer("about 1 min")[until completely smooth]
    - Set the *marinade* aside to cool slightly.
  ],

  step(
    group("Pork",
      ing("boneless pork loin roast", 2, "lb", note: "blade end; sirloin also works", aisle: "Meat & Seafood", called: "pork"),
    ),
  )[
    - If the pork is too soft to slice, freeze it.
    #timer("15 min")[until firm, only if freezing]
    - Slice #qty("pork") as thin as possible.
    - Split the sides of a heavy zip-top bag.
    - Put one slice inside the bag.
    - Pound it to under 1/4 inch with a heavy skillet or meat pounder.
    - Move it to a large bowl.
    - Repeat with every slice.
  ],

  step[
    - Add the marinade to the bowl of pork.
    - Toss by hand until every piece is coated.
  ],

  step(
    group("Bacon",
      ing("sliced bacon", 8, "oz", aisle: "Meat & Seafood", called: "bacon"),
    ),
  )[
    - Line the bottom of the loaf pan with a layer of bacon.
    - Add a layer of marinated pork.
    - Keep alternating until the pork is used up; heaping above the rim is fine.
    - Wrap the *loaf* tightly in plastic.
    #pause("4–36 hr")[Refrigerate.]
  ],

  step[
    Choose one way to cook.
    #option("Indoors: oven")[
      - Heat the oven to *275°F*.
      - Unwrap the loaf.
      - Set it on a foil-lined rimmed sheet.
      - Put it in the oven; it will drip plenty of fat.
      #pause("about 4 hr")[Roast until completely tender.]
    ]
    #option("Outdoors: charcoal or gas grill")[
      - For charcoal, light half a chimney and wait until the coals turn gray.
      - For charcoal, spread the coals under one side of the grate.
      - For gas, set one side to low and leave the other off.
      - Set the unwrapped loaf on the cool side.
      - Cover the grill.
      - Add coals or adjust burners to hold about *275°F*.
      #timer("about 4 hr")[until the center reads 180–190°F]
    ]
    - Let the loaf cool slightly.
    - Cover it with foil.
    #pause("2 hr to overnight")[Refrigerate.]
  ],

  step[
    - Heat the oven to *350°F*.
    - Unmold the loaf.
    - Scrape off the fat and jellied juices.
    - Save the *fat* and the *juices* separately.
    - Shave the loaf as thin as possible.
    - Collect the *shavings* in a bowl.
  ],

  step(
    group("Pineapple",
      ing("small pineapple", 1, prep: "peeled, cored, quartered lengthwise", aisle: "Produce", called: "pineapple"),
    ),
  )[
    - If the fat is solid, melt it in the microwave or oven.
    - Put #qty("pineapple") on a foil-lined rimmed sheet.
    - Brush it with the fat.
    #ahead[start step 10 when *10 min* remain on this timer.]
    - Roast at *350°F*.
    #timer("about 25 min")[until completely tender]
    - Let it cool slightly.
  ],

  step[
    - Put the shavings and 1 tbsp of the fat in a large cast-iron or nonstick skillet.
    - Cook over medium-high, stirring occasionally, until crisp and deeply browned in spots.
    - Toss in any juices.
    - Cook down to a moist glaze.
    - Move the shavings to a warm serving bowl.
  ],

  step(
    group("Tortillas",
      ing("corn tortillas", (32, 48), aisle: "Bakery", called: "tortillas"),
    ),
    group("Toppings",
      ing("medium white onion", 1, prep: "finely diced (about 1 cup)", aisle: "Produce", called: "onion"),
      ing("fresh cilantro", 0.5, "cup", prep: "leaves and tender stems, minced", aisle: "Produce", called: "cilantro"),
      ing("salsa verde", 1, "cup", note: "or another salsa", aisle: "Pantry", called: "salsa"),
      ing("limes", (3, 4), prep: "8 wedges each", aisle: "Produce", called: "lime"),
    ),
  )[
    - Chop the pineapple into large chunks.
    - Warm #qty("tortillas").
    - Set out the toppings.
    - Serve the shavings and pineapple at once.
    - Pack them into doubled tortillas.
  ],
)
