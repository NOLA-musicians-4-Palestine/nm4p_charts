\version "2.24.1"

high = {
  \derechoFormWith \markuplist {
    "Intro with 2+ players: split into two groups and play every other note, holding over the other group"
  }
  \rehearsal "Intro" "group 1"
  \fit \repeat volta 2 {
    \introMelodyGroupOne
    \alternative { \introMelodyGroupOneFirstEnding \introMelodySecondEnding }
  }
  \break
  \rehearsal "Intro" "group 2"
  \fit \repeat volta 2 {
    \introMelodyGroupTwo
    \alternative { \introMelodyGroupTwoFirstEnding \introMelodySecondEnding }
  }
  \break
  \rehearsal "Intro" "easy: held notes"
  \fit \repeat volta 2 {
    \introMelodyHeld
    \alternative { \introMelodyHeldFirstEnding \introMelodySecondEnding }
  }
  \break
  \rehearsal "Verse" \segnoLabel
  \fit \repeat volta 2 {
    \verseMelody
    \alternative { \withPickup { R2. | } \versePickup \withPickup { R2. | } \chorusPickup }
  }
  \break
  \rehearsal "Chorus" ""
  \fit \chorusMelody
  \break
  \rehearsal "Vamp" ""
  \fit { \vampMelody \fineMark \withPickup { R2. | } \versePickup }
  \dsMark
}
