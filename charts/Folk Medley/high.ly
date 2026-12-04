\version "2.24.1"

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
  \fitDown \repeat volta 2 \repeat percent 2 \delounaChorusAccompaniment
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
