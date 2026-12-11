\version "2.24.1"

low = {
  \derechoForm
  \rehearsal "Intro" ""
  \repeat volta 2 {
    \introBass
    \alternative { \introBassEnding \introBassEnding }
  }
  \break
  \rehearsal "A" \segnoLabel
  \repeat volta 2 {
    \verseBass
    \alternative { \verseBassEnding \verseBassEnding }
  }
  \break
  \rehearsal "B" "Chorus"
  \chorusBass
  \break
  \rehearsal "C" "Vamp"
  \vampBass
  \fineMark
  \verseBassLeadIn
  \dsMark
}
