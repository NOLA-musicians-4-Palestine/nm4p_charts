\version "2.24.1"

midTwo = {
  \shamaaliForm \shamaaliBassLineForm
  \rehearsal "Verse" ""
  \lines 2 \fit << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \break
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentTwo
  \yaTalaeenEndMark
  \break
  \rehearsal "Bridge" ""
  \fit << \yaTalaeenBridgeAccompanimentTwo \yaTalaeenBridgeMarks >>
  \bar "|."
}
