\version "2.24.1"

scoreForm = \anaDammiForm "Intro · Verse · Verse · Bridge" "Intro · Verse, with vocals · Verse · Bridge · Ending"

highStaff = {
  \scoreForm
  \rehearsal "Intro" "Dabke"
  \fit { \introFanfare \introRun }
  \rehearsal "Verse" "melody"
  \fit \verseMelody
  \rehearsal "Verse" "accompaniment · Malfuf"
  \fit { \verseStops \verseAnswer }
  \rehearsal "Bridge" "Dabke"
  \fit \bridgeDabkeMelody
  \rehearsal "" "Malfuf"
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
