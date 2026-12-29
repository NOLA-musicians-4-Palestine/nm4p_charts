\version "2.24.1"

mid = \form {
  \chalabiyaForm
  \rehearsal "Intro" ""
  \introDrumsMark
  \fit \intro
  \break
  \rehearsal "Vamp" ""
  \malfuf
  << { r1 | r1 | r1 | r1 | } \chordsAbove "part" \vampChords >>
  \break
  \rehearsal "Verse" "accompaniment"
  \lines 3 \fit <<
    \withPickup { \verseLeadIn \verseCounter } \verseRepeatLeadBack
    \chordsAbove "part" \verseChords
  >>
  \break
  \rehearsal "Bridge" ""
  \lines 3 \fit << { \dashedBracket "response" \bridgeResponse \bridgeSecondHalf } \chordsAbove "part" \bridgeChords >>
}
