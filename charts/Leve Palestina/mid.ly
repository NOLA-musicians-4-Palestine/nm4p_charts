\version "2.24.1"

chorusAccompaniment = \relative g'' {
  \repeat volta 2 {
    g4. g16 g g2 |
    g4. g16 g g2 |
  }
  \repeat volta 2 {
    <g bf>2 <f a> |
    <ef g>2 f8 ef d4 |
  }
}

mid = {
  \leveForm
  \rehearsal "Chorus" "Accompaniment"
  \fit \chorusAccompaniment
  \break
  \rehearsal "Feature" "loop on cue"
  \lines 2 \fit \featureMelody
  \bar "|."
}
