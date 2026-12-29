\version "2.24.1"

% Zeina, at concert pitch. High carries the melody, the bridge and the second
% answer, mid the interlude and the second melody; everyone opens the bridge in
% unison. The dashed brackets split a line between trumpets and saxes.

% Time, key and the form line, at the start of every role.
zeinaForm = {
  \time 4/4
  \songKey d \hijaz
  \tempo \markup \normal-text \italic "|: Intro :| · |: A ×4 · B · C :| · |: D · E :| · A ×4 · B · C"
}

introDrumsMark = \groove "percussions hit 2nd time only"

% Line breaks, the same in every role.
bridgeLineBreaks = { s1*4 \break }
secondMelodyLineBreaks = { s1*8 \break }
secondAnswerLineBreaks = { s1*3 \break s1*3 \break }

% The bridge ends twice: back to A with the pickup, or, on the cue, a stop on
% the first beat that leads into the second melody.
toAMark = { \set Score.repeatCommands = #'((volta "to A")) }
onCueMark = { \set Score.repeatCommands = #'((volta #f) (volta "on cue: stop, then D")) }
endBracketsMark = { \set Score.repeatCommands = #'((volta #f)) }

bridge = \relative d'' {
  d4 c b g8 c~ |
  c8 bf a4 fs d |
  a'4 g fs d8 g~ |
  g8 f ef4 d a |
}

bridgeEndings = {
  \toAMark
  \relative d' { d4 d'16( ef d c d4 c) | }
  \onCueMark
  \relative d' { d4-^ r r2 | }
  \endBracketsMark
}

ritToAMark = {
  \textEndMark \markup \italic "rit., to A"
}

introMelody = \relative bf' {
  \repeat volta 2 {
    \dashedBracket "Trumpets" {
      <bf d>4 <c ef> <a c> <c ef> |
      r8 <bf d> r <a c> r <g bf> r <fs a> |
      <bf d>4 <c ef> <a c> <c ef> |
      <bf d>4
    }
    \dashedBracket "Saxes" { f e2\trill | }
    \dashedBracket "Trumpets" {
      <bf' d>4 <c ef> <a c> <c ef> |
      r8 <bf d> r <a c> r <g bf> r <fs a> |
      <bf d>4 <c ef> <a c> <c ef> |
      <bf d>4
    }
    \dashedBracket "Saxes" { g d r | }
  }
}

introAccompaniment = \relative d {
  \repeat volta 2 {
    d4-. ef-. c-. ef-. |
    r8 d-. r c-. r bf-. r a-. |
    d4-. ef-. c-. ef-. |
    d4-. r r2 |
    d4-. ef-. c-. ef-. |
    r8 d-. r c-. r bf-. r a-. |
    d4-. ef-. c-. ef-. |
    d4-. r r2 |
  }
}

introBass = \relative d {
  \repeat volta 2 {
    \repeat percent 7 { d2 r | }
    d4 g d r |
  }
}

melody = \relative d' {
  \repeat volta 4 {
    \dashedBracket "Trumpets" {
      d4 c d ef |
      fs8 g g fs ef4 fs8 g |
      ef8 d c4 ef16 fs ef d ef4 |
      d4
    }
    \dashedBracket "Saxes" { d'16 ef d c d4( c) | }
  }
}

melodyAccompaniment = \relative d {
  \repeat volta 4 {
    d4-. d-. d8-. d-. d4-. |
    d4-. d8-. d-. d4-. d8-. d-. |
    d4-. d-. d8-. d-. d4-. |
    d4-. d8-. d-. d4( c) |
  }
}

melodyBass = \relative d, {
  \repeat volta 4 {
    \repeat percent 2 {
      d4 d' r d |
      d,4 r d' r |
    }
  }
}

interludeMelody = \relative ef {
  ef4 fs g2 |
  \acciaccatura fs8 g4. fs8 ef2 |
  r4 g g2 |
  \acciaccatura fs8 g4. fs8 ef fs ef4 |
  R1 |
  r4 fs8 g a4 a8 g |
  fs4 r r2 |
  r4 ef8 fs g a bf c |
  d4 r r2 |
  r4 fs,8 g a4 a8 g |
  fs4 r r2 |
  r4 ef8 fs g a bf c |
}

interludeAccompaniment = \relative bf {
  \omit PercentRepeatCounter
  \repeat percent 4 { r2 r4 <bf d g> | }
  \undo \omit PercentRepeatCounter
  r4 bf' a g |
  fs4 r r2 |
  r4 a g fs |
  ef4 r r2 |
  r4 bf' a g |
  fs4 r r2 |
  r4 a g fs |
  ef4 r r2 |
}

interludeBass = \relative d, {
  d4 g r g |
  d2 g |
  d4 g2 g4 |
  d2 g |
  d4 d'2 d4 |
  d,2 d' |
  d,4 d'2 d4 |
  c,2 c' |
  d,4 d'2 d4 |
  d,2 d' |
  d,4 d'2 d4 |
  c,2 c' |
}

bridgeMelody = {
  \bridge
  \relative ef' {
    ef8 d c4 fs8 ef d4 |
    g8 fs ef4 a8 g fs4 |
    g8 fs ef g fs ef ef d |
  }
}

bridgeAccompaniment = {
  \transpose c' c \bridge
  \relative ef {
    ef2 gf |
    g2 a |
    c,4 ef2 c4 |
  }
}

bridgeBass = \relative d, {
  d4 d'2 d4 |
  d,2 d' |
  d,4 d'2 d4 |
  c,2 c' |
  ef,2 fs |
  g2 a |
  c,4 c'2 c,4 |
  \toAMark
  d2 d' |
  \onCueMark
  d,4-^ r r2 |
  \endBracketsMark
}

secondMelody = {
  \repeat volta 2 {
    \relative d {
      d4 r fs ef |
      d4 r g fs |
      ef4 r a g |
      fs4 ef d c |
      d4 r fs ef |
    }
  }
  \alternative {
    { \relative d { d4 r g fs | ef4 r bf' g | a4 r r2 | } }
    { \relative d { d4 r fs g | a4 fs ef fs | d4 r r2 | } }
  }
}

secondMelodyAccompaniment = {
  \repeat volta 2 {
    \relative d' {
      \omit PercentRepeatCounter
      \repeat percent 5 { r4 d8-. d-. r4 d8-. d-. | }
      \undo \omit PercentRepeatCounter
    }
  }
  \alternative {
    {
      \relative d' {
        r4 d8-. d-. r4 d8-. d-. | r4 d8-. d-. r4 d8-. d-. | r2 d'8 d d4 |
      }
    }
    {
      \relative d' {
        r4 d8-. d-. r4 d8-. d-. | r4 d8-. d-. r4 d8-. d-. | r8
        \dashedBracket "Trumpets" { d8 ef fs g a bf c | }
      }
    }
  }
}

secondMelodyBass = {
  \repeat volta 2 {
    \relative d, { d1 | d1 | ef1 | ef1 | d1 | }
  }
  \alternative {
    { \relative d, { d1 | ef1 | d1 | } }
    { \relative d, { d1 | c1 | d1 | } }
  }
}

secondAnswer = {
  \repeat volta 2 {
    \relative d'' {
      \dashedBracket "Trumpets" { d2 c4 b | c4 }
      \dashedBracket "Saxes" { a8 bf a bf a bf | }
      \dashedBracket "Trumpets" { c2 bf4 a | bf4 }
      \dashedBracket "Saxes" { g8 a g a g a | }
      \dashedBracket "Trumpets" { bf2 a4 g | a4 }
      \dashedBracket "Saxes" { fs8 g fs g fs g | }
    }
  }
  \alternative {
    {
      \relative a' {
        \dashedBracket "Trumpets" { a4 bf c bf8 a | bf4 }
        \dashedBracket "Saxes" { g fs8 f fs4 | }
      }
    }
    {
      \relative a' {
        \dashedBracket "Trumpets" { a4 g fs ef | d4 }
        \dashedBracket "All" { ef8 fs ef d c4 | }
      }
    }
  }
}

secondAnswerAccompaniment = {
  \repeat volta 2 {
    \relative d {
      r4. d8-. r4 d8-. r |
      r4. c8-. r4 c8-. r |
      r4. c8-. r4 c8-. r |
      r4. bf8-. r4 bf8-. r |
      r4. bf8-. r4 bf8-. r |
      r4. a8-. r4 a8-. r |
    }
  }
  \alternative {
    { \relative a, { r4. a8-. r4 a8-. r | r4. g8-. r4 g8-. r | } }
    { \relative a { a4 g fs ef | d4 ef8 fs ef d c4 | } }
  }
}

secondAnswerBass = {
  \repeat volta 2 {
    \relative d { d2 d | c2 c | c2 c | bf2 bf | bf2 bf | a2 a | }
  }
  \alternative {
    { \relative a, { a2 a | g2 d | } }
    { \relative a, { a4 g fs ef | d4 r r2 | } }
  }
}
