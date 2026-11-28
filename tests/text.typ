// Reads rendered highlights back as text, for layout.sh.

#let plain(body) = {
  if type(body) == str { body }
  else if body.has("text") { plain(body.text) }
  else if body.has("children") { body.children.map(plain).join(default: "") }
  else if body.has("body") { plain(body.body) }
  else if body.func() == [ ].func() { " " }
  else { "" }
}

/// Each highlight as "text:color", with spacing normalized.
#let highlighted(highlights) = {
  highlights
    .map(mark => plain(mark.body).replace(regex("\s+"), " ") + ":" + mark.fill.to-hex())
    .join(", ")
}
