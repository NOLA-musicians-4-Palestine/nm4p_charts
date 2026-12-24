\version "2.24.1"

bass = {
  \anaDammiForm "Intro · Verse with stops · Verse without stops · Bridge" "Intro · Verse with stops · Verse without stops · Bridge · Ending"
  \rehearsal "Intro" "Dabke |D-D-D-T-D--T--T-|"
  \noteNamesAbove "part" \introBass
  \break
  \rehearsal "Verse with stops" ""
  \noteNamesAbove "part" \lines 3 { \transpose c c, { \verseStops \verseStopsEnd } R1 }
  \break
  \rehearsal "Verse without stops" "Malfuf |D--T--T-|"
  \noteNamesAbove "part" \lines 3 \verseBass
  \break
  \rehearsal "Bridge" "Dabke"
  \noteNamesAbove "part" \bridgeDabkeBass
  \break
  \rehearsal "" "Malfuf"
  \noteNamesAbove "part" \lines 2 \unfoldRepeats \bridgeMalfufBass
  \break
  \rehearsal "Ending" ""
  \noteNamesAbove "part" \endingBass
  \bar "|."
}
