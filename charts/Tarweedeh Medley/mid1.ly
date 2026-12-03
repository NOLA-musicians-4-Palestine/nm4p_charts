\version "2.24.1"

midOne = {
  \shamaaliForm
  \rehearsal "A" "Accompaniment"
  \repeat volta 2 {
    \fit \shamaaliRiff
    \break
    \rehearsal "A'" "Melody"
    \fit \shamaaliMelody
  }
  \break
  \yaTalaeenForm
  \rehearsal "B" ""
  \fit \yaTalaeenBMidOne
  \yaTalaeenBEndMark
  \break
  \rehearsal "C" ""
  \fit << \yaTalaeenCMidOne \yaTalaeenCMarks >>
  \bar "|."
}
