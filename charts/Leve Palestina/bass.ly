\version "2.24.1"

chorusBass = \relative g, {
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
}

featureBass = \relative g, {
  \repeat volta 2 { \repeat percent 4 { g4 r8 f g4 r8 f | } }
  \repeat percent 3 { g4 r8 f g4 r8 f | }
  g4 r8 r f' ef d4 |
}

bass = {
  \leveForm
  \rehearsal "Chorus" ""
  \chorusBass
  \break
  \rehearsal "Feature" "loop on cue"
  \featureBass
  \bar "|."
}
