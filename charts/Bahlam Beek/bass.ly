\version "2.24.1"

bass = {
  \bahlamForm "Intro · |: Prelude :| · Verse · Chiftitelli with taqsim · |: Prelude :| · Verse · Coda"
  \rehearsal "Intro" "once only"
  \introHitsMark
  \introBass
  \break
  \maksum
  \rehearsal "Prelude" ""
  \preludeBass
  \break
  \preludeBridgeBass
  \break
  \preludeCallBass
  \break
  \rehearsal "Verse" "check dynamics: vocals"
  \verseBass
  \break
  \verseBridgeBass
  \break
  \verseLineBass
  \toCodaMark
  \break
  \toChiftitelliMark \chiftitelliStopBass \endBracketsMark
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \codaBass
  \bar "|."
}
