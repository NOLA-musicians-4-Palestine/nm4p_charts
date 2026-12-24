\version "2.24.1"

bass = {
  \yaTirForm
  \rehearsal "Intro" "×4 · tacet"
  \repeat volta 4 R1*2
  \break
  \rehearsal "Verse" ""
  << \verseBass \verseMarks >>
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \codaBass
  \bar "|."
}
