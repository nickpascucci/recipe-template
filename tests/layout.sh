#!/usr/bin/env bash
# Checks pagination, placement and input validation of rendered recipes.
set -uo pipefail
cd "$(dirname "$0")/.."

failures=0
fail() { echo "FAIL: $*"; failures=$((failures + 1)); }

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

typst fonts | grep -x "Atkinson Hyperlegible" >/dev/null ||
  fail "the Atkinson Hyperlegible font is not installed"

# Prints "<shopping list page> <total pages>".
pages() {
  local shopping
  rm -f "$scratch"/*.png
  shopping=$(typst eval --root . --in "$1" \
    'query(<recipe-shopping>).first().location().page()') || return 1
  typst compile --root . --ppi 10 "$1" "$scratch/{p}.png" || return 1
  local rendered=("$scratch"/*.png)
  echo "$shopping ${#rendered[@]}"
}

# "<file> <shopping list page> <total pages>". The shopping list backs the first
# sheet, even when the method runs onto more.
for expected in "examples/gnocchi.typ 2 2" "examples/tacos-al-pastor.typ 2 5" \
  "tests/fixtures/crowded.typ 2 2"; do
  read -r file want <<<"$expected"
  result=$(pages "$file" 2>&1)
  [[ $result == "$want" ]] || fail "$file: want shopping list page and total of $want, got: $result"
done

# Method pages are all front faces, so that their sheets can lie side by side.
for expected in "examples/tacos-al-pastor.typ [1,3,5]" "tests/fixtures/overflow.typ [1,3,5,"; do
  read -r file want <<<"$expected"
  result=$(typst eval --root . --in "$file" \
    '{ import "/tests/alignment.typ": step-pages; step-pages(query(<recipe-anchor>)) }' 2>&1)
  [[ $result == "$want"* ]] || fail "$file: want method on pages $want, got: $result"
  [[ $result =~ [02468][],] ]] && fail "$file: method on a back face: $result"
done
result=$(pages tests/fixtures/overflow.typ 2>&1)
[[ $result == "2 "* ]] || fail "overflow: want shopping list on page 2, got: $result"

for file in examples/*.typ tests/fixtures/overflow.typ tests/fixtures/tall-step.typ \
  tests/fixtures/crowded.typ; do
  result=$(typst eval --root . --in "$file" \
    '{ import "/tests/alignment.typ": problems; problems(query(<recipe-anchor>)) }' 2>&1)
  [[ $result == "[]" ]] || fail "$file: bowl alignment: $result"
done

# Bowls sit two abreast only when that brings a recipe onto one page.
for expected in examples/gnocchi:1 examples/tacos-al-pastor:1 tests/fixtures/crowded:2; do
  file="${expected%:*}.typ"
  result=$(typst eval --root . --in "$file" \
    '{ import "/tests/alignment.typ": bowls-abreast; bowls-abreast(query(<recipe-anchor>)) }' 2>&1)
  [[ $result == "${expected#*:}" ]] || fail "$file: want ${expected#*:} bowls abreast, got: $result"
done

highlights=$(typst eval --root . --in tests/fixtures/highlight.typ \
  'query(highlight).map(h => h.body.text + ":" + h.fill.to-hex()).join(", ")' 2>&1)
# The three bowls are red, blue and yellow.
want='"Oil:#f6cbc6, dressing:#c9dcf0, pepper flakes:#c9dcf0, lemon:#c9dcf0, oil:#f4e6a2"'
[[ $highlights == "$want" ]] || fail "highlight: want $want, got: $highlights"

# Inline amounts print beside the ingredient in its bowl's color.
amounts=$(typst eval --root . --in tests/fixtures/qty.typ \
  '{ import "/tests/text.typ": highlighted; highlighted(query(highlight)) }' 2>&1)
[[ $amounts == *'3 tbsp oil:#f6cbc6'* ]] ||
  fail "inline amount: want 3 tbsp oil in red, got: $amounts"

# Bowls named in one step differ in color, even once the palette has cycled.
palette=$(typst eval --root . --in tests/fixtures/palette.typ \
  '{ import "/tests/text.typ": highlighted; highlighted(query(highlight)) }' 2>&1)
[[ $palette == *'apple:#f6cbc6, grape:#c9dcf0'* ]] ||
  fail "palette: want apple red and grape blue, got: $palette"

# A timeline draws one strip in the header and sums its time under the total.
for expected in "tests/fixtures/timeline.typ 1" "examples/gnocchi.typ 0"; do
  read -r file want <<<"$expected"
  result=$(typst eval --root . --in "$file" 'query(<recipe-timeline>).len()' 2>&1)
  [[ $result == "$want" ]] || fail "$file: want $want timeline strips, got: $result"
done
summary=$(typst eval --root . --in tests/fixtures/timeline.typ \
  'query(<recipe-time-note>).map(note => note.value).join()' 2>&1)
[[ $summary == '"15 min hands-on · 55 min waiting"' ]] ||
  fail "timeline: want the hands-on summary as the time note, got: $summary"

output=$(typst compile --root . -f pdf tests/fixtures/bad-timeline.typ /dev/null 2>&1) &&
  fail "bad timeline: compiled successfully"
[[ $output == *"active(..) and wait(..)"* ]] || fail "bad timeline: missing message: $output"

# A cooking page with another after it says so at its foot.
for expected in "examples/tacos-al-pastor.typ [1,3]" "examples/one-pot-mexican-chicken-rice.typ [1]" \
  "examples/gnocchi.typ []"; do
  read -r file want <<<"$expected"
  result=$(typst eval --root . --in "$file" 'query(<recipe-continued>).map(m => m.location().page())' 2>&1)
  [[ $result == "$want" ]] || fail "$file: want continued markers on pages $want, got: $result"
done

# A freezable recipe shows a snowflake at the right of its title, on the first
# page: below the top margin, within the title's first line, right of center.
for expected in "tests/fixtures/freezable.typ [[1,true]]" "examples/gnocchi.typ []"; do
  read -r file want <<<"$expected"
  result=$(typst eval --root . --in "$file" \
    'query(<recipe-freezable>).map(m => m.location().position())
      .map(p => (p.page, p.y >= 0.5in and p.y < 0.9in and p.x > 4.25in))' 2>&1)
  [[ $result == "$want" ]] || fail "$file: want snowflakes at $want (page, in title row), got: $result"
done

output=$(typst compile --root . -f pdf tests/fixtures/bad-qty.typ /dev/null 2>&1) &&
  fail "bad amount: compiled successfully"
[[ $output == *"no ingredient"* ]] || fail "bad amount: missing message: $output"

output=$(typst compile --root . -f pdf tests/fixtures/bad-diet.typ /dev/null 2>&1) &&
  fail "bad diet: compiled successfully"
[[ $output == *"diet must be"* ]] || fail "bad diet: missing validation message: $output"

((failures == 0)) && echo "layout tests passed"
exit $((failures > 0))
