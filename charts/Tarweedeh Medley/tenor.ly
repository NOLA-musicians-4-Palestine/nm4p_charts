\version "2.24.1"

tenor = {
  \shamaaliForm
  \rehearsal "Verse" ""
  \lines 2 \fit << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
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
