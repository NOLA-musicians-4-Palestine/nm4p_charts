\version "2.24.1"

mid = {
  \zeinaForm
  \rehearsal "Intro" "×2 · 1st time no drums or tubas"
  \lines 2 \fit \introAccompaniment
  \break
  \rehearsal "A" "×4 · Accompaniment · drums: Baladi |DD-TD-T-|, heavy feeling"
  \fit \melodyAccompaniment
  \break
  \rehearsal "B" "Melody"
  \lines 3 \fit \interludeMelody
  \break
  \rehearsal "C" "All"
  \fit << { \bridgeAccompaniment \transpose c' c \bridgeEndings } \bridgeLineBreaks >>
  \break
  \rehearsal "D" "Melody · drums: Malfuf |D--T--T-|"
  \fit << \secondMelody \secondMelodyLineBreaks >>
  \break
  \rehearsal "E" "Accompaniment"
  \fit << \secondAnswerAccompaniment \secondAnswerLineBreaks >>
  \ritToAMark
  \bar "|."
}
