\version "2.24.1"

high = {
  \derechoForm
  \rehearsal "Intro" \markup \column {
    "with 2+ players: split into two groups and play every other note,"
    "holding over the other group · group 1"
  }
  \fit \repeat volta 2 {
    \introMelodyGroupOne
    \alternative { \introMelodyGroupOneFirstEnding \introMelodySecondEnding }
  }
  \break
  \rehearsal "" "group 2"
  \fit \repeat volta 2 {
    \introMelodyGroupTwo
    \alternative { \introMelodyGroupTwoFirstEnding \introMelodySecondEnding }
  }
  \break
  \rehearsal "" "easy: held notes"
  \fit \repeat volta 2 {
    \introMelodyHeld
    \alternative { \introMelodyHeldFirstEnding \introMelodySecondEnding }
  }
  \break
  \rehearsal "A" \segnoLabel
  \fit \repeat volta 2 {
    \verseMelody
    \alternative { \withPickup { R2. | } \versePickup \withPickup { R2. | } \chorusPickup }
  }
  \break
  \rehearsal "B" "Chorus"
  \fit \chorusMelody
  \break
  \rehearsal "C" "Vamp"
  \fit { \vampMelody \fineMark \withPickup { R2. | } \versePickup }
  \dsMark
}
