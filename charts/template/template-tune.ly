\version "2.24.1"

% Song material at concert pitch. Names say what a block holds: tuneForm for
% time, key and the form line, then one block per section and role.

% Time, key signature and the form line, at the start of every role.
tuneForm = {
  \time 4/4
  \songKey g \nahawand
  \tempo "Tune"
}

% The tune, played by high.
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

% Pads under the tune, played by mid.
tuneMid = \relative d' {
  <d g>1 | <ef g> | <d g> | <d g> |
}

tuneBass = \relative g, {
  \repeat percent 4 { g2. d4 | }
}
