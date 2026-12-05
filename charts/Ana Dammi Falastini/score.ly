\version "2.24.1"

scoreForm = \anaDammiForm \markup {
  "Intro · Verse · Verse · Bridge · Chants · Intro ·" \concat { "Verse" \super "vox" } "· Verse · Bridge · Ending"
}

highStaff = {
  \scoreForm
  \rehearsal "Intro" ""
  \dabkeThree
  \fit { \introFanfare \introRun }
  \rehearsal "Verse" "melody"
  \malfuf
  \fit \verseMelody
  \rehearsal "Verse" "accompaniment"
  \fit { \verseStops \verseAnswer }
  \rehearsal "Bridge" ""
  \dabkeThree
  \fit \bridgeDabkeMelody
  \rehearsal "" ""
  \malfuf
  \fit \bridgeMalfufMelody
  \rehearsal "Ending" ""
  \fit \endingLine
  \bar "|."
}

midStaff = {
  \scoreForm
  \rehearsal "Intro" ""
  \fit { \introDrone \transpose c' c \introRun }
  \rehearsal "Verse" "accompaniment"
  \fit { \verseStops \verseStopsEnd \verseRun }
  \rehearsal "Verse" "melody"
  \fit \verseMelody
  \rehearsal "Bridge" ""
  \fit \bridgeDabkeDrone
  \rehearsal "" ""
  \fit \bridgeMalfufOffbeats
  \rehearsal "Ending" ""
  \fit \endingLine
  \bar "|."
}

bassStaff = {
  \scoreForm
  \rehearsal "Intro" ""
  \noteNamesAbove "part" \introBass
  \rehearsal "Verse" "with stops"
  \noteNamesAbove "part" { \transpose c c, { \verseStops \verseStopsEnd } R1 }
  \rehearsal "Verse" "without stops"
  \noteNamesAbove "part" \verseBass
  \rehearsal "Bridge" ""
  \noteNamesAbove "part" \bridgeDabkeBass
  \rehearsal "" ""
  \noteNamesAbove "part" \bridgeMalfufBass
  \rehearsal "Ending" ""
  \noteNamesAbove "part" \endingBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
