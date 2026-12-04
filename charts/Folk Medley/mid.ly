\version "2.24.1"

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
