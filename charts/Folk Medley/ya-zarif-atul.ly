\version "2.24.1"

% Ya Zarif A'tul and its interlude, at concert pitch.
% Melody at the high octave; each accompaniment voicing as played.

yaZarifForm = {
  \time 2,2,2 6/4
  % Bayati played without its half-flat: the E is an E♭.
  \songKey "Bayati" d \phrygian
  % Beam by the 2+2+2 beats to line up with the pulse; LilyPond's default 6/4 beam exceptions would override them.
  \set Timing.beamExceptions = #'()
  \tempo \markup \column {
    \line { \bold "Ya Zarif A'tul" "– drums: Dabke 1 |D--T--T-D--T--T-D---T---|" }
    \line { \normal-text \italic "1st bar rubato as intro · loop melody / accompaniment, features on call · interlude on call" }
  }
}

yaZarifMelody = \relative c' {
  \repeat volta 2 {
    c8 d d d ef4 f8 f ef ef d4 |
    c8 d d d ef4 f8 f ef ef d4 |
    g8 g g g g4 g8 g f f ef4 |
    c8 d d d ef4 f8 f ef ef d4 |
  }
}

interludeForm = {
  \time 2/4
  \rehearsal "Interlude" ""
}
