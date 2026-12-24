\version "2.24.1"

high = {
  \yaTirForm
  \rehearsal "Intro" "×4"
  \fit \introAccompaniment
  \break
  \rehearsal "Verse" "when possible, melody (stems down) one octave above harmony (stems up)"
  << \fit << \verseHarmony \\ \verseMelody >> \verseMarks >>
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \codaMelody
  \bar "|."
}
