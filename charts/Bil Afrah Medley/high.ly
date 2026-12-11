\version "2.24.1"

chirakAccompanimentHigh = \relative d' {
  \repeat unfold 7 { r4 d8 d r4 d4 | }
  r2 e8 fs e fs |
  g1 |
  \repeat unfold 2 { r4 g8 g r4 g4 | }
  r2 <e g>8 <fs a> <e g> <fs a> |
  <g bf>1 |
  \repeat unfold 3 { r4 g8 g r4 g4 | }
}

high = {
  \yaHabibiForm
  \rehearsal "A Melody" "1st time"
  \lines 2 \fit \yaHabibiMelodyA
  \break
  \rehearsal "A Accompaniment" "2nd time or when someone else is featured"
  \lines 2 \fitLow \yaHabibiAccompanimentA
  \break
  \rehearsal "B" ""
  \fit \yaHabibiMelodyBOne
  \break
  \fit \yaHabibiMelodyBTwo
  \textEndMark \markup \italic "optional: taksim with drone"
  \break
  \chirakForm
  \rehearsal "Melody" "1st time"
  \lines 4 \fit \chirakMelody
  \break
  \rehearsal "Accompaniment" "2nd time or when someone else is featured"
  \lines 4 \fit \chirakAccompanimentHigh
  \break
  \rehearsal "End" "on cue"
  \fitHigh \chirakEnding
  \bar "|."
}
