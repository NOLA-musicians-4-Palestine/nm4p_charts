\version "2.24.1"

% A, bars 1 to 4 and 6 to 11 of the melody; bar 5 and the last bar change with the pass.
aMelodyStart = \relative c' {
  r4 g' g g |
  af8^\markup \override #'(baseline-skip . 0.8) \left-column { \italic "enter here when playing with vocals" \draw-line #'(0 . -2) } g f af g2 |
  r4 g af c |
  b4 af8 g f2 |
}

aMelodyEnd = {
  \relative c'' {
    g4 f8 ef g f ef d |
    c4 d8 ef f ef ef d |
    d8 c c b c d ef f |
    g4
  }
  \aMelodyRun
}

aEndingOn = { \aEndingCadence \relative c' { c8 d | } }

% Mid plays the lead back into A, so high's last beat rests.
aVocalsHigh = { R1 \aCounter \aEndingCadence r4 | }

aInstrumentalHigh = {
  \aMelodyStart
  \relative c'' { r4 af af g8 f | }
  \aMelodyEnd
  \aEndingOn
}

high = {
  \chalabiyaForm
  \rehearsal "Intro" "intro: no percussion · ending: percussion hits"
  \fit \introMelody
  \fineMark
  \break
  \rehearsal "Vamp" "drums: Malfuf |D--T--T-|"
  \vampRests
  \break
  \rehearsal "A Vocals" ""
  \fit << \aVocalsHigh \aLineBreaks >>
  \break
  \rehearsal "A Instrumental" ""
  \fit << \aInstrumentalHigh \aLineBreaks >>
  \aJumps
  \break
  \rehearsal "B" ""
  <<
    \fit { R1*4 \bAnswerEnd \bMelody }
    \bLineBreaks
  >>
  \textEndMark \markup \italic "to A Instrumental, once"
}
