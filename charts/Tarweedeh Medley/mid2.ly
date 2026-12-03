\version "2.24.1"

yaTalaeenBMidTwo = \relative bf, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    bf4 bf8 c c4 bf2 df8 ef ef4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenCMidTwo = \relative df {
  df4. df8 ef4 af,8. af16 bf8 c |
  df4. df8 b4 bf bf |
  \relative df { df4. df8 b4 bf2 bf | }
}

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
