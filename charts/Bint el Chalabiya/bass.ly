\version "2.24.1"

bass = \form {
  \chalabiyaForm
  \rehearsal "Intro" ""
  \introDrumsMark
  \transpose c c,, \intro
  \break
  \rehearsal "Vamp" ""
  \malfuf
  << \vampBass \chordsAbove "part" \vampChords >>
  \break
  \rehearsal "Verse" ""
  \lines 3 << \verseBass \chordsAbove "part" \verseChords >>
  \break
  \rehearsal "Bridge" ""
  \lines 3 << \bridgeBass \chordsAbove "part" \bridgeChords >>
}
