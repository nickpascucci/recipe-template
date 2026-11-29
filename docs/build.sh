#!/usr/bin/env bash
# Builds build/accessibility.pdf, the annotated accessibility guide. Renders the
# sample recipe and the tacos recipe to SVG, exports where each tagged feature
# landed on the page, then lays numbered callouts over the page images.
set -euo pipefail
cd "$(dirname "$0")/.."

out=build/docs
mkdir -p "$out"

# Page size, and feature positions in points from each page's top-left corner.
positions='{
  import "/src/highlight.typ": words
  let at(it) = {
    let p = it.location().position()
    (page: p.page, x: p.x / 1pt, y: p.y / 1pt)
  }
  let tagged(label) = query(label).map(it => (..at(it), value: it.value))
  (
    size: (width: page.width / 1pt, height: page.height / 1pt),
    anchors: tagged(<recipe-anchor>),
    callouts: tagged(<recipe-callout>),
    checkboxes: query(<recipe-checkbox>).map(at),
    highlights: query(highlight).map(it => (..at(it), text: words(it.body))),
    freezable: query(<recipe-freezable>).map(at),
    timeline: query(<recipe-timeline>).map(at),
    time-note: query(<recipe-time-note>).map(at),
    continued: query(<recipe-continued>).map(at),
    aisles: tagged(<recipe-aisle>),
    items: tagged(<recipe-item>),
  )
}'

for source in docs/sample.typ examples/tacos-al-pastor.typ; do
  name=$(basename "$source" .typ)
  typst compile --root . "$source" "$out/$name-{p}.svg"
  typst eval --root . --in "$source" "$positions" >"$out/$name.json"
done

typst compile --root . docs/accessibility.typ build/accessibility.pdf
echo "wrote build/accessibility.pdf"
