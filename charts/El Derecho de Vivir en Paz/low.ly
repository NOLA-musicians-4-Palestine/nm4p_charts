\version "2.24.1"

introLow = \fixed c {
  f,2 c4 |
  f,2 d4 |
  f,2 c4 |
  f,2 d4 |
  bf,2 f,4 |
  bf,2 f,4 |
  c2 f,4 |
}

introLowEnding = \fixed c { c2 c4 | }

aLow = \fixed c {
  f,2. |
  g,2. |
  f,2. |
  g,2. |
  bf,2. |
  bf,2. |
  a,2. |
}

aLowEnding = \fixed c { a,2. | }

bLow = \fixed c {
  c2. |
  c2. |
  bf,2. |
  g,2 f,4 |
  e,2. |
  e,2. |
  f,2. |
  R2. |
}

cLow = \fixed c {
  f,2. |
  g,2. |
  f,2. |
  g,2. |
  d,2.~ |
  d,2.~ |
  d,2. |
  r4 a, c |
  d2.~ |
  d2.~ |
  d2. |
  \fineMark
  c,4 d, e, |
}

low = {
  \derechoForm
  \rehearsal "Intro" ""
  \repeat volta 2 {
    \introLow
    \alternative { \introLowEnding \introLowEnding }
  }
  \break
  \rehearsal "A" \segnoLabel
  \repeat volta 2 {
    \aLow
    \alternative { \aLowEnding \aLowEnding }
  }
  \break
  \rehearsal "B" ""
  \bLow
  \break
  \rehearsal "C" ""
  \cLow
  \dsMark
}
