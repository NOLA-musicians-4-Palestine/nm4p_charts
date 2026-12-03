\version "2.24.1"

mid = {
  \yaTirForm
  \rehearsal "Intro" "×4"
  \fit \intro
  \break
  \rehearsal "Verse" ""
  << \fit \verseMid \verseMarks >>
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \codaMid
  \bar "|."
}
