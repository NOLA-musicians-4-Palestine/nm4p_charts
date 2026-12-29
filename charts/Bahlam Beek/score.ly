\version "2.24.1"

highStaff = {
  \bahlamForm "Intro · Prelude · Prelude · Verse · Chiftitelli with taqsim · Prelude · Prelude · Verse · Coda"
  \rehearsal "Intro" ""
  \fit \introAccompaniment
  \maksum
  \rehearsal "Prelude" "Melody"
  \fitLow { \preludeMelody \preludeBridgeMelody \preludeCallAnswer }
  \rehearsal "Prelude" "Accompaniment"
  \fit { \preludeResponses \preludeBridgeResponses \preludeCallLead }
  \rehearsal "Verse" "Melody"
  \fitLow << \verseMelody \dashedBracket "feature" { s1*4 } >>
  \fitLow << \verseBridgeMelody \dashedBracket "feature" { s1*4 } >>
  \fit \verseLine
  \toCodaMark
  \fit { \toChiftitelliMark \chiftitelliStop \endBracketsMark }
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \coda
  \bar "|."
}

midStaff = {
  \bahlamForm "Intro · Prelude · Prelude · Verse · Chiftitelli with taqsim · Prelude · Prelude · Verse · Coda"
  \rehearsal "Intro" ""
  \fit \introMelody
  \rehearsal "Prelude" "Accompaniment"
  \fit { \preludeResponses \preludeBridgeResponses \preludeCallLead }
  \rehearsal "Prelude" "Melody"
  \fit { \preludeMelody \preludeBridgeMelody \preludeCallAnswer }
  \rehearsal "Verse" "Accompaniment"
  \fit { \verseAccompaniment \verseBridgeAccompaniment \verseLine }
  \fit { \toChiftitelliMark \chiftitelliStop \endBracketsMark }
  \rehearsal "Coda" ""
  \fit \coda
  \bar "|."
}

bassStaff = {
  \bahlamForm "Intro · Prelude · Prelude · Verse · Chiftitelli with taqsim · Prelude · Prelude · Verse · Coda"
  \rehearsal "Intro" ""
  \introBass
  \rehearsal "Prelude" ""
  \unfoldRepeats \preludeBass \preludeBridgeBass \preludeCallBass
  \rehearsal "Prelude" ""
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
