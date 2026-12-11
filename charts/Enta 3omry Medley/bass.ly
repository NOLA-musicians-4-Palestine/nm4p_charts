\version "2.24.1"

introBass = \relative g, {
  \repeat percent 13 { g2. r4 | }
}

aBass = \relative d, {
  \repeat volta 4 {
    d4. g g4 |
    d2 g4 r |
  }
}

bBass = \relative d, {
  \repeat percent 3 {
    d4. g g4 |
    d2 g4 r |
  }
  g4 f e ef |
  d4 r f g |
}

bSecondBass = \relative d, {
  \repeat percent 3 {
    d4. g g4 |
    d2 g4 r |
  }
}

firstEndingBass = \relative g, {
  g4 f e ef |
  d4 r f g |
}

secondEndingBass = \relative g, {
  \time 3/4
  \repeat volta 4 { g4.^\markup \italic "×4, rit." bf8 af c | }
}

partOneEndBass = { g,2.\fermata | }

cBass = \relative g, {
  \repeat volta 2 {
    g4 r g g' |
    g,4 r g g' |
    g,4 g r r |
    g4 r g' r |
    f,4 r f f' |
    f,4 r f f' |
    f,4 f r r |
    ef4 f g r |
  }
}

dBass = \relative d {
  d2 d |
  d2 c |
  c2 c |
  c2 bf |
  bf2 bf |
  bf2 af |
  d2 c |
  bf2 af |
  g8 af bf4 r2 |
  bf2 af4 g |
  d'2 c |
  bf2 af |
}

tagBass = \relative g, {
  \repeat volta 3 {
    g8 af bf4 r2 |
    bf2 af4 g |
  }
  g8 af bf4 r2 |
}

bass = {
  \partOneForm
  \rehearsal "Intro" "no percussion"
  \noteNamesAbove "part" << \introBass { s1*6 \break } >>
  \break
  \rehearsal "A" "×4 · drums: Chiftitelli |D-TT-TT-D-D-T---|"
  \noteNamesAbove "part" \aBass
  \repeat volta 2 {
    \rehearsal "B" "repeat: features on cue"
    \noteNamesAbove "part" \bBass
    \break
    \rehearsal "B'" ""
    \noteNamesAbove "part" \lines 2 \bBass
    \break
    \rehearsal "B''" ""
    \noteNamesAbove "part" << \bSecondBass { s1*4 \break } >>
    \alternative {
      \noteNamesAbove "part" \firstEndingBass
      \noteNamesAbove "part" \secondEndingBass
    }
  }
  \noteNamesAbove "part" \partOneEndBass
  \textEndMark \markup \italic "optional: taqsim"
  \break
  \partTwoForm
  \rehearsal "C" "drums start: double-time Maksum |DT-TD-T-|"
  \noteNamesAbove "part" \lines 2 \cBass
  \break
  \rehearsal "D" ""
  \noteNamesAbove "part" \lines 2 \dBass
  \break
  \rehearsal "Tag" "on cue, at the end of D"
  \noteNamesAbove "part" \tagBass
  \bar "|."
}
