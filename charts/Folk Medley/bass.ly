\version "2.24.1"

delounaBassIntro = \relative d, {
  \repeat volta 2 {
    \repeat percent 2 { d2~ d4. c'8 d4 d | }
  }
}

delounaBassChorus = \relative d, {
  \repeat volta 2 {
    d4. d8 d4. d8 d4. d8 |
    c4. c8 c4. c8 d4. c8 |
  }
}

delounaBassVerse = \relative d, {
  \repeat volta 2 {
    d4. c8 d4. d8 f4 g |
    d4. c8 d4. d8 c4 d |
  }
}

weinBassA = \relative d, {
  \repeat volta 2 {
    \repeat percent 4 { d8. d'8 r16 d8 | }
    g,8. g'8 r16 g8 |
    f,4 ef |
  }
  \alternative {
    { d8. d'8 r16 d8 | }
    { d,8. d'8 r16 d8 | }
  }
}

weinBassB = \relative g, {
  \repeat volta 2 {
    \repeat percent 5 { g8. g'8 r16 g8 | }
    f,4 ef |
    d8. d'8 r16 d8 |
  }
}

yaZarifBass = \relative d, {
  \repeat volta 2 {
    d8. d'16~ d4 d,8. d'16~ d4 c d |
    d,8. d'16~ d4 d,8. d'16~ d4 c d |
    g,8. g'16~ g4 g,8. g'16~ g4 f ef |
    d,8. d'16~ d4 d,8. d'16~ d4 c d |
  }
}

interludeBass = \relative d, {
  \repeat volta 2 {
    \repeat percent 3 { d4 d | }
  }
  \alternative {
    { d4 c8 ef | }
    { d4 d8 f | }
  }
  \repeat percent 4 { g4 g | }
  g2 |
}

bass = {
  \yaZarifForm
  \rehearsal "A" "octave as appropriate"
  \noteNamesAbove "part" \yaZarifBass
  \scoreOnly \noteNamesAbove "part" \yaZarifBass
  \break
  \interludeForm
  \noteNamesAbove "part" \lines 2 \interludeBass
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm
  \rehearsal "Intro" ""
  \noteNamesAbove "part" \delounaBassIntro
  \break
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \delounaBassChorus
  \scoreOnly \noteNamesAbove "part" \delounaBassChorus
  \break
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \delounaBassVerse
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm
  \rehearsal "A" ""
  \noteNamesAbove "part" \weinBassA
  \break
  \rehearsal "B" ""
  \noteNamesAbove "part" \weinBassB
  \scoreOnly \noteNamesAbove "part" { \weinBassA \weinBassB }
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
