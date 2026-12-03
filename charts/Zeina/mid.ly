\version "2.24.1"

mid = {
  \zeinaForm
  \rehearsal "Intro" "1st time no tubas"
  \introDrumsMark
  \lines 2 \fit \introAccompaniment
  \break
  \rehearsal "A" "×4 · Accompaniment · heavy feeling"
  \baladi
  \fit \melodyAccompaniment
  \break
  \rehearsal "B" "Melody"
  \lines 3 \fit \interludeMelody
  \break
  \rehearsal "C" "All"
  \fit << { \bridgeAccompaniment \transpose c' c \bridgeEndings } \bridgeLineBreaks >>
  \break
  \rehearsal "D" "Melody"
  \malfuf
  \fit << \secondMelody \secondMelodyLineBreaks >>
  \break
  \rehearsal "E" "Accompaniment"
  \fit << \secondAnswerAccompaniment \secondAnswerLineBreaks >>
  \ritToAMark
  \bar "|."
}
