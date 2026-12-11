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

chirakEnding = \relative g'' {
  \repeat unfold 3 { g8 fs g fs g fs g fs | }
  g4 r r2 |
}
