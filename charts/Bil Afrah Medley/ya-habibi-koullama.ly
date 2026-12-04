\version "2.24.1"

% Ya Habibi Koullama (Rahbani Brothers), at concert pitch.
% Melody at the high octave, accompaniment at the mid octave.

% Time, key and the Ya Habibi form line, at its start in every role.
yaHabibiForm = {
  \time 3/4
  \songKey g \nahawand
  % Beam eighths by beat to line up with the Darij pulse, not LilyPond's default of one beam across a 3/4 bar.
  \set Timing.beamExceptions = #'()
  \tempo \markup { \bold "Ya Habibi Koullama" "– drums start: Darij |DTTDT-|, loop AB" }
}

% The response fills of bars 3 and 6 belong to the accompaniment.
yaHabibiMelodyA = \relative g' {
  g8 d' d4 d |
  c8 d c4 bf |
  c8 d d r r4 |
  g,8 d' d4 f8 ef |
  d8 c d c bf4 |
  c8 d d r r4 |
  c8 d ef d f ef |
  d8 c d c ef d |
  c8 bf c bf d c |
  bf8 a bf a c bf |
  d8 c bf a g4 |
  a16 c bf a g4 ef16 d fs ef |
}

% The bass improvises on the chord tones, so it also sees the G minor.
yaHabibiBassChordsA = \chordmode {
  g2.*6:m
  s2.*6
}

yaHabibiAccompanimentA = \relative g {
  \repeat unfold 2 { r4 <g bf d> r | }
  r4 <g bf d>8 bf16 a g4 |
  \repeat unfold 2 { r4 <g bf d> r | }
  r4 <g bf d>8 bf16 c d4 |
  \repeat unfold 5 { r4 <g, bf d> r | }
  r4 <g bf d> ef16 d fs ef |
}

yaHabibiMelodyBOne = \relative g' {
  g8 fs g fs ef d |
  g8 fs g fs ef d |
  fs8 g a8. g16 a g fs ef |
  fs8 g a g g fs |
  fs8 ef ef d d c |
  c8 bf16 c bf a bf8~ bf4 |
}

yaHabibiMelodyBTwo = \relative bf' {
  bf8 ef ef d d c |
  c8 bf bf a a g |
  g8 g'~ g2 |
  f8 ef ef d d c |
  c8 bf bf a g4 |
  a16 c bf a g2 |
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
