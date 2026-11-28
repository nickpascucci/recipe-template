#!/usr/bin/env bash
# Checks pagination and input validation of rendered recipes.
set -uo pipefail
cd "$(dirname "$0")/.."

failures=0
fail() { echo "FAIL: $*"; failures=$((failures + 1)); }

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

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

for example in examples/*.typ; do
  result=$(pages "$example" 2>&1)
  [[ $result == "2 2" ]] || fail "$example: want shopping list on page 2 of 2, got: $result"
done

if result=$(pages tests/fixtures/overflow.typ 2>&1); then
  read -r shopping total <<<"$result"
  ((shopping > 2 && shopping % 2 == 0 && shopping == total)) ||
    fail "overflow: want shopping list on a final even page, got: $result"
else
  fail "overflow: $result"
fi

highlights=$(typst eval --root . --in tests/fixtures/highlight.typ \
  'query(highlight).map(h => h.body.text + ":" + h.fill.to-hex()).join(", ")' 2>&1)
# Bowls A, B and C are red, blue and yellow.
want='"Oil:#ffd6d6, dressing:#d6e8ff, pepper flakes:#d6e8ff, lemon:#d6e8ff, oil:#fff1b8"'
[[ $highlights == "$want" ]] || fail "highlight: want $want, got: $highlights"

output=$(typst compile --root . -f pdf tests/fixtures/bad-diet.typ /dev/null 2>&1) &&
  fail "bad diet: compiled successfully"
[[ $output == *"diet must be"* ]] || fail "bad diet: missing validation message: $output"

((failures == 0)) && echo "layout tests passed"
exit $((failures > 0))
