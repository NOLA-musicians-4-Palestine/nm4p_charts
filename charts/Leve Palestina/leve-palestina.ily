\version "2.24.1"

% Leve Palestina, at concert pitch. Everyone plays the feature: the featured
% group calls, everyone answers.

chorusStart = {
  \time 4/4
  \once \override Score.MetronomeMark.outside-staff-padding = #2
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
    g8 a bes a bes a g4 |
  }
  \repeat volta 2 {
    bes8 a g f g a f es |
    f8 g es d f es d4 |
  }
}

chorusAccompaniment = \relative g'' {
  \repeat volta 2 {
    g4. g16 g g2 |
    g4. g16 g g2 |
  }
  \repeat volta 2 {
    <g bes>2 <f a> |
    <es g>2 f8 es d4 |
  }
}

callAndRepeat = <<
  \relative g' {
    \omit PercentRepeatCounter
    \repeat percent 2 { g8 bes bes a bes a g4 | }
    \undo \omit PercentRepeatCounter
  }
  {
    \dashedBracket "featured group" { s1 }
    \dashedBracket "everyone" { s1 }
  }
>>

feature = \relative g' {
  \repeat volta 2 {
    \callAndRepeat
    \callAndRepeat
  }
  \dashedBracket "featured group" {
    g8 bes~ bes a g4 f |
    es8 g g g f es d4 |
  }
  \dashedBracket "everyone" {
    g8 bes~ bes a g4 f |
    es8 g g g f es d4 |
  }
}

chorusBass = \relative g, {
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
  \repeat volta 2 { \repeat percent 2 { g4 r8 f g4 r8 f | } }
}

featureBass = \relative g, {
  \repeat volta 2 { \repeat percent 4 { g4 r8 f g4 r8 f | } }
  \repeat percent 3 { g4 r8 f g4 r8 f | }
  g4 r8 r f' es d4 |
}
