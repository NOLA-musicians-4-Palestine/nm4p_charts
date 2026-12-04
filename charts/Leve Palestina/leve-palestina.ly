\version "2.24.1"

% Leve Palestina, at concert pitch. Everyone plays the verse: the featured
% group calls, everyone answers.

% Time, key, iqa' and the form line, at the start of every role.
leveForm = {
  \time 4/4
  \songKey g \nahawand
  \malfuf
  \tempo \markup \column {
    \line { \normal-text \italic "Intro · Chorus · |: Verse :| · Chorus · Chants · Chorus · |: Verse :| · Chorus · Ending" }
    \line { \normal-text \italic "intro and ending: claps and vocals · last chorus optional · look for cues" }
  }
}

chorusMelody = \relative f' {
  \repeat volta 2 {
    f8 g g4 f8 g g4 |
    g8 a bf a bf a g4 |
  }
  \repeat volta 2 {
    bf8 a g f g a f ef |
    f8 g ef d f ef d4 |
  }
}

chorusAccompaniment = \relative g'' {
  \repeat volta 2 {
    g4. g16 g g2 |
    g4. g16 g g2 |
  }
  \repeat volta 2 {
    <g bf>2 <f a> |
    <ef g>2 f8 ef d4 |
  }
}

chorusBass = \relative g, {
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
}

% The featured group calls a bar, everyone answers it back.
callAndAnswer =
#(define-music-function (call) (ly:music?)
   #{
     <<
       { #call #call }
       {
         \dashedBracket "featured group" { s1 }
         \dashedBracket "everyone" { s1 }
       }
     >>
   #})

verseCall = \fixed c' { g8 bf bf a bf a g4 | }

verseCallEnd = \fixed c' { g8 bf bf a d' c' bf4 | }

verseMelody = \relative g' {
  \repeat volta 2 {
    \callAndAnswer \verseCall
    \callAndAnswer \verseCallEnd
  }
  \dashedBracket "featured group" {
    g8 bf~ bf a g4 f |
    ef8 g g g f ef d4 |
  }
  \dashedBracket "everyone" {
    g8 bf~ bf a g4 f |
    ef8 g g g f ef d4 |
  }
}

verseBass = \relative g, {
  \repeat volta 2 { \repeat percent 4 { g4 r8 f g4 r8 f | } }
  g2 f | ef2 d |
  g2 f | ef2 d |
}
