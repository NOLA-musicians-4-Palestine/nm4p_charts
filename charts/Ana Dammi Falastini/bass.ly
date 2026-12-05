\version "2.24.1"

introBass = \relative bf, {
  \repeat volta 2 { bf1~ | bf1 | }
  bf4 r bf r |
  r2. af4 |
}

aBass = \relative bf, {
  bf4 r r2 |
  r2. af4 |
  df4 r r2 |
  r2 bf4 af |
  bf4 r r2 |
  R1 |
  df4 r r2 |
  R1 |
  bf4 r r2 |
  bf4 r bf bf |
  df4 r r2 |
  R1 |
}

bBass = \relative bf, {
  \repeat percent 2 { bf4 r bf r | }
  df4 r df r |
  \repeat percent 3 { bf4 r bf r | }
  df4 r df r |
  \repeat percent 3 { df4 r ef r | }
  bf4 r bf r |
  bf4 r af r |
}

cBass = \relative bf, {
  \repeat volta 2 {
    \repeat percent 4 { bf4 r bf r | }
  }
}

dBass = \relative df {
  \repeat volta 2 {
    \repeat percent 2 { df4 r df r | }
  }
  \repeat percent 2 { df4 r df r | }
  ef4 r ef r |
  ef4 ef ef af, |
}

endingBass = \relative bf, {
  bf4 r bf r |
  bf4 af bf r |
}

bass = {
  \anaDammiForm
  \rehearsal "Intro" "on cue · drums: Dabke |D-D-D-T-D--T--T-|"
  \noteNamesAbove "part" \introBass
  \break
  \rehearsal "A" "Stops · drums: stops with the band"
  \noteNamesAbove "part" \lines 3 \aBass
  \break
  \rehearsal "B" \markup { \musicglyph "scripts.segno" "drums: Malfuf |D--T--T-|" }
  \noteNamesAbove "part" \lines 3 \bBass
  \break
  \rehearsal "C" "drums: Dabke"
  \noteNamesAbove "part" \cBass
  \break
  \rehearsal "D" "drums: Malfuf"
  \dGraceSkip
  \noteNamesAbove "part" \lines 2 \dBass
  \dsMark
  \break
  \rehearsal "Ending" "last time"
  \noteNamesAbove "part" \endingBass
  \bar "|."
}
