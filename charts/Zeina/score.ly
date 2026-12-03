\version "2.24.1"

highStaff = {
  \zeinaForm
  \rehearsal "Intro" ""
  \introDrumsMark
  \fit \introMelody
  \rehearsal "A" "×4 · Melody · heavy feeling"
  \baladi
  \fitLow \melody
  \rehearsal "B" "Accompaniment"
  \fit \interludeAccompaniment
  \rehearsal "C" "All"
  \fit { \bridgeMelody \bridgeEndings }
  \rehearsal "D" "Accompaniment"
  \malfuf
  \fit \secondMelodyAccompaniment
  \rehearsal "E" "Melody"
  \fit \secondAnswer
  \ritToAMark
  \bar "|."
}

midStaff = {
  \zeinaForm
  \rehearsal "Intro" ""
  \fit \introAccompaniment
  \rehearsal "A" "Accompaniment"
  \fit \melodyAccompaniment
  \rehearsal "B" "Melody"
  \fit \interludeMelody
  \rehearsal "C" "All"
  \fit { \bridgeAccompaniment \transpose c' c \bridgeEndings }
  \rehearsal "D" "Melody"
  \fit \secondMelody
  \rehearsal "E" "Accompaniment"
  \fit \secondAnswerAccompaniment
  \bar "|."
}

bassStaff = {
  \zeinaForm
  \rehearsal "Intro" "2nd time only"
  \introBass
  \rehearsal "A" ""
  \melodyBass
  \rehearsal "B" ""
  \interludeBass
  \rehearsal "C" ""
  \bridgeBass
  \rehearsal "D" ""
  \secondMelodyBass
  \rehearsal "E" ""
  \secondAnswerBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
