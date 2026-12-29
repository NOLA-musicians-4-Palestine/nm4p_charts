\version "2.24.1"

bass = {
  \anaDammiForm \markup {
    "Intro ·" \concat { "Verse" \super "stops" } "·" \concat { "Verse" \super "no stops" } "· Bridge · Chants ·"
    "Intro ·" \concat { "Verse" \super "vox" } "·" \concat { "Verse" \super "no stops" } "· Bridge · Ending"
  }
  \rehearsal "Intro" ""
  \dabkeThree
  \noteNamesAbove "part" \introBass
  \break
  \rehearsal "Verse with stops" ""
  \malfuf
  \noteNamesAbove "part" \lines 3 { \transpose c c, { \verseStops \verseStopsEnd } R1 }
  \break
  \rehearsal "Verse without stops" ""
  \noteNamesAbove "part" \lines 3 \verseBass
  \break
  \rehearsal "Bridge" ""
  \dabkeThree
  \noteNamesAbove "part" \bridgeDabkeBass
  \break
  \rehearsal "" ""
  \malfuf
  \noteNamesAbove "part" \lines 2 \unfoldRepeats \bridgeMalfufBass
  \break
  \rehearsal "Ending" ""
  \noteNamesAbove "part" \endingBass
  \bar "|."
}
