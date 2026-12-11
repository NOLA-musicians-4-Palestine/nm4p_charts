\version "2.24.1"

introMidOne = \fixed c' {
  r4 c'2~ |
  c'4 b2~ |
  b4 c'2~ |
  c'4 b2~ |
  b4 a2~ |
  a4 a2~ |
  a4 c'2~ |
}

introMidOneFirst = \fixed c' { c'4 c'2 | }

aMidOne = \fixed c' {
  r4 c2 |
  r4 d2 |
  r4 c2 |
  r4 d2 |
  r4 f2 |
  r4 f2 |
  r4 e2 |
}

aMidOneFirst = \fixed c' { r4 e2 | }

aMidOneSecond = \fixed c' { r4 a g | }

bMidOne = \fixed c' {
  g2. |
  gf2. |
  r4 g2 |
  r4 g4 f4 |
  g2. |
  g2. |
  r4 g2 |
  R2. |
}

cMidOne = \fixed c' {
  r4 c2 |
  r4 d2 |
  r4 c2 |
  r4 d2 |
  f2. |
  g2. |
  a2. |
  g2. |
  f2. |
  g2. |
  f2. |
  \fineMark
  R2. |
}

midOne = {
  \derechoForm
  \rehearsal "Intro" ""
  \fit \repeat volta 2 {
    \introMidOne
    \alternative { \introMidOneFirst { R2. | } }
  }
  \break
  \rehearsal "A" \segnoLabel
  \fit \repeat volta 2 {
    \aMidOne
    \alternative { \aMidOneFirst \aMidOneSecond }
  }
  \break
  \rehearsal "B" ""
  \fit \bMidOne
  \break
  \rehearsal "C" ""
  \fit \cMidOne
  \dsMark
}
