\version "2.24.1"

vampBass = \fixed c { \repeat unfold 3 { c,4. g,4. c,4 | } }

% Malfuf |D--T--T-| on the chord roots and fifths.
aBass = \fixed c {
  c,4. g,4. c,4 | c,4. g,4. c,4 | c,4. g,4. c,4 | c,4. g,4. c,4 |
  d,4. af,4. d,4 | g,4. d4. g,4 | c,4. g,4. d,4 | g,4. d4. c,4 |
  d,4. af,4. d,4 | g,4. d4. g,4 | c,4. g,4. d,4 | g,4. d4. c,4 |
}

bBass = \fixed c {
  af,4. ef4. af,4 | g,4. d4. g,4 | c,4. g,4. c,4 | d,4. af,4. d,4 |
  f,4. c4. f,4 | c,4. g,4. c,4 | d,4. af,4. d,4 | g,4. d4. g,4 |
  f,4. c4. f,4 | c,4. g,4. c,4 | d,4. af,4. d,4 | g,4. d4. g,4 |
}

bass = {
  \chalabiyaForm
  \rehearsal "Intro" "intro: no percussion · ending: percussion hits"
  \transpose c c, \introMelody
  \fineMark
  \break
  \rehearsal "Vamp" "drums: Malfuf |D--T--T-|"
  \vampBass
  \break
  \rehearsal "A" ""
  \partOnly << \aBass \aLineBreaks >>
  \scoreOnly \repeat unfold 2 \aBass
  \aJumps
  \break
  \rehearsal "B" ""
  << \bBass \bLineBreaks >>
  \bJump
}
