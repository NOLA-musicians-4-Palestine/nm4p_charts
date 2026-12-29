\version "2.24.1"

mid = {
  \anaDammiForm \markup {
    "Intro ·" \concat { "Verse" \super "acc" } "·" \concat { "Verse" \super "mel" } "· Bridge · Chants ·"
    "Intro ·" \concat { "Verse" \super "vox" } "·" \concat { "Verse" \super "mel" } "· Bridge · Ending"
  }
  \rehearsal "Intro" ""
  \dabkeThree
  \fit { \introDrone \transpose c' c \introRun }
  \break
  \rehearsal "Verse accompaniment" ""
  \malfuf
  \lines 3 \fit { \verseStops \verseStopsEnd \verseRun }
  \break
  \rehearsal "Verse melody" ""
  \lines 3 \fit \verseMelody
  \break
  \rehearsal "Bridge" ""
  \dabkeThree
  \fit \bridgeDabkeDrone
  \break
  \rehearsal "" ""
  \malfuf
  \lines 2 \fit \bridgeMalfufOffbeats
  \break
  \rehearsal "Ending" ""
  \fit \endingLine
  \bar "|."
}
