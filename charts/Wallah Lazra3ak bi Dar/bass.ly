\version "2.24.1"

aBass = \relative d {
  \repeat unfold 2 {
    d8 g4. g,4 g' |
    g,8 g'4. g,4 g' |
    c,8 c'4. c,4 c' |
    ef,2 fs4 ef |
  }
}

refrainBass = \relative d {
  d8 g4. g,4 g' |
  d4 d'2. |
  d,4 r2. |
  g4 bf a8 g fs ef |
}

bBass = \relative d {
  d8 g4. g,4 g' |
  g,4 a bf b |
  c4 r c c' |
  bf4 g ef c |
}

bPrimeBass = \relative d {
  d4. g8~ g2 |
  g,2 g' |
  c,,4. c'8~ c2 |
  d,2 d' |
}

endBass = \relative d { d4 r2. | }

bass = {
  \wallahForm
  \partOnly {
    \rehearsal "A · A'" \maksumLabel
    \lines 3 { \aBass \refrainBass }
  }
  \scoreOnly {
    \rehearsal "A" \maksumLabel
    \aBass
    \refrainBass
    \rehearsal "A'" ""
    \aBass
    \refrainBass
  }
  \break
  \rehearsal "B" ""
  \repeat volta 2 \bBass
  \break
  \rehearsal "B'" \bPrimeLabel
  <<
    {
      \repeat volta 2 \bPrimeBass
      \refrainBass
      \rehearsal "End" "after the D.C."
      \endBass
    }
    \bPrimeLineBreaks
  >>
  \bar "|."
}
