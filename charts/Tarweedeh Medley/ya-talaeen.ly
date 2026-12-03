\version "2.24.1"

% Ya Tal‘aeen, its verse and bridge, at concert pitch. The verse is sung, then
% played; the bridge four times, then back to the verse.

yaTalaeenForm = {
  \time 7/4
  \songKey bf \minor
  \tempo \markup \column {
    \line { \songTitle "Ya Tal‘aeen" }
    \line {
      \normal-text \italic {
        "|:" \concat { "Verse" \super "vox" } "·" \concat { "Verse" \super "inst" } ":| · Bridge ×4 ·"
        \concat { "Verse" \super "vox" } "·" \concat { "Verse" \super "inst" }
      }
    }
  }
}

yaTalaeenEndMark = \textEndMark \markup \italic "end: hold the last note"

% The bridge's repeats and times, played alongside each role's bridge: four
% passes, the 7/4 fourth ending leading back into the melody.
yaTalaeenBridgeMarks = {
  \time 5/4
  \set Score.repeatCommands = #'(start-repeat)
  s4*5
  \set Score.repeatCommands = #'((volta "1.–3."))
  s4*5
  \set Score.repeatCommands = #'((volta #f) end-repeat (volta "4."))
  \time 7/4
  s4*7
  \set Score.repeatCommands = #'((volta #f))
  \textEndMark \markup \italic "to verse"
}

yaTalaeenVerseMelody = \relative bf' {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df8-- c16 c bf8( c) df ef-^ ef-- df16 c |
    bf8( c) df ef-^ ef4-- df8-- c16 c bf8( c) df ef-^ ef4-- |
    f8-- ef16 ef df8 c df-- b bf1-^ |
  }
}

yaTalaeenVerseAccompanimentOne = \relative bf {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    f4 f8 ef ef4 bf'2 bf8 c c4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenVerseAccompanimentTwo = \relative bf, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    bf4 bf8 c c4 bf2 df8 ef ef4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenVerseAccompanimentThree = \relative bf {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 df2 ef |
    bf4 bf8 c c4 df2 df8 ef ef4 |
    f4. f8 ef4 df1 |
  }
}

yaTalaeenVerseBass = \relative bf,, {
  \repeat volta 2 {
    bf8 f'4 ef8-- ef4 gf gf af2 |
    f4 gf8 af af4 ef f gf8 af af4 |
    df4. df8 b4 bf1 |
  }
}

yaTalaeenBridgeMelody = \relative df'' {
  df8-- c16 c bf8( c) df ef-^ ef2-- |
  f8-- ef16 ef df8 c df-- b bf2-- |
  \relative f'' { f8-- ef16 ef df8 c df-- b bf1-- | }
}

% Tenor plays it too.
yaTalaeenBridgeAccompanimentOne = \relative df' {
  df8 f4 f8 gf4 ef8. ef16 df8 ef |
  df8 f4 f8 ef4 bf8 c df ef |
  \relative df' { df8 f4 f8 ef4 bf4 c df ef | }
}

yaTalaeenBridgeAccompanimentTwo = \relative df {
  df4. df8 ef4 af,8. af16 bf8 c |
  df4. df8 b4 bf bf |
  \relative df { df4. df8 b4 bf2 bf | }
}

yaTalaeenBridgeBass = \relative gf, {
  gf4. gf8 df'4 af2 |
  df4. df8 b4 bf2 |
  \relative df { df4. df8 b4 bf1 | }
}
