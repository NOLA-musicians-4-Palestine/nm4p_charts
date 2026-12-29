\version "2.24.1"

% Bahlam Beek, at concert pitch. The prelude's melody, bridge and call are each
% written once with their responses (lawazim): highs play the melody on the
% first prelude and the responses on the second, mids the other way round. The
% verse is sung.

% Time, key and a role's form line, at its start.
bahlamForm =
#(define-music-function (form) (markup?)
   #{
     \time 4/4
     \songKey a \hijaz
     \tempo \markup \normal-text \italic #form
   #})

introHitsMark = \groove "drums: hit on 1 and 4"

% The first time, the verse ends on a stop before Chiftitelli; the last time,
% it goes to the Coda. Bracketed like a 1st ending, without repeat signs since
% the form goes back to the Prelude.
toCodaMark = \textEndMark \markup { \italic "last time: to Coda" \musicglyph "scripts.coda" }
toChiftitelliMark = {
  \set Score.repeatCommands = #'((volta "1st time, to Chiftitelli"))
  \chiftitelliTwo
}
endBracketsMark = { \set Score.repeatCommands = #'((volta #f)) }

introAccompaniment = \relative c'' {
  r2 r4 c |
  r2 r4 c |
  r2 r4 c |
  r2 r4 c |
}

introMelody = \relative g' {
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
}

% The first four notes of the mids' intro.
introBass = \relative g, {
  \repeat percent 4 { g8 bf a g r2 | }
}

preludeMelody = \relative cs' {
  cs8 d e4 e e |
  f8 e f e d2 |
  bf8 cs d4 d d |
  e8 d e d cs2 |
  cs8 d e4 e e |
  f8 e f e d2 |
  bf8 cs d4 d d |
  e8 d e d cs2 |
}

preludeResponses = \relative d'' {
  R1 |
  r2 r8 d16 c d4 |
  R1 |
  r2 r8 cs16 bf cs4 |
  R1 |
  r2 r8 d16 c d4 |
  R1 |
  r2 r8 cs16 bf cs4 |
}

preludeBass = \relative cs, {
  \repeat volta 2 {
    cs4 r8 e e4 r |
    f4 r8 e d4 r |
    bf4 r8 d d4 r |
    e4 r8 d cs4 r |
  }
}

preludeBridgeMelody = \relative e' {
  e8 f g a g f e d |
  d8 e f g f e d cs |
  e8 f g a g f e d |
  d8 e f g f e d cs |
}

preludeBridgeResponses = \relative a' {
  r4 r8 a g r f16 e d e |
  d8 r r g f r e16 d cs d |
  cs8 r r a' g r f16 e d e |
  d8 r r g f r e16 d cs d |
}

preludeBridgeBass = \relative e, {
  \repeat percent 2 {
    e8 f g r g f e r |
    d8 e f r f e d r |
  }
}

% Call and response: one part calls the line, the other answers it after
% two bars; everyone may join the last response.
preludeCall = \relative cs' {
  cs8 d e f g f a e |
  cs8 d cs bf a2 |
}

preludeCallAnswer = \repeat volta 2 {
  R1 |
  R1 |
  \preludeCall
}

preludeCallLead = \repeat volta 2 {
  \preludeCall
  R1 |
  R1 |
}

preludeCallBassPhrase = \relative cs, {
  cs4 r g' r |
  cs,4 r a r |
}

preludeCallBass = \repeat volta 2 {
  \repeat percent 2 \preludeCallBassPhrase
}

% The first half of each phrase is the singer alone; the band joins on the second.
verseMelody = \relative a {
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
}

verseAccompaniment = \relative a' {
  R1 |
  r2 r4 a8 e' |
  a,8 r r4 r2 |
  r2 r4 a8 e' |
  a,8 r r4 r2 |
  r2 r4 a8 e' |
  a,8 r r4 r2 |
  r2 r4 e' |
}

verseBass = \relative a,, {
  \repeat percent 4 {
    a4 r bf r |
    cs4 r a r |
  }
}

verseBridgeMelody = \relative d' {
  d4 e8 f e4 d |
  f4~ f8 d cs2 |
  cs4 d8 e d4 cs |
  e4~ e8 cs bf2 |
  d4 e8 f e4 d |
  f4~ f8 d cs2 |
  cs4 d8 e d4 cs |
  e4~ e8 cs bf2 |
}

verseBridgeAccompaniment = \relative cs'' {
  R1 |
  r2 r4 cs8 f |
  cs8 r r4 r2 |
  r2 r4 bf8 d |
  d8 r r4 r2 |
  R1 |
  R1 |
  R1 |
}

verseBridgeBass = \relative d, {
  \repeat volta 2 {
    d4 r e d |
    f4 r cs r |
    cs4 r d cs |
    e4 r bf r |
  }
}

% Everyone on the line.
verseLine = \relative bf {
  bf4 cs d e |
  f4 g f8 e d4 |
  a'4 g8 f e d cs bf |
  a4 bf8 cs d4 bf8 a |
}

verseLineBass = \relative bf,, {
  bf4 cs d e |
  f4 g f d |
  a'4 g e cs |
  a4 bf d bf |
}

chiftitelliStop = \relative a {
  a4 r r2 |
}

chiftitelliStopBass = \relative a,, {
  a4 r r2 |
}

coda = \relative a {
  a8 a'16 g a8 a16 g a8 a16 g a8 a |
}

codaBass = \relative a,, {
  a4 r r2 |
}
