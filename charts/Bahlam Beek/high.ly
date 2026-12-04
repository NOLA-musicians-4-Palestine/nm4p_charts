\version "2.24.1"

high = {
  \bahlamForm
  \rehearsal "Intro" "once only; drums hit on 1 and 4"
  \fit \introAccompaniment
  \break
  \maksoumMark
  \rehearsal "Prelude" "Melody, 8va when appropriate"
  \lines 2 \fitLow \preludeMelody
  \break
  \fitLow \preludeBridgeMelody
  \break
  \rehearsal "" "answer the mids' call; optional: everyone on the last response"
  \fitLow \preludeCallAnswer
  \break
  \rehearsal "Prelude'" "Accompaniment"
  \fit \preludeResponses
  \break
  \fit \preludeBridgeResponses
  \break
  \rehearsal "" "call, the mids answer; optional: everyone on the last response"
  \fit \preludeCallLead
  \break
  \rehearsal "Verse" "Melody · check dynamics: vocals"
  \lines 2 \fitLow << \verseMelody { \textMark \markup \italic "feature" } >>
  \break
  \lines 2 \fitLow << \verseBridgeMelody { \textMark \markup \italic "feature" } >>
  \break
  \fit \verseLine
  \toCodaMark
  \break
  \fit { \toChiftitelliMark \chiftitelliStop \endBracketsMark }
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \coda
  \bar "|."
}
