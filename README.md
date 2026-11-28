# Recipe template

A Typst template that prints a recipe on one sheet:

- **Front:** title, time, cost, major equipment, diet, mise en place bowls in
  three columns, and the method.
- **Back:** a shopping list with amounts combined across the recipe, grouped by
  store aisle.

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

Each `step` declares the groups it uses, in order. The template letters them
A, B, C… and prints them in that order, reading left to right, with the step
number on each card. A step may have any number of groups, including none.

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
of the most recent one. Twelve colors repeat in order; the bowl letters remain
the unambiguous reference, including on black-and-white printers.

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

The front uses the largest type from 12 pt down to 8 pt that fits one page. A
longer recipe continues onto more pages at 8 pt, and the shopping list moves to
the next even page so duplex printing still puts it on a reverse face.
