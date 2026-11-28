/// Choosing how to fit the cooking side on a page.

/// Returns `(columns, size)`: the number of bowl columns and the type size.
///
/// The largest size that fits one page with a single bowl column wins; failing
/// that, the largest that fits with two. A recipe too long for either takes one
/// column at the smallest size and runs onto further pages.
///
/// - sizes: candidate type sizes, largest first.
/// - fits: `(columns, size) => bool`.
#let pick-fit(sizes, fits) = {
  for columns in (1, 2) {
    for size in sizes {
      if fits(columns, size) { return (columns: columns, size: size) }
    }
  }
  (columns: 1, size: sizes.last())
}

/// Splits rows of the given heights into pages, in order, returning the row
/// indices on each. A row taller than a page gets one to itself.
///
/// - first: height available to rows on the first page.
/// - rest: height available to rows on each later page.
#let paginate(heights, first, rest) = {
  let pages = ()
  let current = ()
  let used = none
  for (index, height) in heights.enumerate() {
    let capacity = if pages.len() == 0 { first } else { rest }
    if current.len() > 0 and used + height > capacity {
      pages.push(current)
      current = ()
    }
    used = if current.len() == 0 { height } else { used + height }
    current.push(index)
  }
  pages.push(current)
  pages
}

/// For a recipe longer than one page, the largest size that needs no more pages
/// than the smallest does.
///
/// - sizes: candidate type sizes, largest first.
/// - pages: `size => int`.
#let pick-paged(sizes, pages) = {
  let fewest = pages(sizes.last())
  sizes.find(size => pages(size) <= fewest)
}
