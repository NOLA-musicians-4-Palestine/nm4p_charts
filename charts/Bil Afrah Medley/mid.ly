\version "2.24.1"

chirakAccompanimentLow = \relative g {
  \repeat unfold 7 { r4 g8 g r4 g4 | }
  r2 e'8 fs e fs |
  g1 |
  r4 g,8 g r4 g4 |
  r4 g8 g r4 g4 |
  r2 e'8 fs e fs |
  g1 |
  r4 g,8 g r4 g4 |
  \repeat unfold 2 { r4 g8 g r4 g4 | }
}

mid = {
  \yaHabibiForm
  \rehearsal "A Accompaniment" "1st time or when someone else is featured"
  \lines 2 \fitLow \yaHabibiAccompanimentA
  \break
  \rehearsal "A Melody" "2nd time"
  \lines 2 \fit \yaHabibiMelodyA
  \break
  \rehearsal "B" ""
  \fit \yaHabibiMelodyBOne
  \break
  \fit \yaHabibiMelodyBTwo
  \textEndMark \markup \italic "optional: taksim with drone"
  \break
  \chirakForm
  \rehearsal "Accompaniment" "1st time or when someone else is featured"
  \lines 4 \fit \chirakAccompanimentLow
  \break
  \rehearsal "Melody" "2nd time"
  \lines 4 \fit \chirakMelody
  \break
  \rehearsal "End" "on cue"
  \fit \chirakEnding
  \bar "|."
}
