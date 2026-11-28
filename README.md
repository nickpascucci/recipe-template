# Recipe template

A Typst template that prints a recipe for the counter:

- **Fronts:** title, time, cost, major equipment and diet, then two columns with
  each step's mise en place bowls level with its instructions.
- **Back of the first sheet:** a shopping list with amounts combined across the
  recipe, grouped by store aisle.

Requires [Typst](https://typst.app) 0.15. `just` is optional.

```sh
just build    # render examples/ into build/
just test     # logic and layout tests
just watch gnocchi
```

## Writing a recipe

```typ
#import "../lib.typ": group, ing, recipe, step

#recipe(
  title: "Buttered Toast",
  time: "5 min",
  cost: "$2",
  equipment: ("Toaster",),
  diet: "vegetarian",          // or "carnivore"
  servings: "1",

  step(
    group("Bread", ing("sourdough", 2, "slices", aisle: "Bakery")),
  )[Toast the bread.],

  step(
    group("Topping",
      ing("butter", 1, "tbsp", prep: "softened", aisle: "Dairy & Eggs"),
      ing("flaky salt", aisle: "Spices"),
    ),
  )[Spread with butter and sprinkle with salt.],
)
```

Save recipes in `examples/` and compile with the project root so that
`../lib.typ` resolves:

```sh
typst compile --root . examples/gnocchi.typ
```

### Order of use

Each `step` declares the groups it uses, in order, and the template places their
bowls beside it. List each group on the first step that uses it. A step may have
any number of groups, including none. A group's name is printed as its bowl's
title.

### Color coding

Each bowl has a light fill color, and the method highlights its ingredients in
the same color. A step highlights an ingredient's `name` plus any `called:`
words, for bowls used in that step or earlier:

```typ
group("Spices", called: "spices",
  ing("brussels sprouts", 1, "lb", called: "sprouts"),
  ing("limes", 2, called: "lime"),
)
```

Matching ignores case and covers whole words, so list plurals and short forms in
`called:`. The longest match wins, and a word shared by two bowls takes the color
of the most recent one. Twelve colors repeat in order. Color links a highlighted
word to its bowl, so print in color.

### `recipe`

| Argument | Meaning |
|---|---|
| `title`, `time`, `cost` | Required |
| `equipment` | Required array of major equipment |
| `diet` | Required: `"vegetarian"` or `"carnivore"` |
| `time-note` | Breakdown shown under the time |
| `servings`, `source` | Optional |
| `paper`, `font` | Default `"us-letter"`, `"Libertinus Serif"` |

### `ing(name, quantity, unit)`

- Quantity is a number, a range such as `(3, 4)`, or omitted.
- `prep:` appears on the front only.
- `aisle:` sets the shopping section: `Produce`, `Meat & Seafood`,
  `Dairy & Eggs`, `Bakery`, `Pantry`, `Spices`, or any other string.
- `buy: none` leaves an item off the list. `buy: ing(..)` lists a substitute,
  e.g. a whole can when the recipe uses one chile from it.

### Shopping list totals

Uses are combined by name, ignoring case, so spell an ingredient the same way
everywhere. Compatible units are added (3 tbsp + 1 tbsp = 4 tbsp, 1 lb + 8 oz =
1½ lb). Incompatible units are listed side by side. A measured item that also
has an unmeasured use reads "+ more".

### Fitting the page

The front uses the largest type from 12 pt down to 11 pt that fits one page,
with each step's bowls stacked. If none fits, bowls are tried two abreast: each
step with several bowls widens its mise en place column and reads left to right,
top to bottom.

A recipe too long either way continues at 11 pt with stacked bowls, under
repeated column headings. A step and its bowls stay on the same page unless
together they are taller than three quarters of a page.

### Printing

Print double-sided, flipping on the long edge. The shopping list is always page
2, and later cooking pages start on odd pages, so every cooking page can lie face
up:

```text
             sheet 1             sheet 2
  front   [ cooking 1     ]   [ cooking 2 ]
  back    [ shopping list ]   [ blank     ]
```

A one-page recipe uses just the first sheet.
