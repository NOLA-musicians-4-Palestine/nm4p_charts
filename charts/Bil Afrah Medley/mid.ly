\version "2.24.1"

mid = \form {
  \yaHabibiForm
  \rehearsal "Accompaniment" "against melody when not featured"
  \lines 2 \fit <<
    \withPickup \yaHabibiAccompaniment \yaHabibiBridgePickup
    \chordsAbove "part" \yaHabibiChords
  >>
  \break
  \rehearsal "Melody" ""
  \lines 2 \fit \yaHabibiMelody
  \break
  \rehearsal "Bridge" ""
  \lines 2 \fit \yaHabibiBridge
  \textEndMark \markup \italic "optional: taksim with drone"
  \break
  \chirakForm
  \rehearsal "Accompaniment" "against melody when not featured"
  \lines 2 \fit \chirakAccompanimentTwo
  \break
  \rehearsal "Melody" ""
  \lines 2 \fit \chirakMelody
  \break
  \rehearsal "Ending" "on cue"
  \fit \chirakEnding
  \bar "|."
}
