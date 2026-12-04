\version "2.24.1"

% Chirak (Armenian folk), at concert pitch, followed by the medley ending.
% Melody and ending at the high octave; each accompaniment voicing as played.

% Time and the Chirak form line, at its start in every role; it keeps Ya
% Habibi's key.
chirakForm = {
  \time 2/4
  \songKey g \nahawand
  \tempo \markup \column {
    \line { \songTitle "Chirak" }
    \line { \normal-text \italic "|: Melody :| · Ending" }
  }
  \malfuf
}

chirakMelody = \relative d'' {
  d8.-. d-. d8~ |
  d8 d c bf |
  c8.-. c-. c8~ |
  c8 c bf a |
  d16 f e f d4 |
  r8 d c bf |
  c8.-. c-. c8~ |
  c8 c bf a |
  \repeat unfold 2 {
    bf16 bf r bf c8 a |
    bf16 bf r bf c8 a |
    bf16 bf r bf c8 c16 d |
    bf16 c bf c a8 g |
  }
}

chirakEnding = \relative g'' {
  \repeat unfold 3 { g16 fs g fs g fs g fs | }
  g8 r r4 |
}

chirakAccompanimentOne = \relative d' {
  \repeat unfold 7 { r8 d16 d r8 d8 | }
  r4 e16 fs e fs |
  g2~ |
  g2~ |
  g2 |
  r4 <e g>16 <fs a> <e g> <fs a> |
  <g bf>2~ |
  <g bf>2~ |
  <g bf>2~ |
  <g bf>2 |
}

chirakAccompanimentTwo = \relative g' {
  \repeat unfold 7 { r8 g16 g r8 g8 | }
  r4 e16 fs e fs |
  g2 |
  r8 g16 g r8 g8 |
  r8 g16 g r8 g8 |
  r4 e16 fs e fs |
  g2 |
  r8 g16 g r8 g8 |
  \repeat unfold 2 { r8 g16 g r8 g8 | }
}

% The riff, then the walk-down from bar 9.
chirakBassFirstPass = \relative g, {
  \repeat percent 16 { g4. d8 | }
}

% The walk-down from bar 9 leads into the End, on the last pass only.
chirakBass = \relative g, {
  \repeat percent 8 { g4. d8 | }
  \dashedBracket "ending only" \relative g, {
    g2 | f | ef | d |
    g4 g | f f | ef ef | d d |
  }
}

chirakEndingBass = \relative g, {
  \repeat percent 3 { g4. d8 | }
  g8 r r4 |
}
