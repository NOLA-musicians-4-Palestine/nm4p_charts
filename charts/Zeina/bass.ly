\version "2.24.1"

introBass = \relative d {
  \repeat volta 2 {
    \repeat percent 7 { d2 r | }
    d4 g d r |
  }
}

aBass = \relative d, {
  \repeat volta 4 {
    \repeat percent 2 {
      d4 d' r d |
      d,4 r d' r |
    }
  }
}

bBass = \relative d, {
  d4 g r g |
  d2 g |
  d4 g2 g4 |
  d2 g |
  d4 d'2 d4 |
  d,2 d' |
  d,4 d'2 d4 |
  c,2 c' |
  d,4 d'2 d4 |
  d,2 d' |
  d,4 d'2 d4 |
  c,2 c' |
}

cBass = \relative d, {
  d4 d'2 d4 |
  d,2 d' |
  d,4 d'2 d4 |
  c,2 c' |
  ef,2 fs |
  g2 a |
  c,4 c'2 c,4 |
  \toAMark
  d2 d' |
  \onCueMark
  d,4-^ r r2 |
  \endBracketsMark
}

dBass = {
  \repeat volta 2 {
    \relative d, { d1 | d1 | ef1 | ef1 | d1 | }
  }
  \alternative {
    { \relative d, { d1 | ef1 | d1 | } }
    { \relative d, { d1 | c1 | d1 | } }
  }
}

eBass = {
  \repeat volta 2 {
    \relative d { d2 d | c2 c | c2 c | bf2 bf | bf2 bf | a2 a | }
  }
  \alternative {
    { \relative a, { a2 a | g2 d | } }
    { \relative a, { a4 g fs ef | d4 r r2 | } }
  }
}

bass = {
  \zeinaForm
  \rehearsal "Intro" "×2 · 2nd time only"
  \lines 2 \introBass
  \break
  \rehearsal "A" "×4 · drums: Baladi |DD-TD-T-|, heavy feeling"
  \aBass
  \break
  \rehearsal "B" ""
  \lines 3 \bBass
  \break
  \rehearsal "C" ""
  << \cBass \cLineBreaks >>
  \break
  \rehearsal "D" "drums: Malfuf |D--T--T-|"
  << \dBass \dLineBreaks >>
  \break
  \rehearsal "E" ""
  << \eBass \eLineBreaks >>
  \ritToAMark
  \bar "|."
}
