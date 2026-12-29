\version "2.24.1"

highStaff = {
  \leveForm
  \rehearsal "Chorus" "Melody"
  \fit \chorusMelody
  \rehearsal "Verse" "loop on cue"
  \fit \verseMelody
  \bar "|."
}

midStaff = {
  \leveForm
  \rehearsal "Chorus" "Accompaniment"
  \fit \chorusAccompaniment
  \rehearsal "Verse" ""
  \fit \verseMelody
  \bar "|."
}

bassStaff = {
  \leveForm
  \rehearsal "Chorus" ""
  \chorusBass
  \rehearsal "Verse" ""
  \verseBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
