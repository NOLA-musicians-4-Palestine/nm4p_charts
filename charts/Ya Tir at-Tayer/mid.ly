\version "2.24.1"

mid = {
  \yaTirForm
  \rehearsal "Intro" "×4"
  \fit \introMelody
  \break
  \rehearsal "Verse" ""
  << \fit \verseAccompaniment \verseMarks >>
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \codaAccompaniment
  \bar "|."
}
