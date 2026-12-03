\version "2.24.1"

yaTalaeenBTenor = \relative bf {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    bf4 bf8 c c4 df2 df8 ef ef4 |
    f4. f8 ef4 df1 |
  }
}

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
