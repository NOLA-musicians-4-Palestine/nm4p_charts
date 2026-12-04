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

introHigh = \relative c'' {
  r2 r4 c |
  r2 r4 c |
  r2 r4 c |
  r2 r4 c |
}

introMid = \relative g' {
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
}

introBass = \relative g, {
  \repeat percent 4 { g8 bf a r bf r r4 | }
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

bassA = \relative cs, {
  \repeat volta 2 {
    cs4 r8 e e4 r |
    f4 r8 e d4 r |
    bf4 r8 d d4 r |
    e4 r8 d cs4 r |
  }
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

bassB = \relative e, {
  \repeat percent 2 {
    e8 f g r g f e r |
    d8 e f r f e d r |
  }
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

bassLineC = \relative cs, {
  cs4 r g' r |
  cs,4 r a r |
}

bassC = \repeat volta 2 {
  \repeat percent 2 \bassLineC
}

% The first half of each phrase is the singer alone; the band joins on the second.
vocalsMelodyA = \relative a {
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
}

vocalsResponsesA = \relative a' {
  R1 |
  r2 r4 a8 e' |
  a,8 r r4 r2 |
  r2 r4 a8 e' |
  a,8 r r4 r2 |
  r2 r4 a8 e' |
  a,8 r r4 r2 |
  r2 r4 e' |
}

vocalsBassA = \relative a,, {
  \repeat percent 4 {
    a4 r bf r |
    cs4 r a r |
  }
}

vocalsMelodyB = \relative d' {
  d4 e8 f e4 d |
  f4~ f8 d cs2 |
  cs4 d8 e d4 cs |
  e4~ e8 cs bf2 |
  d4 e8 f e4 d |
  f4~ f8 d cs2 |
  cs4 d8 e d4 cs |
  e4~ e8 cs bf2 |
}

vocalsResponsesB = \relative cs'' {
  R1 |
  r2 r4 cs8 f |
  cs8 r r4 r2 |
  r2 r4 bf8 d |
  d8 r r4 r2 |
  R1 |
  R1 |
  R1 |
}

vocalsBassB = \relative d, {
  \repeat volta 2 {
    d4 r e d |
    f4 r cs r |
    cs4 r d cs |
    e4 r bf r |
  }
}

% Everyone on the line.
vocalsC = \relative bf {
  bf4 cs d e |
  f4 g f8 e d4 |
  a'4 g8 f e d cs bf |
  a4 bf8 cs d4 bf8 a |
}

vocalsBassC = \relative bf,, {
  bf4 cs d e |
  f4 g f d |
  a'4 g e cs |
  a4 bf d bf |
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

endingBass = \relative a,, {
  a4 r r2 |
}
