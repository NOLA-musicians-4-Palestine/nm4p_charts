\version "2.24.1"

bass = {
  \shamaaliForm
  \rehearsal "A" ""
  \lines 2 << \shamaaliBass { s1*4 \rehearsal "A'" "" } >>
  \break
  \yaTalaeenForm
  \rehearsal "B" ""
  \yaTalaeenBBass
  \yaTalaeenBEndMark
  \break
  \rehearsal "C" ""
  << \yaTalaeenCBass \yaTalaeenCMarks >>
  \bar "|."
}
