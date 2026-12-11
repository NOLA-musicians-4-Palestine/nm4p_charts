\version "2.24.1"

introMidTwo = \fixed c' {
  r4. a4.~ |
  a4. g4.~ |
  g4. a4.~ |
  a4. g4.~ |
  g4. bf4.~ |
  bf4. bf4.~ |
  bf4. a4.~ |
}

introMidTwoFirst = \fixed c' { a4. a4. | }

aMidTwo = \fixed c' {
  r4 a2 |
  r4 b2 |
  r4 a2 |
  r4 b2 |
  r4 a2 |
  r4 g2 |
  r4 g2 |
}

aMidTwoFirst = \fixed c' { r4 c'2 | }

aMidTwoSecond = \fixed c' { r4 c' d' | }

bMidTwo = \fixed c' {
  ef'2. |
  ef'2. |
  r4 d'2 |
  r4 d'2 |
  cs'2. |
  cs'2. |
  r4 c'2 |
  R2. |
}

cMidTwo = \fixed c' {
  r4 a2 |
  r4 b2 |
  r4 a2 |
  r4 b2 |
  a2. |
  b2. |
  c'2. |
  b2. |
  a2. |
  b2. |
  a2. |
  \fineMark
  R2. |
}

midTwo = {
  \derechoForm
  \rehearsal "Intro" ""
  \fit \repeat volta 2 {
    \introMidTwo
    \alternative { \introMidTwoFirst { R2. | } }
  }
  \break
  \rehearsal "A" \segnoLabel
  \fit \repeat volta 2 {
    \aMidTwo
    \alternative { \aMidTwoFirst \aMidTwoSecond }
  }
  \break
  \rehearsal "B" ""
  \fit \bMidTwo
  \break
  \rehearsal "C" ""
  \fit \cMidTwo
  \dsMark
}
