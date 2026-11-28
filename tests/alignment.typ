// Placement checks over the `<recipe-anchor>` markers of a rendered recipe,
// evaluated by layout.sh.

// Lowest position content may start at on US letter paper.
#let page-bottom = 11in - 0.5in

#let place(marker) = {
  let position = marker.location().position()
  (..marker.value, page: position.page, x: position.x, y: position.y)
}

// Whether `a` comes strictly before `b` reading down the pages.
#let above(a, b) = a.page < b.page or (a.page == b.page and a.y < b.y)

/// The largest number of bowls any step places side by side.
#let bowls-abreast(markers) = {
  let rows = (:)
  for bowl in markers.map(place).filter(anchor => anchor.kind == "bowl") {
    let row = repr((bowl.step, bowl.page, bowl.y))
    rows.insert(row, rows.at(row, default: 0) + 1)
  }
  calc.max(0, ..rows.values())
}

/// The pages holding method steps.
#let step-pages(markers) = {
  markers.map(place).filter(anchor => anchor.kind == "step").map(anchor => anchor.page).dedup()
}

/// Returns a description of every misplaced bowl.
#let problems(markers) = {
  let anchors = markers.map(place)
  let steps = anchors.filter(anchor => anchor.kind == "step")
  let bowls = anchors.filter(anchor => anchor.kind == "bowl")
  let found = ()
  if bowls.len() == 0 { found.push("no bowl markers") }

  for anchor in anchors {
    if anchor.y >= page-bottom {
      found.push(anchor.kind + " of step " + str(anchor.step) + " is off the page")
    }
  }

  for (index, current) in steps.enumerate() {
    let own = bowls.filter(bowl => bowl.step == current.step)
    if own.len() == 0 { continue }
    let name = "step " + str(current.step)
    let first = own.first()
    if first.page != current.page or calc.abs((first.y - current.y).pt()) > 0.1 {
      found.push(name + ": first bowl is not level with the step")
    }
    if own.any(bowl => bowl.x >= current.x) {
      found.push(name + ": bowl is not left of the method")
    }
    let next = steps.at(index + 1, default: none)
    if next != none and own.any(bowl => not above(bowl, next)) {
      found.push(name + ": bowl runs into the next step")
    }
  }
  found
}
