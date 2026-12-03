\version "2.24.1"

midTwo = {
  \shamaaliForm
  \rehearsal "A" ""
  \lines 2 \fit << \shamaaliBass { s1*4 \rehearsal "A'" "" } >>
  \break
  \yaTalaeenForm
  \rehearsal "B" ""
  \fit \yaTalaeenBMidTwo
  \yaTalaeenBEndMark
  \break
  \rehearsal "C" ""
  \fit << \yaTalaeenCMidTwo \yaTalaeenCMarks >>
  \bar "|."
}
