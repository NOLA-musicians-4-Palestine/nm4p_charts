\version "2.24.1"

aEndingBack = { \aEndingCadence \relative c'' { g8 ef | } }

% Mid's A opens on the note its last beat leads back to.
aMidStart = \fixed c' { \parenthesize c4 r2. | }

% B's first six bars are sung; the mids answer a quarter note behind.
bMidAnswer = {
  \relative c' {
    r4 ef2. |
    b8 c d2. |
    c8 d ef2. |
    d8 ef f2. |
  }
  \bAnswerEnd
}

mid = {
  \chalabiyaForm
  \rehearsal "Intro" "intro: no percussion · ending: percussion hits"
  \fit \introMelody
  \fineMark
  \break
  \rehearsal "Vamp" "drums: Malfuf |D--T--T-|"
  \vampRests
  \break
  \rehearsal "A" ""
  \partOnly \fit << { \aMidStart \aCounter \aEndingBack } \aLineBreaks >>
  \scoreOnly \fit { R1 \aCounter \aEndingBack \aMidStart R1*11 }
  \aJumps
  \break
  \rehearsal "B" "bars 1–6: answer the vocals · then melody"
  <<
    \fit { \bMidAnswer \bMelody }
    \bLineBreaks
  >>
  \bJump
}
