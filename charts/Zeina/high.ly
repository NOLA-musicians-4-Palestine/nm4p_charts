\version "2.24.1"

high = {
  \zeinaForm
  \rehearsal "Intro" "×2 · 1st time no drums or tubas · lower harmony only on repeat"
  \lines 2 \fit \introHigh
  \break
  \rehearsal "A" "×4 · Melody · drums: Baladi |DD-TD-T-|, heavy feeling"
  \fitLow \aHigh
  \break
  \rehearsal "B" "Accompaniment"
  \lines 2 \fit \bHigh
  \break
  \rehearsal "C" "All"
  \fit << { \cHigh \cEndings } \cLineBreaks >>
  \break
  \rehearsal "D" "Accompaniment · drums: Malfuf |D--T--T-|"
  \fitLow << \dHigh \dLineBreaks >>
  \break
  \rehearsal "E" "Melody"
  \fit << \eHigh \eLineBreaks >>
  \ritToAMark
  \bar "|."
}
