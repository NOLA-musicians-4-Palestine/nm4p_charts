\version "2.24.1"

introMid = \relative g' {
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
  g8 bf a g bf g r4 |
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

mid = {
  \bahlamForm
  \rehearsal "Intro" "once only; drums hit on 1 and 4"
  \fit \introMid
  \break
  \maksoumMark
  \rehearsal "A" "Accompaniment"
  \fit \responsesA
  \break
  \fit \responsesB
  \break
  \rehearsal "" "call, the highs answer; optional: everyone on the last response"
  \fit \responsesC
  \break
  \rehearsal "A'" "Melody, 8va when appropriate"
  \lines 2 \fit \melodyA
  \break
  \fit \melodyB
  \break
  \rehearsal "" "answer the highs' call; optional: everyone on the last response"
  \fit \melodyC
  \break
  \rehearsal "B Accompaniment" "check dynamics: vocals"
  \fit \vocalsResponsesA
  \break
  \fit \vocalsResponsesB
  \break
  \fit \vocalsC
  \break
  \fit {
    \toChiftitelliMark
    \finalA
    \lastTimeMark
    \endingHigh
    \endBracketsMark
  }
  \bar "|."
}
