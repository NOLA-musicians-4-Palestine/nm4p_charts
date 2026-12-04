\version "2.24.1"

bass = \fitLow {
  \yaHabibiForm
  \rehearsal "Melody" ""
  \lines 2 << \yaHabibiBass \chordsAbove "part" \yaHabibiChords >>
  \break
  \rehearsal "Bridge" ""
  \lines 2 \yaHabibiBridgeBass
  \textEndMark \markup \italic "optional: taksim with drone"
  \break
  \chirakForm
  \rehearsal "" ""
  \lines 2 \chirakBass
  \break
  \rehearsal "Ending" "on cue"
  \chirakEndingBass
  \bar "|."
}
