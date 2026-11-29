# Recipe template

A Typst template that prints a recipe for the counter:

- **Fronts:** title, time, cost, major equipment and diet, then two columns with
  each step's mise en place bowls level with its instructions.
- **Back of the first sheet:** a shopping list with amounts combined across the
  recipe, grouped by store aisle.

Requires [Typst](https://typst.app) 0.15 and the
[Atkinson Hyperlegible](https://www.brailleinstitute.org/freefont/) font,
installed or passed with `--font-path`. `just` is optional.

```sh
just build    # render examples/ into build/
just test     # logic and layout tests
just watch gnocchi
```

Read [Accessibility](#accessibility) before writing a recipe or changing the
design.

## Writing a recipe

```typ
#import "../lib.typ": group, ing, qty, recipe, step, timer

#recipe(
  title: "Buttered Toast",
  time: "5 min",
  cost: "$2",
  equipment: ("Toaster",),
  diet: "vegetarian",          // or "carnivore"
  servings: "1",

  step(
    group("Bread", ing("sourdough", 2, "slices", aisle: "Bakery")),
  )[
    - Toast the bread.
    #timer("2 min")[until golden]
  ],

  step(
    group("Topping",
      ing("butter", 1, "tbsp", prep: "softened", aisle: "Dairy & Eggs"),
      ing("flaky salt", aisle: "Spices"),
    ),
  )[
    - Spread with #qty("butter").
    - Sprinkle with flaky salt.
  ],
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

### Instructions

Write a step's actions as a list with one action per item. Each prints with a
checkbox. These go between or after the items:

| Markup | Use |
|---|---|
| `#qty("oil")` | An amount and ingredient, such as "3 tbsp oil", inside a sentence |
| `#timer("3–5 min")[until browned]` | Something to time, with the sign it is done |
| `#pause("4 hr")[Refrigerate.]` | A long wait where the cook can walk away |
| `#ahead[start step 10 at *10 min* left.]` | A warning to act before this step ends |
| `#option("Grill")[ ... ]` | One of several ways to do a step |

`qty` takes the name or a `called` alias of one measured ingredient from this step
or an earlier one. Compiling fails if the term matches none, several, or one
without a quantity. A step and its alternatives stay on one page when they fit.

### Color coding

Each bowl has a pale fill, and the method highlights its ingredients in the same
color. A step highlights a bowl's title, and each ingredient's `name`
plus any `called:` words, for bowls used in that step or earlier. A group takes
`called:` too, for other words that mean the whole bowl:

```typ
group("Aromatics",
  ing("yellow onion", 1, called: "onion"),
  ing("garlic cloves", 3, called: "garlic"),
)
```

Matching ignores case and covers whole words, so list plurals and short forms in
`called:`. The longest match wins, and a word shared by two bowls takes the color
of the most recent one.

Six colors are shared out in order of use. Bowls side by side, and bowls a step
names together, get different colors; otherwise a bowl takes the color unused for
longest. Color links a highlighted word to its bowl, so print in color.

### `recipe`

| Argument | Meaning |
|---|---|
| `title`, `time`, `cost` | Required |
| `equipment` | Required array of major equipment |
| `diet` | Required: `"vegetarian"` or `"carnivore"` |
| `timeline` | Phases drawn to scale under the facts; see below |
| `time-note` | Breakdown shown under the time; overrides the timeline totals |
| `servings`, `source` | Optional |
| `freezable` | `true` puts a blue snowflake at the right of the title |
| `paper`, `font` | Default `"us-letter"`, Atkinson Hyperlegible with Libertinus Serif as fallback |

### Timeline

For a recipe with long waits, `timeline` draws its time to scale across the page:
dark for hands-on work, gray for waiting, each phase labelled at its start. The
totals of each kind print under the time unless `time-note` is given.

```typ
#import "../lib.typ": active, wait
#recipe(
  ..
  timeline: (
    active(40, "prep"),
    wait(240, "chill", shown: "4–36 hr"),
    active(40, "crisp & serve"),
  ),
)
```

Minutes set the length. `shown:` sets the printed duration, such as a range.
Labels that would collide join into one run, in phase order. Leave the timeline
off a recipe with no wait worth planning around.

### `ing(name, quantity, unit)`

- Quantity is a number, a range such as `(3, 4)`, or omitted.
- `prep:` appears on the front only.
- `note:` is advice for choosing the item, such as a substitute or weight. It
  appears on the front and the shopping list.
- `optional: true` marks the item on both. The shopping list shows it when every
  use of the item is optional.
- `aisle:` sets the shopping section: `Produce`, `Meat & Seafood`,
  `Dairy & Eggs`, `Bakery`, `Pantry`, `Spices`, or any other string.
- `buy: none` leaves an item off the list. `buy: ing(..)` lists a substitute,
  e.g. a whole can when the recipe uses one chile from it.

### Shopping list totals

Uses are combined by name, ignoring case, so spell an ingredient the same way
everywhere. Compatible units are added (3 tbsp + 1 tbsp = 4 tbsp, 1 lb + 8 oz =
1 1/2 lb). Incompatible units are listed side by side. A measured item that also
has an unmeasured use reads "+ more".

### Fitting the page

The front uses the largest type from 16 pt down to 11 pt that fits one page,
with each step's bowls stacked. If none fits, bowls are tried two abreast: each
step with several bowls widens its mise en place column and reads left to right,
top to bottom.

A recipe too long either way continues onto more pages with stacked bowls under
repeated column headings, at the largest size that needs no more pages than 11 pt
would. The shopping list uses 12 pt. Bold text in a step never wraps, so keep it
to short phrases such as timings. A step and its bowls stay on the same page
unless together they are taller than three quarters of a page.

### Printing

Print double-sided, flipping on the long edge. The shopping list is always page
2, and later cooking pages start on odd pages, so every cooking page can lie face
up:

```text
             sheet 1             sheet 2
  front   [ cooking 1     ]   [ cooking 2 ]
  back    [ shopping list ]   [ blank     ]
```

A one-page recipe uses just the first sheet. A cooking page with more steps on a
later sheet says "Continued" with an arrow at its bottom right.

## Accessibility

The goal is a recipe that is easy to follow with little to hold in memory. Design
and write for a cook who:

- has good color vision,
- may be short-sighted and read from across a counter, and
- can keep only a few things in mind at once, and gets interrupted.

### What the template provides

`just docs` builds an annotated guide, `build/accessibility.pdf`: a sample
recipe's pages with each feature numbered and explained.

| Need | Provision |
|---|---|
| Read at a distance | Atkinson Hyperlegible, designed for low vision, at 11 to 16 pt |
| Legible amounts | Bold, leading each ingredient, fractions in full-size digits |
| Find the ingredients | Bowls level with the step that first uses them |
| Match words to bowls | One of six fill colors per bowl, repeated behind its ingredients in the method |
| Plan the day | A to-scale timeline of hands-on and waiting time |
| Keep your place | A checkbox for each action and a rule between steps |
| Notice time | Gray blocks with a clock or pause icon |
| Look ahead | A dashed "Heads up" block |
| See the whole recipe | Cooking pages face up, shopping list behind the first sheet |
| Shop without recall | Combined amounts by aisle, with substitutes and optional items |

### Writing recipes

**Actions**

- Give each list item one action and start it with the verb. Put any condition
  first: "If the pork is soft, freeze it."
- Refer to a bowl by its title wherever everything in it goes in together: "Add
  the aromatics."
- State the amount of an ingredient added on its own, with `qty`. Declare a
  separate `ing` for each portion of a divided ingredient so every amount is
  exact.
- Name anything you make where you make it ("This is the *marinade*.") and use
  that word every time afterward.
- Keep everything a step needs within the step. Repeat a short instruction in
  full where a reference such as "as above" would send the reader back.

**Time**

- Give every timed action a `timer` that says how the cook knows it is done.
- Use `pause` for any wait long enough to leave the kitchen.
- Give a recipe with such waits a `timeline`, matching its phases to the steps.
- Where one step must start during another, put `ahead` before the timer it
  overlaps.
- Put alternative methods in one step as `option` blocks, so the numbering stays a
  single sequence.

**Ingredients**

- Title each bowl with a noun for its contents that reads naturally in a step,
  such as "Spices" or "Leek base". A verb such as "Heat" reads as an instruction.
- Group ingredients that go in together into one bowl, so its title can stand for
  all of them.
- Describe cutting and other preparation in `prep:`, so it can be done before the
  heat is on.
- List every word the method uses for an ingredient in `called:`, and prefer one
  word throughout. An unlisted word gets no highlight.
- Record substitutes and package weights in `note:`, and use `optional: true`, so
  both reach the shopping list.
- When estimating cost, don't be too precise - round to whole numbers.

**Text**

- Bold only timings, temperatures, settings and names of things you make. Keep
  each bold phrase short, because it never wraps.
- Write fractions as "1 1/2". Typst sets them with the font's `frac` feature
  where the font has a glyph (1/2, 1/4, 3/4). Thirds and eighths stay as typed.

### Changing the design

- Keep 11 pt as the smallest cooking type. Add a page before shrinking further.
- Reserve color for ingredient identity. Callouts and the timeline stay black
  and gray. The freezer snowflake beside the title is the one exception.
- Keep the palette small and the fills borderless; adjacency does most of the
  linking, and color only has to separate neighbours.
- Pair every color cue with a second one, such as a title, icon or label.
- Keep body text at a contrast of at least 4.5:1 against its background.
- Keep a step and its bowls together on one page.
- Check that any new symbol exists in the font.

### Checking a recipe

Print at 100% scale, in color, double-sided, then:

1. Stand where you cook and read an amount, a timer and a step number. Remove
   glasses if you cook without them.
2. Follow each step using only its row. Note any point where you have to search
   elsewhere.
3. Look for each highlighted word's bowl. Note any colors you confuse.
4. Shop from the back page alone and confirm nothing needed is missing.

### Known limitations

- A highlighted word is tied to its bowl by color alone. Red and orange are the
  closest pair. Black-and-white printing loses the link.
- Colors repeat in a long recipe, so a step that names a bowl from much earlier
  may share a color with a nearby bowl, when more than six bowls are in play.
- Timeline minutes are the author's estimate, and a range shows at one length.
- Preparation and notes on the cooking pages are gray italic, which is harder to
  read than the surrounding text.
- The source, time breakdown and header labels print smaller than the cooking
  text, down to about 8 pt.
- Later cooking pages carry no title or page number.
- The rules between steps are faint.
- A long recipe can need more than two cooking sheets.
