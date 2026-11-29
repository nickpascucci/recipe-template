# Run logic and layout tests
test:
    typst compile --root . -f pdf tests/quantity.typ /dev/null
    typst compile --root . -f pdf tests/shopping.typ /dev/null
    typst compile --root . -f pdf tests/highlight.typ /dev/null
    typst compile --root . -f pdf tests/fit.typ /dev/null
    typst compile --root . -f pdf tests/fractions.typ /dev/null
    typst compile --root . -f pdf tests/timeline.typ /dev/null
    bash tests/layout.sh

# Render every example into build/
build:
    mkdir -p build
    for f in examples/*.typ; do typst compile --root . "$f" "build/$(basename "$f" .typ).pdf" || exit 1; done

# Build the annotated accessibility guide into build/accessibility.pdf
docs:
    bash docs/build.sh

# Re-render one example on save, e.g. `just watch gnocchi`
watch name:
    mkdir -p build
    typst watch --root . "examples/{{name}}.typ" "build/{{name}}.pdf"
