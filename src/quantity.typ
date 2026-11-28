/// Units and quantities.
///
/// A quantity is `none` (unmeasured, e.g. "to taste"), a number, or a
/// `(low, high)` array for a range.

#let unit-aliases = (
  "teaspoon": "tsp", "teaspoons": "tsp",
  "tablespoon": "tbsp", "tablespoons": "tbsp",
  "fluid ounce": "fl oz", "fluid ounces": "fl oz",
  "pint": "pt", "pints": "pt",
  "quart": "qt", "quarts": "qt",
  "gallon": "gal", "gallons": "gal",
  "ounce": "oz", "ounces": "oz",
  "pound": "lb", "pounds": "lb", "lbs": "lb",
  "gram": "g", "grams": "g",
  "kilogram": "kg", "kilograms": "kg",
  "milliliter": "ml", "milliliters": "ml",
  "liter": "l", "liters": "l",
)

#let abbreviations = ("tsp", "tbsp", "fl oz", "pt", "qt", "gal", "oz", "lb", "g", "kg", "ml", "l")

/// Canonical singular spelling of a unit. Unknown units such as "clove" or
/// "can" are lowercased and singularized.
#let normalize-unit(unit) = {
  if unit == none { return none }
  let unit = lower(unit.trim())
  if unit in unit-aliases { return unit-aliases.at(unit) }
  if unit in abbreviations { return unit }
  if unit.ends-with("ches") or unit.ends-with("shes") { return unit.slice(0, -2) }
  if unit.ends-with("s") { return unit.slice(0, -1) }
  unit
}

#let fractions = (
  (1 / 8, "⅛"), (1 / 4, "¼"), (1 / 3, "⅓"), (3 / 8, "⅜"), (1 / 2, "½"),
  (5 / 8, "⅝"), (2 / 3, "⅔"), (3 / 4, "¾"), (7 / 8, "⅞"),
)

/// Formats a non-negative number, preferring cooking fractions.
#let format-number(value) = {
  let nearest = calc.round(value)
  if calc.abs(value - nearest) < 0.005 { return str(int(nearest)) }
  let whole = int(calc.floor(value))
  for (fraction, glyph) in fractions {
    if calc.abs(value - whole - fraction) < 0.005 {
      return if whole == 0 { glyph } else { str(whole) + glyph }
    }
  }
  str(calc.round(value, digits: 2))
}

#let pluralize(unit) = {
  if unit in abbreviations { unit }
  else if unit.ends-with("ch") or unit.ends-with("sh") { unit + "es" }
  else { unit + "s" }
}

/// Human-readable amount, e.g. "½ cup", "3 cloves", "32–48".
#let format-qty(qty, unit) = {
  if qty == none { return "" }
  let unit = normalize-unit(unit)
  let (low, high) = if type(qty) == array { qty } else { (qty, qty) }
  let number = if low == high {
    format-number(low)
  } else {
    format-number(low) + "–" + format-number(high)
  }
  if unit == none { return number }
  number + " " + if high > 1 { pluralize(unit) } else { unit }
}
