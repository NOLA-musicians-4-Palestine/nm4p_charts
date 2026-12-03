\version "2.24.1"

yaTalaeenBBass = \relative bf,, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 gf gf af2 |
    f4 gf8 af af4 ef f gf8 af af4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenCBass = \relative gf, {
  gf4. gf8 df'4 af2 |
  df4. df8 b4 bf2 |
  \relative df { df4. df8 b4 bf1 | }
}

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
