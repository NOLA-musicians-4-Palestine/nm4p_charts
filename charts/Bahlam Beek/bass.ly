\version "2.24.1"

bass = {
  \bahlamForm
  \rehearsal "Intro" "once only; drums hit on 1 and 4"
  \introBass
  \break
  \maksoumMark
  \rehearsal "Prelude" "2x"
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
