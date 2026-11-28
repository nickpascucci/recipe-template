#import "../src/layout.typ": fraction-features

// Atkinson Hyperlegible sets 1/2, 1/4 and 3/4 as glyphs under the frac feature.
#assert.eq(fraction-features, ("frac",))
