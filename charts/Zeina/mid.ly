\version "2.24.1"

mid = {
  \zeinaForm
  \rehearsal "Intro" "×2 · 1st time no drums or tubas"
  \lines 2 \fit \introMid
  \break
  \rehearsal "A" "×4 · Accompaniment · drums: Baladi |DD-TD-T-|, heavy feeling"
  \fit \aMid
  \break
  \rehearsal "B" "Melody"
  \lines 3 \fit \bMid
  \break
  \rehearsal "C" "All"
  \fit << { \cMid \cEndingsMid } \cLineBreaks >>
  \break
  \rehearsal "D" "Melody · drums: Malfuf |D--T--T-|"
  \fit << \dMid \dLineBreaks >>
  \break
  \rehearsal "E" "Accompaniment"
  \fit << \eMid \eLineBreaks >>
  \ritToAMark
  \bar "|."
}
