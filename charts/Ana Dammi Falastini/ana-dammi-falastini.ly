\version "2.24.1"

% Ana Dammi Falastini, at concert pitch. High carries the theme in A, mid in
% B; the D.S. goes back to B, so the return to the theme runs without stops.

% Time, key and the form line, at the start of every role.
anaDammiForm = {
  \time 4/4
  \songKey "Bayati" bf \phrygian
  \tempo \markup \normal-text \italic "Intro on cue · A · B · C · D · D.S. to B, or on cue: dabke and chants, from the top · last time: Ending"
}

dsMark = \textEndMark \markup \italic "D.S. to B · on cue: dabke and chants, from the top"

% The run into A, high and mid together.
introRun = \relative bf {
  r4 bf8 bf cf cf df df |
  ef8 ef f f gf gf af af |
}

% The theme, high in A and mid in B.
themeMelody = \relative bf {
  r4 bf8 ef df4 df8 cf |
  bf4 cf df r |
  r4 bf8 ef df4 df8 cf |
  bf4 cf bf r |
  r4 bf8 ef df4 df8 cf |
  bf4 cf df8 ef16 f ef4 |
  r4 f8 f f4 f8 ef |
  df4 f ef r8 ef |
  df4 f ef r8 ef |
  df4 f ef2 |
  r4 df8 df df4 df8 df |
  df4 ef df8 cf bf af |
}

% Mid and bass open D on the grace that opens the high part's D, so the score
% breaks the line there once.
dGraceSkip = \grace s8

% The ending line, high and mid together.
endingLine = \relative df' {
  r4 df8 df df4 df8 cf |
  bf4 af bf r |
}
