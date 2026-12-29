\version "2.24.1"

midOne = {
  \derechoForm
  \rehearsal "Intro" ""
  \fit \repeat volta 2 {
    \introAccompanimentOne
    \alternative { \introAccompanimentOneFirstEnding { R2. | } }
  }
  \break
  \rehearsal "Verse" \segnoLabel
  \fit \repeat volta 2 {
    \verseAccompanimentOne
    \alternative { \verseAccompanimentOneFirstEnding \withPickup { R2. | } \versePickup }
  }
  \break
  \rehearsal "Chorus" ""
  \fit \chorusAccompanimentOne
  \break
  \rehearsal "Vamp" ""
  \fit { \vampAccompanimentOne \fineMark R2. | }
  \dsMark
}
