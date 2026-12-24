\version "2.24.1"

mid = {
  \bahlamForm
  \rehearsal "Intro" "once only; drums hit on 1 and 4"
  \fit \introMelody
  \break
  \maksoumMark
  \rehearsal "Prelude" "Accompaniment"
  \fit \preludeResponses
  \break
  \fit \preludeBridgeResponses
  \break
  \rehearsal "" "call, the highs answer; optional: everyone on the last response"
  \fit \preludeCallLead
  \break
  \rehearsal "Prelude'" "Melody, 8va when appropriate"
  \lines 2 \fit \preludeMelody
  \break
  \fit \preludeBridgeMelody
  \break
  \rehearsal "" "answer the highs' call; optional: everyone on the last response"
  \fit \preludeCallAnswer
  \break
  \rehearsal "Verse" "Accompaniment · check dynamics: vocals"
  \fit \verseAccompaniment
  \break
  \fit \verseBridgeAccompaniment
  \break
  \fit \verseLine
  \toCodaMark
  \break
  \fit { \toChiftitelliMark \chiftitelliStop \endBracketsMark }
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \coda
  \bar "|."
}
