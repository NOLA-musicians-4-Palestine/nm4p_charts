\version "2.24.1"

mid = {
  \anaDammiForm "Intro · Verse accompaniment · Verse melody · Bridge" "Intro · Verse accompaniment, with vocals · Verse melody · Bridge · Ending"
  \rehearsal "Intro" "Dabke |D-D-D-T-D--T--T-|"
  \fit { \introDrone \transpose c' c \introRun }
  \break
  \rehearsal "Verse accompaniment" ""
  \lines 3 \fit { \verseStops \verseStopsEnd \verseRun }
  \break
  \rehearsal "Verse melody" "Malfuf |D--T--T-|"
  \lines 3 \fit \verseMelody
  \break
  \rehearsal "Bridge" "Dabke"
  \fit \bridgeDabkeDrone
  \break
  \rehearsal "" "Malfuf"
  \lines 2 \fit \bridgeMalfufOffbeats
  \break
  \rehearsal "Ending" ""
  \fit \endingLine
  \bar "|."
}
