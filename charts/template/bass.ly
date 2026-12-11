\version "2.24.1"

tuneBass = \relative g, {
  \repeat percent 4 { g2. d4 | }
}

bass = {
  \tuneForm
  \rehearsal "A" ""
  \lines 2 \tuneBass
  \bar "|."
}
