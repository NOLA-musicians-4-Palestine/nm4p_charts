\version "2.24.1"

midTwo = {
  \derechoForm
  \rehearsal "Intro" ""
  \fit \repeat volta 2 {
    \introAccompanimentTwo
    \alternative { \introAccompanimentTwoFirstEnding { R2. | } }
  }
  \break
  \rehearsal "Verse" \segnoLabel
  \fit \repeat volta 2 {
    \verseAccompanimentTwo
    \alternative { \verseAccompanimentTwoFirstEnding \withPickup { R2. | } \chorusPickupTwo }
  }
  \break
  \rehearsal "Chorus" ""
  \fit \chorusAccompanimentTwo
  \break
  \rehearsal "Vamp" ""
  \fit { \vampAccompanimentTwo \fineMark R2. | }
  \dsMark
}
