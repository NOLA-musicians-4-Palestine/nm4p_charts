\version "2.24.1"

high = {
  \zeinaForm
  \rehearsal "Intro" "1st time no tubas · lower harmony only on repeat"
  \introDrumsMark
  \lines 2 \fit \introMelody
  \break
  \rehearsal "A" "×4 · Melody · heavy feeling"
  \baladi
  \fitLow \melody
  \break
  \rehearsal "B" "Accompaniment"
  \lines 2 \fit \interludeAccompaniment
  \break
  \rehearsal "C" "All"
  \fit << { \bridgeMelody \bridgeEndings } \bridgeLineBreaks >>
  \break
  \rehearsal "D" "Accompaniment"
  \malfuf
  \fit << \secondMelodyAccompaniment \secondMelodyLineBreaks >>
  \break
  \rehearsal "E" "Melody"
  \fit << \secondAnswer \secondAnswerLineBreaks >>
  \ritToAMark
  \bar "|."
}
