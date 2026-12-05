\version "2.24.1"

highStaff = \form {
  \chalabiyaForm
  \rehearsal "Intro" "intro: no percussion · ending: percussion hits"
  \fit \intro
  \rehearsal "Vamp" "Malfuf"
  { r1 | r1 | r1 | r1 | }
  \rehearsal "Verse" "with vocals"
  \fit \verseAccompaniment
  \rehearsal "Verse" "instrumental"
  \fit \verseMelody
  \rehearsal "Bridge" ""
  \fit { \dashedBracket "feature" \bridgeCall \bridgeSecondHalf }
}

midStaff = \form {
  \chalabiyaForm
  \rehearsal "Intro" ""
  \fit \intro
  \rehearsal "Vamp" ""
  { r1 | r1 | r1 | r1 | }
  \rehearsal "Verse" ""
  \fit \withPickup \verseAccompaniment \verseRepeatLeadBack
  \rehearsal "Verse" ""
  \fit { \verseLeadIn R1*11 }
  \rehearsal "Bridge" ""
  \fit { \dashedBracket "response" \bridgeResponse \bridgeSecondHalf }
}

bassStaff = \form {
  \chalabiyaForm
  \rehearsal "Intro" ""
  \transpose c c,, \intro
  \rehearsal "Vamp" ""
  \vampBass
  \rehearsal "Verse" ""
  \verseBass
  \rehearsal "Verse" ""
  \verseBass
  \rehearsal "Bridge" ""
  \bridgeBass
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
