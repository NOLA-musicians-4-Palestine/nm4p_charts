\version "2.24.1"

highStaff = {
  \yaTirForm
  \rehearsal "Intro" "×4"
  \fit \introAccompaniment
  \rehearsal "Verse" ""
  << \fit << \verseHarmony \\ \verseMelody >> \verseMarks >>
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \codaMelody
  \bar "|."
}

midStaff = {
  \yaTirForm
  \rehearsal "Intro" ""
  \fit \introMelody
  \rehearsal "Verse" ""
  << \fit \verseAccompaniment \verseMarks >>
  \rehearsal "Coda" ""
  \fit \codaAccompaniment
  \bar "|."
}

bassStaff = {
  \yaTirForm
  \rehearsal "Intro" ""
  \repeat volta 4 R1*2
  \rehearsal "Verse" ""
  << \verseBass \verseMarks >>
  \rehearsal "Coda" ""
  \codaBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
