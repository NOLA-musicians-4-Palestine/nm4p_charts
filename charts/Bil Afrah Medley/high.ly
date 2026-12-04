\version "2.24.1"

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
