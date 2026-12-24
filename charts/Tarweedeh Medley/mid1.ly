\version "2.24.1"

midOne = {
  \shamaaliForm
  \rehearsal "Verse Accompaniment" ""
  \repeat volta 2 {
    \fit \shamaaliVerseAccompaniment
    \break
    \rehearsal "Verse Melody" ""
    \fit \shamaaliVerseMelody
  }
  \break
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentOne
  \yaTalaeenEndMark
  \break
  \rehearsal "Bridge" ""
  \fit << \yaTalaeenBridgeAccompanimentOne \yaTalaeenBridgeMarks >>
  \bar "|."
}
