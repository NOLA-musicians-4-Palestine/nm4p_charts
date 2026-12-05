\version "2.24.1"

% The Chiftitelli rhythm.
aMid = \relative d {
  \repeat volta 4 {
    d4-. g8-. g4-. g8-. g4-. |
    d4-. d-. g-. r |
  }
}

% The mids' closing lick of B and B'.
bLick = \relative d {
  d8 f e4 c8 ef |
  d4 r8 c f ef g ef |
}

bMid = \relative g {
  \repeat unfold 3 {
    r4 g8-. g4-. g8-. g4-. |
    g,4-. g'-. g-. r |
  }
  r4 \bLick
}

bPrimeMid = \relative g {
  r4 g8-. g4-. g8-. g4-. |
  g,4-. g'-. g8-. f-. g-. af-. |
  r4 g8-. g4-. g8-. g4-. |
  g,4-. g'-. g8-. d-. ef-. f-. |
  r4 g8-. g4-. g8-. g4-. |
  g,4-. g'-. g-. r |
  r4 \bLick
}

bSecondMid = \relative d {
  d4 ef ef d8 d~ |
  d8 d ef4 ef r |
  c4 d d c8 c~ |
  c8 c d4 d r |
  bf4 c c bf8 d~ |
  d8 c4 d8 bf4 af |
}

firstEndingMid = \relative g, {
  g4 d''8 f e4 c8 ef |
  d4 r8 c f ef g ef |
}

secondEndingMid = \relative g {
  \time 3/4
  \repeat volta 4 { g4.^\markup \italic "×4, rit." bf8 af c | }
}

partOneEndMid = { g2.\fermata | }

cMid = \relative d {
  \repeat volta 2 {
    r8 <d g> r <d g> r4 <d g> |
    r8 <d g> r <d g> r4 <d g> |
    af'4 bf r r |
    r8 <d, g> r <d g> r4 <d g> |
    r8 <c f> r <c f> r4 <c f> |
    r8 <c f> r <c f> r4 <c f> |
    f4 af r2 |
    ef4 f g r |
  }
}

dMid = \relative d {
  d8 ef d ef d4 ef |
  R1 |
  c8 d c d c4 d |
  R1 |
  bf8 c bf c bf4 c |
  R1 |
  r4 d'8 c r4 c8 bf |
  r4 bf8 af r4 af8 g |
  g8 af bf4 r2 |
  R1 |
  r4 d8 c r4 c8 bf |
  r4 bf8 af r4 af8 g |
}

tagMid = \relative g {
  \repeat volta 3 {
    g8 af bf4 r2 |
    R1 |
  }
  g8 af bf4 r2 |
}

mid = {
  \partOneForm
  \rehearsal "Intro" "no percussion"
  \fit << { \transpose c c, \introMelody R1 } { s1*6 \break } >>
  \break
  \rehearsal "A" "×4 · drums: Chiftitelli |D-TT-TT-D-D-T---|"
  \fit \aMid
  \repeat volta 2 {
    \rehearsal "B" "trumpets have melody · repeat: features, else backgrounds"
    \fit \bMid
    \break
    \rehearsal "B'" "saxes have melody · fills with the trumpets"
    \lines 2 \fit \bPrimeMid
    \break
    \rehearsal "B''" "melody"
    \fit << \bSecondMid { s1*4 \break } >>
    \alternative {
      \fit \firstEndingMid
      \fit \secondEndingMid
    }
  }
  \fit \partOneEndMid
  \textEndMark \markup \italic "optional: taqsim"
  \break
  \partTwoForm
  \rehearsal "C" "drums start: double-time Maksum |DT-TD-T-|"
  \lines 2 \fit \cMid
  \break
  \rehearsal "D" ""
  \lines 2 \fit \dMid
  \break
  \rehearsal "Tag" "on cue, at the end of D"
  \fit \tagMid
  \bar "|."
}
