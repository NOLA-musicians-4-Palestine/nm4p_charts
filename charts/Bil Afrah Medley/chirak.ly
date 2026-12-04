\version "2.24.1"

% Chirak (Armenian folk), at concert pitch, followed by the medley ending.
% Melody and ending at the high octave; each accompaniment voicing as played.

% Time and the Chirak form line, at its start in every role; it keeps Ya
% Habibi's key.
chirakForm = {
  \time 4/4
  \songKey g \nahawand
  \tempo \markup { \bold "Chirak" "– drums: Maksum |D--T--T-|" }
}

chirakMelody = \relative d'' {
  d4.-. d-. d4~ |
  d4 d c bf |
  c4.-. c-. c4~ |
  c4 c bf a |
  d8 f e f d2 |
  r4 d c bf |
  c4.-. c-. c4~ |
  c4 c bf a |
  \repeat unfold 2 {
    bf8 bf r bf c4 a |
    bf8 bf r bf c4 a |
    bf8 bf r bf c4 c8 d |
    bf8 c bf c a4 g |
  }
}

chirakAccompanimentHigh = \relative d' {
  \repeat unfold 7 { r4 d8 d r4 d4 | }
  r2 e8 fs e fs |
  g1 |
  \repeat unfold 2 { r4 g8 g r4 g4 | }
  r2 <e g>8 <fs a> <e g> <fs a> |
  <g bf>1 |
  \repeat unfold 3 { r4 g8 g r4 g4 | }
}

chirakAccompanimentLow = \relative g {
  \repeat unfold 7 { r4 g8 g r4 g4 | }
  r2 e'8 fs e fs |
  g1 |
  r4 g,8 g r4 g4 |
  r4 g8 g r4 g4 |
  r2 e'8 fs e fs |
  g1 |
  r4 g,8 g r4 g4 |
  \repeat unfold 2 { r4 g8 g r4 g4 | }
}

chirakEnding = \relative g'' {
  \repeat unfold 3 { g8 fs g fs g fs g fs | }
  g4 r r2 |
}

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
