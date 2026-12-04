\version "2.24.1"

% All of the tune's music, at concert pitch; the role files only lay it out.

% Time, key signature and the form line, at the start of every role.
tuneForm = {
  \time 4/4
  \songKey g \nahawand
  \tempo "Tune"
}

melody = \relative g' {
  g4 a bf c |
  d2 c |
  bf4 a g a |
  g1 |
}

% Chord names over the melody; the third is optional.
melodyChords = \chordmode {
  g1:m
  s1
  \optionalChord c1:m
  s1
}

% Pads under the tune.
melodyAccompaniment = \relative d' {
  <d g>1 | <ef g> | <d g> | <d g> |
}

melodyBass = \relative g, {
  \repeat percent 4 { g2. d4 | }
}
