\version "2.24.1"

high = {
  \shamaaliForm
  \rehearsal "Verse Melody" ""
  \repeat volta 2 {
    \fitHigh \shamaaliVerseMelody
    \break
    \rehearsal "Verse Accompaniment" ""
    \shamaaliVerseAccompaniment
  }
  \break
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \yaTalaeenVerseMelody
  \yaTalaeenEndMark
  \break
  \rehearsal "Bridge" ""
  << \yaTalaeenBridgeMelody \yaTalaeenBridgeMarks >>
  \bar "|."
}
