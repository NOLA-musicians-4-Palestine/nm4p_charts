\version "2.24.1"

% Intro bars 1 to 7, then its two endings.
introHigh = \fixed c' {
  r8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 e8~ e4 e4~ |
}

introHighFirst = \fixed c' { e8 e8~ e4 e4 | }

introHighSecond = \fixed c' { r4 a,4 g,4 | }

% A bars 1 to 7, then its two endings: the first goes back to A, the second on to B.
aHigh = \fixed c' {
  f2 d4~ |
  d4 f g |
  a2. |
  r2 f4 |
  d'2 d'4 |
  d'4 c' bf |
  c'2. |
}

aHighFirst = \fixed c' { r4 a g | }

aHighSecond = \fixed c' { r4 a bf | }

bHigh = \fixed c' {
  c'2 c'4 |
  c'4 bf4. a8 |
  bf2. |
  r4 g a |
  bf2 bf4 |
  bf4 a4. g8 |
  a2. |
  r4 a g |
}

% C up to the Fine, then the bar into the D.S.
cHigh = \fixed c' {
  f2 d4~ |
  d4 f g |
  a2. |
  g2. |
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2. |
  \fineMark
  r4 a g |
}

high = {
  \derechoForm
  \rehearsal "Intro" "2+ players: two groups alternate notes, each holding to its next turn"
  \fit \repeat volta 2 {
    \introHigh
    \alternative { \introHighFirst \introHighSecond }
  }
  \break
  \rehearsal "A" \segnoLabel
  \fit \repeat volta 2 {
    \aHigh
    \alternative { \aHighFirst \aHighSecond }
  }
  \break
  \rehearsal "B" ""
  \fit \bHigh
  \break
  \rehearsal "C" ""
  \fit \cHigh
  \dsMark
}
