\version "2.24.1"

bass = \fitLow {
  \yaHabibiForm
  \rehearsal "A" "vary chord tones as felt"
  <<
    \lines 2 \yaHabibiBassA
    \chordsAbove "part" \yaHabibiBassChordsA
  >>
  \scoreOnly \yaHabibiBassA
  \break
  \rehearsal "B" ""
  \lines 2 \yaHabibiBassB
  \textEndMark \markup \italic "optional: taksim with drone"
  \break
  \chirakForm
  \rehearsal "" ""
  \scoreOnly \chirakBassRiff
  \lines 4 \chirakBassLoop
  \break
  \rehearsal "End" "on cue"
  \chirakBassEnding
  \bar "|."
}
