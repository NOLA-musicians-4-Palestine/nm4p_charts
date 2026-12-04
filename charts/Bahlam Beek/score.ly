\version "2.24.1"

highStaff = {
  \bahlamForm
  \rehearsal "Intro" ""
  \fit \introAccompaniment
  \maksoumMark
  \rehearsal "Prelude" "Melody"
  \fitLow { \preludeMelody \preludeBridgeMelody \preludeCallAnswer }
  \rehearsal "Prelude'" "Accompaniment"
  \fit { \preludeResponses \preludeBridgeResponses \preludeCallLead }
  \rehearsal "Verse" "Melody"
  \fitLow << \verseMelody { \textMark \markup \italic "feature" } >>
  \fitLow << \verseBridgeMelody { \textMark \markup \italic "feature" } >>
  \fit \verseLine
  \toCodaMark
  \fit { \toChiftitelliMark \chiftitelliStop \endBracketsMark }
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \coda
  \bar "|."
}

midStaff = {
  \bahlamForm
  \rehearsal "Intro" ""
  \fit \introMelody
  \rehearsal "Prelude" "Accompaniment"
  \fit { \preludeResponses \preludeBridgeResponses \preludeCallLead }
  \rehearsal "Prelude'" "Melody"
  \fit { \preludeMelody \preludeBridgeMelody \preludeCallAnswer }
  \rehearsal "Verse" "Accompaniment"
  \fit { \verseAccompaniment \verseBridgeAccompaniment \verseLine }
  \fit { \toChiftitelliMark \chiftitelliStop \endBracketsMark }
  \rehearsal "Coda" ""
  \fit \coda
  \bar "|."
}

bassStaff = {
  \bahlamForm
  \rehearsal "Intro" ""
  \introBass
  \rehearsal "Prelude" ""
  \unfoldRepeats \preludeBass \preludeBridgeBass \preludeCallBass
  \rehearsal "Prelude'" ""
  \unfoldRepeats \preludeBass \preludeBridgeBass \preludeCallBass
  \rehearsal "Verse" ""
  \verseBass
  \unfoldRepeats \verseBridgeBass
  \verseLineBass
  \toChiftitelliMark \chiftitelliStopBass \endBracketsMark
  \rehearsal "Coda" ""
  \codaBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
