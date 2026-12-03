\version "2.24.1"

highStaff = {
  \shamaaliForm
  \repeat volta 2 {
    \rehearsal "Verse" "Melody"
    \fitHigh \shamaaliVerseMelody
    \rehearsal "Verse" "Accompaniment"
    \shamaaliVerseAccompaniment
  }
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \yaTalaeenVerseMelody
  \yaTalaeenEndMark
  \rehearsal "Bridge" ""
  << \yaTalaeenBridgeMelody \yaTalaeenBridgeMarks >>
  \bar "|."
}

midOneStaff = {
  \shamaaliForm
  \repeat volta 2 {
    \rehearsal "Verse" "Accompaniment"
    \fit \shamaaliVerseAccompaniment
    \rehearsal "Verse" "Melody"
    \fit \shamaaliVerseMelody
  }
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentOne
  \rehearsal "Bridge" ""
  \fit \yaTalaeenBridgeAccompanimentOne
  \bar "|."
}

midTwoStaff = {
  \shamaaliForm
  \rehearsal "Verse" ""
  \fit << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentTwo
  \rehearsal "Bridge" ""
  \fit \yaTalaeenBridgeAccompanimentTwo
  \bar "|."
}

tenorStaff = {
  \shamaaliForm
  \rehearsal "Verse" ""
  \fit << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentThree
  \rehearsal "Bridge" ""
  \fit \yaTalaeenBridgeAccompanimentOne
  \bar "|."
}

bassStaff = {
  \shamaaliForm
  \rehearsal "Verse" ""
  << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \yaTalaeenVerseBass
  \rehearsal "Bridge" ""
  \yaTalaeenBridgeBass
  \bar "|."
}

\stackedScore #`(("Fl./Tpt." "treble" ,highStaff)
                 ("Mid 1/Alto" "treble" ,midOneStaff)
                 ("Mid 2" "treble" ,midTwoStaff)
                 ("Tenor" "treble" ,tenorStaff)
                 ("Tuba" "bass" ,bassStaff))
