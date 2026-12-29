\version "2.24.1"

high = {
  \bahlamForm \markup {
    "Intro ·" \concat { "Prelude" \super "mel" } "·" \concat { "Prelude" \super "acc" } "· Verse · Chiftitelli with taqsim ·"
    \concat { "Prelude" \super "mel" } "·" \concat { "Prelude" \super "acc" } "· Verse · Coda"
  }
  \rehearsal "Intro" "once only"
  \introHitsMark
  \fit \introAccompaniment
  \break
  \maksum
  \rehearsal "Prelude" "melody · 8va when appropriate"
  \lines 2 \fitLow \preludeMelody
  \break
  \fitLow \preludeBridgeMelody
  \break
  \rehearsal "" "mid call, the highs answer"
  \fitLow \preludeCallAnswer
  \break
  \rehearsal "Prelude" "accompaniment"
  \fit \preludeResponses
  \break
  \fit \preludeBridgeResponses
  \break
  \rehearsal "" "high call, the mids answer"
  \fit \preludeCallLead
  \break
  \rehearsal "Verse" "Melody · check dynamics: vocals"
  \lines 2 \fitLow << \verseMelody \dashedBracket "feature" { s1*4 } >>
  \break
  \lines 2 \fitLow << \verseBridgeMelody \dashedBracket "feature" { s1*4 } >>
  \break
  \fit \verseLine
  \toCodaMark
  \break
  \fit { \toChiftitelliMark \chiftitelliStop \endBracketsMark }
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \coda
  \bar "|."
}
