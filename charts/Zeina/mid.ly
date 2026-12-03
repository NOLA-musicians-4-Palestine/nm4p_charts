\version "2.24.1"

introMid = \relative d {
  \repeat volta 2 {
    d4-. ef-. c-. ef-. |
    r8 d-. r c-. r bf-. r a-. |
    d4-. ef-. c-. ef-. |
    d4-. r r2 |
    d4-. ef-. c-. ef-. |
    r8 d-. r c-. r bf-. r a-. |
    d4-. ef-. c-. ef-. |
    d4-. r r2 |
  }
}

aMid = \relative d {
  \repeat volta 4 {
    d4-. d-. d8-. d-. d4-. |
    d4-. d8-. d-. d4-. d8-. d-. |
    d4-. d-. d8-. d-. d4-. |
    d4-. d8-. d-. d4( c) |
  }
}

bMid = \relative ef {
  ef4 fs g2 |
  \acciaccatura fs8 g4. fs8 ef2 |
  r4 g g2 |
  \acciaccatura fs8 g4. fs8 ef fs ef4 |
  R1 |
  r4 fs8 g a4 a8 g |
  fs4 r r2 |
  r4 ef8 fs g a bf c |
  d4 r r2 |
  r4 fs,8 g a4 a8 g |
  fs4 r r2 |
  r4 ef8 fs g a bf c |
}

cMid = {
  \transpose c' c \cLine
  \relative ef {
    ef2 gf |
    g2 a |
    c,4 ef2 c4 |
  }
}

cEndingsMid = \transpose c' c \cEndings

dMid = {
  \repeat volta 2 {
    \relative d {
      d4 r fs ef |
      d4 r g fs |
      ef4 r a g |
      fs4 ef d c |
      d4 r fs ef |
    }
  }
  \alternative {
    { \relative d { d4 r g fs | ef4 r bf' g | a4 r r2 | } }
    { \relative d { d4 r fs g | a4 fs ef fs | d4 r r2 | } }
  }
}

eMid = {
  \repeat volta 2 {
    \relative d {
      r4. d8-. r4 d8-. r |
      r4. c8-. r4 c8-. r |
      r4. c8-. r4 c8-. r |
      r4. bf8-. r4 bf8-. r |
      r4. bf8-. r4 bf8-. r |
      r4. a8-. r4 a8-. r |
    }
  }
  \alternative {
    { \relative a, { r4. a8-. r4 a8-. r | r4. g8-. r4 g8-. r | } }
    { \relative a { a4 g fs ef | d4 ef8 fs ef d c4 | } }
  }
}

mid = {
  \zeinaForm
  \rehearsal "Intro" "×2 · 1st time no drums or tubas"
  \lines 2 \fit \introMid
  \break
  \rehearsal "A" "×4 · Accompaniment · drums: Baladi |DD-TD-T-|, heavy feeling"
  \fit \aMid
  \break
  \rehearsal "B" "Melody"
  \lines 3 \fit \bMid
  \break
  \rehearsal "C" "All"
  \fit << { \cMid \cEndingsMid } \cLineBreaks >>
  \break
  \rehearsal "D" "Melody · drums: Malfuf |D--T--T-|"
  \fit << \dMid \dLineBreaks >>
  \break
  \rehearsal "E" "Accompaniment"
  \fit << \eMid \eLineBreaks >>
  \ritToAMark
  \bar "|."
}
