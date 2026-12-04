\version "2.24.1"

highNote = \markup \italic "Features can be a singer."

high = {
  \yaZarifForm
  \rehearsal "Verse Melody" ""
  \fit \yaZarifVerseMelody
  \break
  \rehearsal "Verse Accompaniment" "when someone else is featured"
  \fit \yaZarifVerseAccompanimentOne
  \break
  \interludeForm
  \lines 2 \fit \interludeMelody
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm
  \rehearsal "Intro" ""
  \fit \delounaIntro
  \break
  \rehearsal "Verse Melody" ""
  \fit \delounaVerseMelody
  \break
  \rehearsal "Verse Accompaniment" "when someone else is featured"
  \fitLow \repeat volta 2 \repeat percent 2 \delounaVerseAccompaniment
  \break
  \rehearsal "Chorus" ""
  \fit \delounaChorus
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm
  \rehearsal "Verse Melody" ""
  \fit \weinVerseMelody
  \break
  \rehearsal "Chorus Melody" ""
  \fit \weinChorusMelody
  \break
  \rehearsal "Verse Accompaniment" "when someone else is featured"
  \fit \weinVerseAccompaniment
  \break
  \rehearsal "Chorus Accompaniment" ""
  \fit \weinChorusAccompaniment
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
