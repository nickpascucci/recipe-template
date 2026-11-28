#import "../lib.typ": group, ing, recipe, step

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
    Toast the chiles in a large saucepan over medium-high, turning now and then,
    until puffed, pliable, spotted brown and fragrant, *about 5 min*. Add the
    stock (it should boil at once), pour everything into a small bowl, cover
    loosely and set aside.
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
    Wipe out the pan and heat the oil until shimmering. Add the spices and stir
    until fragrant but not browned, *about 30 sec*. Add the chipotle and sauce
    for *30 sec* more. Stir in the seasoning and take off the heat.
  ],

  step(
    group("Blender",
      ing("garlic", 3, "clove", aisle: "Produce"),
    ),
  )[
    Blend the pan contents, garlic, chiles and soaking liquid on high until
    completely smooth, *about 1 min*, scraping down as needed. Cool slightly.
  ],

  step(
    group("Pork",
      ing("boneless pork loin or sirloin roast", 2, "lb", note: "blade end", aisle: "Meat & Seafood", called: "pork"),
    ),
  )[
    Slice the pork as thin as possible (freeze *15 min* first if it is soft).
    One slice at a time, pound inside a split zip-top bag with a heavy skillet or
    meat pounder to under 1/4 inch. Collect in a large bowl.
  ],

  step[
    Add the marinade to the bowl and toss by hand until every piece is coated.
  ],

  step(
    group("Layer",
      ing("sliced bacon", 8, "oz", aisle: "Meat & Seafood", called: "bacon"),
    ),
  )[
    Line a disposable loaf pan with bacon, then alternate layers of pork and
    bacon until the meat is used up; heaping above the rim is fine. Wrap tightly
    and refrigerate *4–36 hr*.
  ],

  step[
    *Indoors:* heat the oven to *275°F*. Unwrap the pan, set it on a foil-lined
    rimmed sheet and roast until completely tender, *about 4 hr*; expect plenty
    of dripping fat. Cool slightly, cover with foil and refrigerate *2 hr to
    overnight*.
  ],

  step[
    *Outdoors (instead of step 7):* light half a chimney of charcoal and bank the
    ashed-over coals under one side of the grate, or set one side of a gas grill
    to low. Cook the unwrapped pan on the cool side, covered, holding about
    *275°F*, until the center reads *180–190°F*, *about 4 hr*. Cool, cover and
    chill as above.
  ],

  step[
    *To serve:* heat the oven to *350°F*. Unmold the meat, scrape off fat and
    jellied juices, and keep each separately. Shave the meat as thin as possible
    into a bowl.
  ],

  step(
    group("Pineapple",
      ing("small pineapple", 1, prep: "peeled, cored, quartered lengthwise", aisle: "Produce", called: "pineapple"),
    ),
  )[
    Melt the reserved fat if solid. Brush it over the pineapple on a foil-lined
    sheet and roast until completely tender, *about 25 min*. Cool slightly.
  ],

  step[
    *About 10 min* before the pineapple is done, crisp the meat with 1 tbsp of
    the fat in a large cast-iron or nonstick skillet over medium-high until
    deeply browned in spots. Add the reserved juices and reduce to a moist glaze.
    Move to a warm bowl.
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
    Chop the pineapple into large chunks. Serve at once with the meat, packed into
    doubled tortillas with onion, cilantro, salsa and lime.
  ],
)
