\version "2.24.1"

high = {
  \zeinaForm
  \rehearsal "Intro" "×2 · 1st time no drums or tubas · lower harmony only on repeat"
  \lines 2 \fit \introMelody
  \break
  \rehearsal "A" "×4 · Melody · drums: Baladi |DD-TD-T-|, heavy feeling"
  \fitLow \melody
  \break
  \rehearsal "B" "Accompaniment"
  \lines 2 \fit \interludeAccompaniment
  \break
  \rehearsal "C" "All"
  \fit << { \bridgeMelody \bridgeEndings } \bridgeLineBreaks >>
  \break
  \rehearsal "D" "Accompaniment · drums: Malfuf |D--T--T-|"
  \fitLow << \secondMelodyAccompaniment \secondMelodyLineBreaks >>
  \break
  \rehearsal "E" "Melody"
  \fit << \secondAnswer \secondAnswerLineBreaks >>
  \ritToAMark
  \bar "|."
}
