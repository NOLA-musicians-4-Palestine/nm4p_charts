\version "2.24.1"

% The tune.
tuneMelody = \relative g' {
  g4 a bf c |
  d2 c |
  bf4 a g a |
  g1 |
}

% Chord names over the melody; the third is optional.
tuneChords = \chordmode {
  g1:m
  s1
  \optionalChord c1:m
  s1
}

high = {
  \tuneForm
  \rehearsal "A" "melody"
  <<
    \lines 2 \fit \tuneMelody
    \chordsAbove "part" \tuneChords
  >>
  \bar "|."
}
