\version "2.24.1"

introBass = \relative g, {
  \repeat percent 4 { g8 bf a r bf r r4 | }
}

bassA = \relative cs, {
  \repeat volta 2 {
    cs4 r8 e e4 r |
    f4 r8 e d4 r |
    bf4 r8 d d4 r |
    e4 r8 d cs4 r |
  }
}

bassB = \relative e, {
  \repeat percent 2 {
    e8 f g r g f e r |
    d8 e f r f e d r |
  }
}

bassLineC = \relative cs, {
  cs4 r g' r |
  cs,4 r a r |
}

bassC = \repeat volta 2 {
  \repeat percent 2 \bassLineC
}

vocalsBassA = \relative a,, {
  \repeat percent 4 {
    a4 r bf r |
    cs4 r a r |
  }
}

vocalsBassB = \relative d, {
  \repeat volta 2 {
    d4 r e d |
    f4 r cs r |
    cs4 r d cs |
    e4 r bf r |
  }
}

vocalsBassC = \relative bf,, {
  bf4 cs d e |
  f4 g f d |
  a'4 g e cs |
  a4 bf d bf |
}

endingBass = \relative a,, {
  a4 r r2 |
}

bass = {
  \bahlamForm
  \rehearsal "Intro" "once only; drums hit on 1 and 4"
  \introBass
  \break
  \maksoumMark
  \rehearsal "A" "2x"
  \partOnly {
    \bassA
    \break
    \bassB
    \break
    \bassC
  }
  \scoreOnly {
    \unfoldRepeats \bassA \bassB \bassC
    \unfoldRepeats \bassA \bassB \bassC
  }
  \break
  \rehearsal "B" "check dynamics: vocals"
  \vocalsBassA
  \break
  \partOnly \vocalsBassB
  \scoreOnly \unfoldRepeats \vocalsBassB
  \break
  \vocalsBassC
  \break
  \partOnly {
    \rehearsal "" "every time: before Chiftitelli and at the end"
    \endingBass
  }
  \scoreOnly {
    \toChiftitelliMark
    \endingBass
    \lastTimeMark
    \endingBass
    \endBracketsMark
  }
  \bar "|."
}
