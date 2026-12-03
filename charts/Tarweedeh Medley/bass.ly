\version "2.24.1"

bass = {
  \shamaaliForm \shamaaliBassLineForm
  \rehearsal "Verse" ""
  \lines 2 << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \break
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \yaTalaeenVerseBass
  \yaTalaeenEndMark
  \break
  \rehearsal "Bridge" ""
  << \yaTalaeenBridgeBass \yaTalaeenBridgeMarks >>
  \bar "|."
}
