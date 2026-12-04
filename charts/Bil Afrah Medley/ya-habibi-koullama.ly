\version "2.24.1"

% Ya Habibi Koullama (Rahbani Brothers), at concert pitch.

% Time, key, the Ya Habibi heading and its form line, at its start in every role.
yaHabibiForm = {
  \time 3/4
  \songKey g \nahawand
  % Beam eighths by beat to line up with the Darij pulse, not LilyPond's default of one beam across a 3/4 bar.
  \set Timing.beamExceptions = #'()
  \tempo \markup \column {
    \line { \songTitle "Ya Habibi Koullama" }
    \line { \normal-text \italic "|: Melody · Bridge :|" }
  }
  \darij
}

% The saxes answer the first two phrases of the melody.
yaHabibiMelody = \relative g' {
  g8 d' d4 d |
  c8 d c4 bf |
  c8 d d \dashedBracket "sax" { bf16 a g4 } |
  g8 d' d4 f8 ef |
  d8 c d c bf4 |
  c8 d d \dashedBracket "sax" { bf16 c d4 } |
  c8 d ef d f ef |
  d8 c d c ef d |
  c8 bf c bf d c |
  bf8 a bf a c bf |
  d8 c bf a g4 |
  a16 c bf a g4 r |
}

yaHabibiAccompaniment = \relative g' {
  \repeat unfold 2 { r4 <g bf d> r | }
  r4 <g bf d>8 r r4 |
  \repeat unfold 2 { r4 <g bf d> r | }
  r4 <g bf d>8 r r4 |
  \repeat unfold 2 { r4 <g c ef> r | }
  \repeat unfold 2 { r4 <g bf d> r | }
  r4 <fs a c> r |
  r4 <g bf d> r |
}

% Leads the melody, or its accompaniment, into the bridge.
yaHabibiBridgePickup = \relative ef' { ef16 d fs ef }

yaHabibiBridge = {
  \pickup \yaHabibiBridgePickup
  \relative g' {
    g8 fs g fs ef d |
    g8 fs g fs ef d |
    fs8 g a8. g16 a g fs ef |
    fs8 g a g g fs |
    fs8 ef ef d d c |
    c8 bf16 c bf a bf8~ bf4 |
    bf'8 ef ef d d c |
    c8 bf bf a a g |
    g8 g'~ g2 |
    f8 ef ef d d c |
    c8 bf bf a g4 |
    a16 c bf a g2 |
  }
}

yaHabibiChords = \chordmode {
  g2.*6:m
  \dashedBracket #"chord change on call" {
    c2.*2:m
    g2.*2:m
    d2:7 g4:m
  }
  g2.:m
}

yaHabibiBass = \relative g, {
  \repeat percent 10 { g2 d4 | }
  d f g |
  g,2. |
}

yaHabibiBridgeBass = \relative g, {
  \repeat percent 11 { g2 d4 | }
  g2. |
}
