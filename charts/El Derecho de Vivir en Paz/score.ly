\version "2.24.1"

highStaff = {
  \derechoForm
  \rehearsal "Intro" "2+ players: two groups alternate notes"
  \fit \repeat volta 2 {
    \introMelody
    \alternative { \introMelodyFirstEnding \introMelodySecondEnding }
  }
  \rehearsal "Verse" \segnoLabel
  \fit \repeat volta 2 {
    \verseMelody
    \alternative { \withPickup { R2. | } \versePickup \withPickup { R2. | } \chorusPickup }
  }
  \rehearsal "Chorus" ""
  \fit \chorusMelody
  \rehearsal "Vamp" ""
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
  \rehearsal "Verse" ""
  \fit \repeat volta 2 {
    \verseAccompanimentOne
    \alternative { \verseAccompanimentOneFirstEnding \withPickup { R2. | } \versePickup }
  }
  \rehearsal "Chorus" ""
  \fit \chorusAccompanimentOne
  \rehearsal "Vamp" ""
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
  \rehearsal "Verse" ""
  \fit \repeat volta 2 {
    \verseAccompanimentTwo
    \alternative { \verseAccompanimentTwoFirstEnding \withPickup { R2. | } \chorusPickupTwo }
  }
  \rehearsal "Chorus" ""
  \fit \chorusAccompanimentTwo
  \rehearsal "Vamp" ""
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
  \rehearsal "Verse" ""
  \repeat volta 2 {
    \verseBass
    \alternative { \verseBassEnding \verseBassEnding }
  }
  \rehearsal "Chorus" ""
  \chorusBass
  \rehearsal "Vamp" ""
  \vampBass
  \fineMark
  \verseBassLeadIn
  \dsMark
}

\stackedScore #`(("High" "treble" ,highStaff)
                 ("Mid 1" "treble" ,midOneStaff)
                 ("Mid 2" "treble" ,midTwoStaff)
                 ("Low" "bass" ,lowStaff))
