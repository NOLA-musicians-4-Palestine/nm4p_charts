\version "2.24.1"

yaTalaeenBMidOne = \relative bf, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    f4 f8 ef ef4 bf'2 bf8 c c4 |
    df4. df8 b4 bf1 |
  }
}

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
