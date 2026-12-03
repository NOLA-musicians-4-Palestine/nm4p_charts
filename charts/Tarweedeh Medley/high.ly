\version "2.24.1"

yaTalaeenBMelody = \relative bf' {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df8-- c16 c bf8( c) df ef-^ ef-- df16 c |
    bf8( c) df ef-^ ef4-- df8-- c16 c bf8( c) df ef-^ ef4-- |
    f8-- ef16 ef df8 c df-- b bf1-^ |
  }
}

yaTalaeenCMelody = \relative df'' {
  df8-- c16 c bf8( c) df ef-^ ef2-- |
  f8-- ef16 ef df8 c df-- b bf2-- |
  \relative f'' { f8-- ef16 ef df8 c df-- b bf1-- | }
}

high = {
  \shamaaliForm
  \rehearsal "A" "Melody"
  \repeat volta 2 {
    \fitHigh \shamaaliMelody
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
