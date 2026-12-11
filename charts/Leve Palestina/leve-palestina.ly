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
