\version "2.24.1"

high = {
  \anaDammiForm "Intro · Verse melody · Verse accompaniment · Bridge" "Intro · Verse accompaniment, with vocals · Verse melody · Bridge · Ending"
  \rehearsal "Intro" "Dabke |D-D-D-T-D--T--T-|"
  \fit { \introFanfare \introRun }
  \break
  \rehearsal "Verse melody" ""
  \lines 3 \fit \verseMelody
  \break
  \rehearsal "Verse accompaniment" "Malfuf |D--T--T-|"
  \lines 3 \fit { \verseStops \verseAnswer }
  \break
  \rehearsal "Bridge" "Dabke, a little trill on the quarter notes"
  \fit \bridgeDabkeMelody
  \break
  \rehearsal "" "Malfuf"
  \lines 2 \fit \bridgeMalfufMelody
  \break
  \rehearsal "Ending" ""
  \fit \endingLine
  \bar "|."
}
