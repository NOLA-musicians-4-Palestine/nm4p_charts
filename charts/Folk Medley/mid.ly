\version "2.24.1"

yaZarifAccompanimentLow = \relative d {
  \repeat volta 2 {
    r8. d16 r8 d r8. d16 r8 d c4 d |
    r8. d16 r8 d r8. d16 r8 d c4 d8 ef16 f |
    g2 r8. g16 r8 g f4 ef8 c |
    d2 r8. d16 r8 d c4 d |
  }
}

interludeAccompaniment = \relative d' {
  \repeat volta 2 {
    d8 r4 c8 |
    d8 r4 c8 |
    d8 r4 c8 |
  }
  \alternative {
    { d8 r c ef | }
    { d8 r4 f,8 | }
  }
  g8 r4 f8 |
  g8 r4 f8 |
  g8 r4 f8 |
  g8 r f a |
  g2 |
}

midNote = \markup \italic "Features can be a singer."

mid = {
  \yaZarifForm
  \rehearsal "Accompaniment" ""
  \fit \yaZarifAccompanimentLow
  \break
  \rehearsal "Melody" "when featured"
  \fit \yaZarifMelody
  \break
  \interludeForm
  \lines 2 \fit \interludeAccompaniment
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm
  \rehearsal "Intro" ""
  \fit \delounaIntro
  \break
  \rehearsal "Chorus Accompaniment" ""
  \fit \repeat volta 2 \repeat percent 2 \delounaChorusAccompaniment
  \break
  \rehearsal "Chorus Melody" "when featured"
  \fit \delounaChorus
  \break
  \rehearsal "Verse" ""
  \fit \delounaVerse
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm
  \rehearsal "A Accompaniment" ""
  \fit \weinAccompanimentA
  \break
  \rehearsal "B Accompaniment" ""
  \fit \weinAccompanimentB
  \break
  \rehearsal "A Melody" "when featured"
  \fit \weinMelodyA
  \break
  \rehearsal "B Melody" ""
  \fit \weinMelodyB
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
