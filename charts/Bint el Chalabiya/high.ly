\version "2.24.1"

high = \form {
  \chalabiyaForm
  \rehearsal "Intro" ""
  \introDrumsMark
  \fit \intro
  \break
  \rehearsal "Vamp" ""
  \malfuf
  << { r1 | r1 | r1 | r1 | } \chordsAbove "part" \vampChords >>
  \break
  \rehearsal "Verse" "accompaniment, with vocals"
  \lines 3 \fit << \verseAccompaniment \chordsAbove "part" \verseChords >>
  \break
  \rehearsal "Verse" "melody"
  \lines 3 \fit << \verseMelody \chordsAbove "part" \verseChords >>
  \break
  \rehearsal "Bridge" ""
  \lines 3 \fit << { \dashedBracket "feature" \bridgeCall \bridgeSecondHalf } \chordsAbove "part" \bridgeChords >>
}
