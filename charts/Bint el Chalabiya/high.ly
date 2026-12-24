\version "2.24.1"

high = \form {
  \chalabiyaForm
  \rehearsal "Intro" "intro: no percussion · ending: percussion hits"
  \fit \intro
  \break
  \rehearsal "Vamp" "Malfuf |D--T--T-|"
  { r1 | r1 | r1 | r1 | }
  \break
  \rehearsal "Verse" "accompaniment, with vocals"
  \lines 3 \fit \verseAccompaniment
  \break
  \rehearsal "Verse" "melody"
  \lines 3 \fit \verseMelody
  \break
  \rehearsal "Bridge" ""
  \lines 3 \fit { \dashedBracket "feature" \bridgeCall \bridgeSecondHalf }
}
