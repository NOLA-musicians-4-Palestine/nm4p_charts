\version "2.24.1"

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
