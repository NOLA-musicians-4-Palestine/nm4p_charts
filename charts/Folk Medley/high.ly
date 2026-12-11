\version "2.24.1"

yaZarifAccompanimentHigh = \relative d' {
  \repeat volta 2 {
    r8. d16 r8 d r8. d16 r8 d r4 f16 g ef d |
    r8. d16 r8 d r8. d16 r8 d r4 f16 g a bf |
    r8. g16 r8 g r8. g16 r8 g r4 f16 g ef d |
    r8. d16 r8 d r8. d16 r8 d r16 f g ef f d ef c |
  }
}

interludeMelody = \relative d' {
  \repeat volta 2 {
    d8 ef16 c d8 c |
    d8 ef16 c d8 c |
    d8 ef16 c d8 c |
  }
  \alternative {
    { d8 ef f16 g f ef | }
    { d8 ef f g16 a | }
  }
  g8. f16 g8 f |
  g8. f16 g8 f |
  g8. f16 g8 f |
  g8 a bf16 c bf a |
  g2 |
}

highNote = \markup \italic "Features can be a singer."

high = {
  \yaZarifForm
  \rehearsal "Melody" ""
  \fit \yaZarifMelody
  \break
  \rehearsal "Accompaniment" "when someone else is featured"
  \fit \yaZarifAccompanimentHigh
  \break
  \interludeForm
  \lines 2 \fit \interludeMelody
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm
  \rehearsal "Intro" ""
  \fit \delounaIntro
  \break
  \rehearsal "Chorus Melody" ""
  \fit \delounaChorus
  \break
  \rehearsal "Chorus Accompaniment" "when someone else is featured"
  \fitLow \repeat volta 2 \repeat percent 2 \delounaChorusAccompaniment
  \break
  \rehearsal "Verse" ""
  \fit \delounaVerse
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm
  \rehearsal "A Melody" ""
  \fit \weinMelodyA
  \break
  \rehearsal "B Melody" ""
  \fit \weinMelodyB
  \break
  \rehearsal "A Accompaniment" "when someone else is featured"
  \fit \weinAccompanimentA
  \break
  \rehearsal "B Accompaniment" ""
  \fit \weinAccompanimentB
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
