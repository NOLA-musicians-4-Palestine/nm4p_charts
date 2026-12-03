\version "2.24.1"

midOne = {
  \shamaaliForm \shamaaliMidForm
  \rehearsal "Verse Accompaniment" ""
  \repeat volta 2 \fit \shamaaliVerseAccompaniment
  \break
  \rehearsal "Verse Melody" ""
  \repeat volta 2 \fit \shamaaliVerseMelody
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
