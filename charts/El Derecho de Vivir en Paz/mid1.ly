\version "2.24.1"

midOne = {
  \derechoForm
  \rehearsal "Intro" ""
  \fit \repeat volta 2 {
    \introAccompanimentOne
    \alternative { \introAccompanimentOneFirstEnding { R2. | } }
  }
  \break
  \rehearsal "A" \segnoLabel
  \fit \repeat volta 2 {
    \verseAccompanimentOne
    \alternative { \verseAccompanimentOneFirstEnding \withPickup { R2. | } \versePickup }
  }
  \break
  \rehearsal "B" "Chorus"
  \fit \chorusAccompanimentOne
  \break
  \rehearsal "C" "Vamp"
  \fit { \vampAccompanimentOne \fineMark R2. | }
  \dsMark
}
