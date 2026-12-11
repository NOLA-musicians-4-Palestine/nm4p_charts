\version "2.24.1"

% Bahlam Beek, at concert pitch. Each melody section is written once with its
% responses (lawazim): highs read the melody first and the responses on the
% second pass (A' B' C'), mids the other way round.

% Time, key and the form line, at the start of every role.
bahlamForm = {
  \time 4/4
  \songKey d \nahawand
  \tempo \markup \normal-text \italic "intro once · A, A', B with vocals · Chiftitelli |D--T--T-D---T---| with taqsim · A, A', B with vocals"
}

% The drum groove, printed where the melody starts.
maksoumMark = {
  \tempo \markup { "drums: Maksoum |DT-TD-T-|" }
}

melodyA = \relative cs' {
  cs8 d e4 e e |
  f8 e f e d2 |
  bf8 cs d4 d d |
  e8 d e d cs2 |
  cs8 d e4 e e |
  f8 e f e d2 |
  bf8 cs d4 d d |
  e8 d e d cs2 |
}

responsesA = \relative d'' {
  R1 |
  r2 r8 d16 c d4 |
  R1 |
  r2 r8 cs16 bf cs4 |
  R1 |
  r2 r8 d16 c d4 |
  R1 |
  r2 r8 cs16 bf cs4 |
}

melodyB = \relative e' {
  e8 f g a g f e d |
  d8 e f g f e d cs |
  e8 f g a g f e d |
  d8 e f g f e d cs |
}

responsesB = \relative a' {
  r4 r8 a g r f16 e d e |
  d8 r r g f r e16 d cs d |
  cs8 r r a' g r f16 e d e |
  d8 r r g f r e16 d cs d |
}

% Call and response: one part calls the line, the other answers it after
% two bars; everyone may join the last response.
lineC = \relative cs' {
  cs8 d e f g f a e |
  cs8 d cs bf a2 |
}

melodyC = \repeat volta 2 {
  R1 |
  R1 |
  \lineC
}

responsesC = \repeat volta 2 {
  \lineC
  R1 |
  R1 |
}

% Everyone on the line.
vocalsC = \relative bf {
  bf4 cs d e |
  f4 g f8 e d4 |
  a'4 g8 f e d cs bf |
  a4 bf8 cs d4 bf8 a |
}

% Before Chiftitelli the band stops on the A that starts the ending. Bracketed
% like 1st and 2nd endings, without repeat signs since the form goes back to A.
toChiftitelliMark = { \set Score.repeatCommands = #'((volta "1st time, to Chiftitelli")) }
lastTimeMark = { \set Score.repeatCommands = #'((volta #f) (volta "last time")) }
endBracketsMark = { \set Score.repeatCommands = #'((volta #f)) }

finalA = \relative a {
  a4 r r2 |
}

endingHigh = \relative a {
  a8 a'16 g a8 a16 g a8 a16 g a8 a |
}
