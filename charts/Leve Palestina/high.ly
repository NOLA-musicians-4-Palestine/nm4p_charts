\version "2.24.1"

chorusMelody = \relative f' {
  \repeat volta 2 {
    f8 g g4 f8 g g4 |
    g8 a bf a bf a g4 |
  }
  \repeat volta 2 {
    bf8 a g f g a f ef |
    f8 g ef d f ef d4 |
  }
}

high = {
  \leveForm
  \rehearsal "Chorus" "Melody"
  \fitLow \chorusMelody
  \break
  \rehearsal "Feature" "loop on cue"
  \lines 2 \fitLow \featureMelody
  \bar "|."
}
