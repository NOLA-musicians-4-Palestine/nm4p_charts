\version "2.24.1"

tenor = {
  \shamaaliForm \shamaaliBassLineForm
  \rehearsal "Verse" ""
  \lines 2 \fit \transpose c c' << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \break
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentThree
  \yaTalaeenEndMark
  \break
  \rehearsal "Bridge" ""
  \fit << \yaTalaeenBridgeAccompanimentOne \yaTalaeenBridgeMarks >>
  \bar "|."
}
