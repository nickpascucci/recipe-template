/// A to-scale strip of a recipe's time, showing when the cook is needed and
/// when the food can be left alone.

#import "steps.typ": shade

/// A stretch of hands-on work, for `recipe(timeline: ..)`.
///
/// - minutes: length used to draw the phase to scale.
/// - label: what happens, such as "prep".
/// - shown: duration to print in place of `minutes`, such as "4–36 hr".
#let active(minutes, label, shown: none) = (kind: "active", minutes: minutes, label: label, shown: shown)

/// A stretch of waiting, such as chilling, baking or resting. Arguments as for
/// `active`.
#let wait(minutes, label, shown: none) = (kind: "wait", minutes: minutes, label: label, shown: shown)

/// A duration in minutes as "40 min", "1 hr" or "1 hr 20 min".
#let format-minutes(minutes) = {
  let (hours, rest) = (calc.quo(minutes, 60), calc.rem(minutes, 60))
  let parts = ()
  if hours > 0 { parts.push(str(hours) + " hr") }
  if rest > 0 or hours == 0 { parts.push(str(rest) + " min") }
  parts.join(" ")
}

/// Minutes of hands-on and waiting time, as `(active: .., wait: ..)`.
#let totals(phases) = (
  active: phases.filter(phase => phase.kind == "active").map(phase => phase.minutes).sum(default: 0),
  wait: phases.filter(phase => phase.kind == "wait").map(phase => phase.minutes).sum(default: 0),
)

/// Position and width of each phase across `width`. Each gets `minimum` so a
/// short phase stays visible, and the rest is shared in proportion to minutes.
#let segments(phases, width, gap: 0pt, minimum: 0pt) = {
  let total = phases.map(phase => phase.minutes).sum()
  let spare = width - gap * (phases.len() - 1) - minimum * phases.len()
  let x = 0pt
  let placed = ()
  for phase in phases {
    let span = minimum + spare * phase.minutes / total
    placed.push((x: x, width: span))
    x += span + gap
  }
  placed
}

/// Joins labels that would collide into runs, given `(x, width)` spans in
/// order. A label joins the run before it when it starts less than `gap` after
/// that run ends; a run is as wide as its labels with `separator` between them.
/// Returns `(x, width, members)` for each run.
#let merge-labels(spans, gap: 0pt, separator: 0pt) = {
  let runs = ()
  for (index, span) in spans.enumerate() {
    if runs.len() > 0 and span.x < runs.last().x + runs.last().width + gap {
      runs.last().width += separator + span.width
      runs.last().members.push(index)
    } else {
      runs.push((x: span.x, width: span.width, members: (index,)))
    }
  }
  runs
}

/// Row of each label, given `(x, width)` spans in order: the first row where
/// the label starts `gap` clear of the previous label on that row.
#let label-rows(spans, gap: 0pt) = {
  let ends = ()
  let rows = ()
  for span in spans {
    let row = ends.position(end => span.x >= end + gap)
    if row == none {
      row = ends.len()
      ends.push(0pt)
    }
    ends.at(row) = span.x + span.width
    rows.push(row)
  }
  rows
}

// Hands-on time is dark because it needs the cook. Waiting time takes the gray
// of the timing callouts in the method.
#let fills = (active: luma(55), wait: shade)
#let muted = luma(90)

#let swatch(kind) = box(width: 0.75em, height: 0.75em, baseline: 0.05em, fill: fills.at(kind))

// Each kind of time with its total, as `(kind, words)` pairs.
#let summary-parts(phases) = {
  let sums = totals(phases)
  (("active", "hands-on"), ("wait", "waiting"))
    .filter(((kind, _)) => sums.at(kind) > 0)
    .map(((kind, word)) => (kind, format-minutes(sums.at(kind)) + " " + word))
}

/// Totals as text, e.g. "40 min hands-on · 10 hr waiting".
#let summary-text(phases) = summary-parts(phases).map(((_, words)) => words).join(" · ")

/// Totals with a swatch of each kind's color before it. Each total stays on one
/// line; the list breaks between totals.
#let summary(phases) = {
  summary-parts(phases)
    .map(((kind, words)) => [#swatch(kind)~#words.replace(" ", "\u{a0}")])
    .join([ · ])
}

/// Checks `recipe(timeline: ..)`, failing with a message on a bad phase.
#let check(phases) = {
  assert(type(phases) == array and phases.len() > 0, message: "timeline must be an array of active(..) and wait(..) phases")
  for phase in phases {
    assert(
      type(phase) == dictionary and phase.at("kind", default: none) in ("active", "wait"),
      message: "timeline takes active(..) and wait(..) phases, got: " + repr(phase),
    )
    assert(
      type(phase.minutes) == int and phase.minutes > 0,
      message: "timeline phase minutes must be a positive whole number: " + repr(phase),
    )
  }
}

/// The phases drawn to scale across the available width. Each label sits at
/// its phase's start; labels that would collide join into one run, in the same
/// order as the phases, and runs that still collide drop to a lower row.
#let strip(phases) = layout(size => {
  let bar = 0.6em.to-absolute()
  let tick = 0.3em.to-absolute()
  let small(body) = text(size: 0.75em, fill: muted, body)
  let separator = small(" · ")
  let spans = segments(phases, size.width, gap: 2pt, minimum: 2pt)
  let labels = phases.map(phase => small({
    phase.label + " "
    text(weight: "bold", fill: black, if phase.shown != none { phase.shown } else { format-minutes(phase.minutes) })
  }))
  let runs = merge-labels(
    spans.zip(labels).map(((span, label)) => (x: span.x, width: measure(label).width)),
    gap: 0.8em.to-absolute(),
    separator: measure(separator).width,
  ).map(run => {
    let body = run.members.map(member => labels.at(member)).join(separator)
    let width = measure(body).width
    // A run that would overrun the right edge ends there.
    (..run, x: calc.max(0pt, calc.min(run.x, size.width - width)), width: width, body: body)
  })
  let rows = label-rows(runs, gap: 0.8em.to-absolute())
  let row-height = calc.max(..labels.map(label => measure(label).height)) + 0.35em.to-absolute()
  let count = calc.max(..rows) + 1
  block(width: size.width, height: bar + tick + count * row-height, {
    for (phase, span) in phases.zip(spans) {
      place(dx: span.x, rect(width: span.width, height: bar, fill: fills.at(phase.kind)))
    }
    for (run, row) in runs.zip(rows) {
      let top = bar + tick + row * row-height
      for member in run.members {
        let x = spans.at(member).x
        place(line(start: (x, bar), end: (x, top), stroke: 0.5pt + muted))
      }
      place(dx: run.x, dy: top, run.body)
    }
  })
})
