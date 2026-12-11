\version "2.24.1"

low = {
  \derechoForm
  \rehearsal "Intro" ""
  \repeat volta 2 {
    \introBass
    \alternative { \introBassEnding \introBassEnding }
  }
  \break
  \rehearsal "Verse" \segnoLabel
  \repeat volta 2 {
    \verseBass
    \alternative { \verseBassEnding \verseBassEnding }
  }
  \break
  \rehearsal "Chorus" ""
  \chorusBass
  \break
  \rehearsal "Vamp" ""
  \vampBass
  \fineMark
  \verseBassLeadIn
  \dsMark
}
