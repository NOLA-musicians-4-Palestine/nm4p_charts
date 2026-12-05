\version "2.24.1"

mid = \form {
  \chalabiyaForm
  \rehearsal "Intro" "intro: no percussion · ending: percussion hits"
  \fit \intro
  \break
  \rehearsal "Vamp" "Malfuf |D--T--T-|"
  { r1 | r1 | r1 | r1 | }
  \break
  \rehearsal "Verse" "accompaniment"
  \lines 3 \fit \withPickup { \verseLeadIn \verseCounter } \verseRepeatLeadBack
  \break
  \rehearsal "Bridge" ""
  \lines 3 \fit { \dashedBracket "response" \bridgeResponse \bridgeSecondHalf }
}
