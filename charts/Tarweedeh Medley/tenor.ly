\version "2.24.1"

tenor = {
  \shamaaliForm
  \rehearsal "A" ""
  \lines 2 \fit << \shamaaliBass { s1*4 \rehearsal "A'" "" } >>
  \break
  \yaTalaeenForm
  \rehearsal "B" ""
  \fit \yaTalaeenBTenor
  \yaTalaeenBEndMark
  \break
  \rehearsal "C" ""
  \fit << \yaTalaeenCMidOne \yaTalaeenCMarks >>
  \bar "|."
}
