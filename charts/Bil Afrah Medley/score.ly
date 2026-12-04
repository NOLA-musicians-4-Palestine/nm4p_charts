\version "2.24.1"

highStaff = \form {
  \yaHabibiForm
  \rehearsal "Melody" ""
  \fit \yaHabibiMelody
  \rehearsal "Accompaniment" ""
  \fit \yaHabibiAccompaniment
  \rehearsal "Bridge" ""
  \fit \yaHabibiBridge
  \textEndMark \markup \italic "optional: taksim with drone"
  \chirakForm
  \rehearsal "Melody" ""
  \fit \chirakMelody
  \rehearsal "Accompaniment" ""
  \fit \chirakAccompanimentOne
  \rehearsal "Ending" "on cue"
  \fitHigh \chirakEnding
  \bar "|."
}

midStaff = \form {
  \yaHabibiForm
  \rehearsal "Accompaniment" ""
  \fit \yaHabibiAccompaniment
  \rehearsal "Melody" ""
  \fit \yaHabibiMelody
  \rehearsal "Bridge" ""
  \fit \yaHabibiBridge
  \chirakForm
  \rehearsal "Accompaniment" ""
  \fit \chirakAccompanimentTwo
  \rehearsal "Melody" ""
  \fit \chirakMelody
  \rehearsal "Ending" ""
  \fit \chirakEnding
  \bar "|."
}

bassStaff = \fitLow {
  \yaHabibiForm
  \rehearsal "Melody" ""
  << \yaHabibiBass \chordsAbove "part" \yaHabibiChords >>
  \rehearsal "" ""
  \yaHabibiBass
  \rehearsal "Bridge" ""
  \yaHabibiBridgeBass
  \chirakForm
  \rehearsal "" ""
  \chirakBassFirstPass
  \chirakBass
  \rehearsal "Ending" ""
  \chirakEndingBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
