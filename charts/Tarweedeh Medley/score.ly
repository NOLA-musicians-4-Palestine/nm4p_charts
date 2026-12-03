\version "2.24.1"

highStaff = {
  \shamaaliForm \shamaaliHighForm
  \rehearsal "Verse" "Melody"
  \fitHigh \unfoldRepeats \repeat volta 2 \shamaaliVerseMelody
  \rehearsal "Verse" "Accompaniment"
  \unfoldRepeats \repeat volta 2 \shamaaliVerseAccompaniment
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \yaTalaeenVerseMelody
  \yaTalaeenEndMark
  \rehearsal "Bridge" ""
  << \yaTalaeenBridgeMelody \yaTalaeenBridgeMarks >>
  \bar "|."
}

midOneStaff = {
  \shamaaliForm \shamaaliHighForm
  \rehearsal "Verse" "Accompaniment"
  \fit \unfoldRepeats \repeat volta 2 \shamaaliVerseAccompaniment
  \rehearsal "Verse" "Melody"
  \fit \unfoldRepeats \repeat volta 2 \shamaaliVerseMelody
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentOne
  \rehearsal "Bridge" ""
  \fit \yaTalaeenBridgeAccompanimentOne
  \bar "|."
}

midTwoStaff = {
  \shamaaliForm \shamaaliHighForm
  \rehearsal "Verse" ""
  \fit \unfoldRepeats << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentTwo
  \rehearsal "Bridge" ""
  \fit \yaTalaeenBridgeAccompanimentTwo
  \bar "|."
}

tenorStaff = {
  \shamaaliForm \shamaaliHighForm
  \rehearsal "Verse" ""
  \fit \unfoldRepeats << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
  \yaTalaeenForm
  \rehearsal "Verse" ""
  \fit \yaTalaeenVerseAccompanimentThree
  \rehearsal "Bridge" ""
  \fit \yaTalaeenBridgeAccompanimentOne
  \bar "|."
}

bassStaff = {
  \shamaaliForm \shamaaliHighForm
  \rehearsal "Verse" ""
  \unfoldRepeats << \shamaaliVerseBass { s1*4 \rehearsal "Verse" "" } >>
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
