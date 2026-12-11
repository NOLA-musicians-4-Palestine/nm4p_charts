\version "2.24.1"

highStaff = {
  \derechoForm
  \rehearsal "Intro" "2+ players: two groups alternate notes"
  \fit \repeat volta 2 {
    \introMelody
    \alternative { \introMelodyFirstEnding \introMelodySecondEnding }
  }
  \rehearsal "A" \segnoLabel
  \fit \repeat volta 2 {
    \verseMelody
    \alternative { \withPickup { R2. | } \versePickup \withPickup { R2. | } \chorusPickup }
  }
  \rehearsal "B" "Chorus"
  \fit \chorusMelody
  \rehearsal "C" "Vamp"
  \fit { \vampMelody \fineMark \withPickup { R2. | } \versePickup }
  \dsMark
}

midOneStaff = {
  \derechoForm
  \rehearsal "Intro" ""
  \fit \repeat volta 2 {
    \introAccompanimentOne
    \alternative { \introAccompanimentOneFirstEnding { R2. | } }
  }
  \rehearsal "A" ""
  \fit \repeat volta 2 {
    \verseAccompanimentOne
    \alternative { \verseAccompanimentOneFirstEnding \withPickup { R2. | } \versePickup }
  }
  \rehearsal "B" ""
  \fit \chorusAccompanimentOne
  \rehearsal "C" ""
  \fit { \vampAccompanimentOne \fineMark R2. | }
  \dsMark
}

midTwoStaff = {
  \derechoForm
  \rehearsal "Intro" ""
  \fit \repeat volta 2 {
    \introAccompanimentTwo
    \alternative { \introAccompanimentTwoFirstEnding { R2. | } }
  }
  \rehearsal "A" ""
  \fit \repeat volta 2 {
    \verseAccompanimentTwo
    \alternative { \verseAccompanimentTwoFirstEnding \withPickup { R2. | } \chorusPickupTwo }
  }
  \rehearsal "B" ""
  \fit \chorusAccompanimentTwo
  \rehearsal "C" ""
  \fit { \vampAccompanimentTwo \fineMark R2. | }
  \dsMark
}

lowStaff = {
  \derechoForm
  \rehearsal "Intro" ""
  \repeat volta 2 {
    \introBass
    \alternative { \introBassEnding \introBassEnding }
  }
  \rehearsal "A" ""
  \repeat volta 2 {
    \verseBass
    \alternative { \verseBassEnding \verseBassEnding }
  }
  \rehearsal "B" ""
  \chorusBass
  \rehearsal "C" ""
  \vampBass
  \fineMark
  \verseBassLeadIn
  \dsMark
}

\stackedScore #`(("High" "treble" ,highStaff)
                 ("Mid 1" "treble" ,midOneStaff)
                 ("Mid 2" "treble" ,midTwoStaff)
                 ("Low" "bass" ,lowStaff))
