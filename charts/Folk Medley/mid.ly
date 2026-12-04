\version "2.24.1"

midNote = \markup \italic "Features can be a singer."

mid = {
  \yaZarifForm \yaZarifMidStage
  \rehearsal "Verse Accompaniment" ""
  \fit \yaZarifVerseAccompanimentTwo
  \break
  \rehearsal "Verse Melody" "when featured"
  \fit \yaZarifVerseMelody
  \break
  \interludeForm
  \lines 2 \fit \interludeAccompaniment
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm \delounaMidStage
  \rehearsal "Intro" ""
  \fit \delounaIntro
  \break
  \dabkeTwo
  \rehearsal "Verse Accompaniment" ""
  \fit \repeat volta 2 \repeat percent 2 \delounaVerseAccompaniment
  \break
  \rehearsal "Verse Melody" "when featured"
  \fit \delounaVerseMelody
  \break
  \rehearsal "Chorus" ""
  \fit \delounaChorus
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm \weinMidStage
  \rehearsal "Verse Accompaniment" ""
  \fit \weinVerseAccompaniment
  \break
  \rehearsal "Chorus Accompaniment" ""
  \fit \weinChorusAccompaniment
  \break
  \rehearsal "Verse Melody" "when featured"
  \fit \weinVerseMelody
  \break
  \rehearsal "Chorus Melody" ""
  \fit \weinChorusMelody
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
