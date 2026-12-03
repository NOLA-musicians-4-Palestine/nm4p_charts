\version "2.24.1"

% Ya Tal‘aeen, sections B and C, at concert pitch, one block per instrument
% group. B is played sung, then instrumental; C four times, then back to B.

% Time of B, at Ya Tal‘aeen's start in every role.
yaTalaeenForm = {
  \time 7/4
  \songKey bf \minor
}

yaTalaeenBMelody = \relative bf' {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df8-- c16 c bf8( c) df ef-^ ef-- df16 c |
    bf8( c) df ef-^ ef4-- df8-- c16 c bf8( c) df ef-^ ef4-- |
    f8-- ef16 ef df8 c df-- b bf1-^ |
  }
}

yaTalaeenBMidOne = \relative bf, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    f4 f8 ef ef4 bf'2 bf8 c c4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenBMidTwo = \relative bf, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    bf4 bf8 c c4 bf2 df8 ef ef4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenBTenor = \relative bf {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    bf4 bf8 c c4 df2 df8 ef ef4 |
    f4. f8 ef4 df1 |
  }
}

yaTalaeenBBass = \relative bf,, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 gf gf af2 |
    f4 gf8 af af4 ef f gf8 af af4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenBEndMark = \textEndMark \markup \italic "end: hold the last note"

% C's repeats and times, played alongside each role's C: four passes, the 7/4
% fourth ending leading back into B.
yaTalaeenCMarks = {
  \time 5/4
  \set Score.repeatCommands = #'(start-repeat)
  s4*5
  \set Score.repeatCommands = #'((volta "1.–3."))
  s4*5
  \set Score.repeatCommands = #'((volta #f) end-repeat (volta "4."))
  \time 7/4
  s4*7
  \set Score.repeatCommands = #'((volta #f))
  \textEndMark \markup \italic "to B"
}

yaTalaeenCMelody = \relative df'' {
  df8-- c16 c bf8( c) df ef-^ ef2-- |
  f8-- ef16 ef df8 c df-- b bf2-- |
  \relative f'' { f8-- ef16 ef df8 c df-- b bf1-- | }
}

% Tenor plays it too.
yaTalaeenCMidOne = \relative df {
  df8 f4 f8 gf4 ef8. ef16 df8 ef |
  df8 f4 f8 ef4 bf8 c df ef |
  \relative df { df8 f4 f8 ef4 bf4 c df ef | }
}

yaTalaeenCMidTwo = \relative df {
  df4. df8 ef4 af,8. af16 bf8 c |
  df4. df8 b4 bf bf |
  \relative df { df4. df8 b4 bf2 bf | }
}

yaTalaeenCBass = \relative gf, {
  gf4. gf8 df'4 af2 |
  df4. df8 b4 bf2 |
  \relative df { df4. df8 b4 bf1 | }
}
