\version "2.24.1"

high = \form {
  \yaHabibiForm
  \rehearsal "Melody" ""
  \lines 2 \fit \withPickup \yaHabibiMelody \yaHabibiBridgePickup
  \break
  \rehearsal "Accompaniment" "against melody when not featured"
  \lines 2 \fit << \yaHabibiAccompaniment \chordsAbove "part" \yaHabibiChords >>
  \break
  \rehearsal "Bridge" ""
  \lines 2 \fit \yaHabibiBridge
  \textEndMark \markup \italic "optional: taksim with drone"
  \break
  \chirakForm
  \rehearsal "Melody" ""
  \lines 2 \fit \chirakMelody
  \break
  \rehearsal "Accompaniment" "against melody when not featured"
  \lines 2 \fit \chirakAccompanimentOne
  \break
  \rehearsal "Ending" "on cue"
  \fitHigh \chirakEnding
  \bar "|."
}
