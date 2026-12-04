\version "2.24.1"

high = {
  \shamaaliForm
  \rehearsal "A" "Melody"
  \repeat volta 2 {
    \shamaaliMelody
    \break
    \rehearsal "A'" "Accompaniment"
    \shamaaliRiff
  }
  \break
  \yaTalaeenForm
  \rehearsal "B" ""
  \yaTalaeenBMelody
  \yaTalaeenBEndMark
  \break
  \rehearsal "C" ""
  << \yaTalaeenCMelody \yaTalaeenCMarks >>
  \bar "|."
}
