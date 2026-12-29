\version "2.24.1"

mid = {
  \bahlamForm \markup {
    "Intro ·" \concat { "Prelude" \super "acc" } "·" \concat { "Prelude" \super "mel" } "· Verse · Chiftitelli with taqsim ·"
    \concat { "Prelude" \super "acc" } "·" \concat { "Prelude" \super "mel" } "· Verse · Coda"
  }
  \rehearsal "Intro" "once only"
  \introHitsMark
  \fit \introMelody
  \break
  \maksum
  \rehearsal "Prelude" "accompaniment"
  \fit \preludeResponses
  \break
  \fit \preludeBridgeResponses
  \break
  \rehearsal "" "mid call, the highs answer"
  \fit \preludeCallLead
  \break
  \rehearsal "Prelude" "melody · 8va when appropriate"
  \lines 2 \fit \preludeMelody
  \break
  \fit \preludeBridgeMelody
  \break
  \rehearsal "" "high call, the mids answer"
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
