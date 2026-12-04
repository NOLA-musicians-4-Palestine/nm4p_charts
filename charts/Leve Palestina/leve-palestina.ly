\version "2.24.1"

% Leve Palestina, at concert pitch. Everyone plays the feature: the featured
% group calls, everyone answers.

% Time, key, drum groove and the form line, at the start of every role.
leveForm = {
  \time 4/4
  \songKey g \nahawand
  \tempo \markup \column {
    \line { "drums: Malfuf |D--T--T-|" }
    \vspace #0.3
    \line { \normal-text \italic "intro: claps and vocals, then hit · chorus · |: feature :| · chorus on cue" }
    \line { \normal-text \italic "chants over drums, then all again · end: claps and vocals, optional last chorus" }
    \line { \normal-text \italic "look for cues" }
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

callAndRepeat = <<
  \relative g' {
    \omit PercentRepeatCounter
    \repeat percent 2 { g8 bf bf a bf a g4 | }
    \undo \omit PercentRepeatCounter
  }
  {
    \dashedBracket "featured group" { s1 }
    \dashedBracket "everyone" { s1 }
  }
>>

featureMelody = \relative g' {
  \repeat volta 2 {
    \callAndRepeat
    \callAndRepeat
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

chorusBass = \relative g, {
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
}

featureBass = \relative g, {
  \repeat volta 2 { \repeat percent 4 { g4 r8 f g4 r8 f | } }
  \repeat percent 3 { g4 r8 f g4 r8 f | }
  g4 r8 r f' ef d4 |
}
