\version "2.24.1"

% First pass of the loop, written out for the score only: the riff throughout.
chirakBassRiff = \relative g, {
  \repeat percent 16 { g2. d4 | }
}

% The walk-down in bars 15 and 16 leads into the End, on the last pass only.
chirakBassLoop = \relative g, {
  \repeat percent 14 { g2. d4 | }
  \dashedBracket "ending only" {
    g4 f ef d |
    g8 g f f ef ef d d |
  }
}

chirakBassEnding = \relative g, {
  \repeat percent 3 { g2. d4 | }
  g4 r r2 |
}

% The bass improvises on the chord tones, so it also sees the G minor.
yaHabibiBassChordsA = \chordmode {
  g2.*6:m
  s2.*6
}

yaHabibiBassA = \relative g, {
  \repeat percent 10 { g2 d4 | }
  d f g |
  g,2. |
}

yaHabibiBassB = \relative g, {
  \repeat percent 11 { g2 d4 | }
  g2. |
}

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
