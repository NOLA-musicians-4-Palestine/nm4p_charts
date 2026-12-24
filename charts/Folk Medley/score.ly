\version "2.24.1"

highStaff = {
  \yaZarifForm
  \rehearsal "Verse" "Melody"
  \fit \yaZarifVerseMelody
  \rehearsal "Verse" "Accompaniment"
  \fit \yaZarifVerseAccompanimentOne
  \interludeForm
  \fit \interludeMelody
  \textEndMark \markup \italic "then chants / drum break"
  \delounaForm
  \rehearsal "Intro" ""
  \fit \delounaIntro
  \rehearsal "Verse" "Melody"
  \fit \delounaVerseMelody
  \rehearsal "Verse" "Accompaniment"
  \fitLow \repeat volta 2 \repeat percent 2 \delounaVerseAccompaniment
  \rehearsal "Chorus" ""
  \fit \delounaChorus
  \textEndMark \markup \italic "then chants, or straight on"
  \weinForm
  \rehearsal "Verse" "Melody"
  \fit \weinVerseMelody
  \rehearsal "Chorus" "Melody"
  \fit \weinChorusMelody
  \rehearsal "Verse" "Accompaniment"
  \fit \weinVerseAccompaniment
  \rehearsal "Chorus" "Accompaniment"
  \fit \weinChorusAccompaniment
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}

midStaff = {
  \yaZarifForm
  \rehearsal "Verse" "Accompaniment"
  \fit \yaZarifVerseAccompanimentTwo
  \rehearsal "Verse" "Melody"
  \fit \yaZarifVerseMelody
  \interludeForm
  \fit \interludeAccompaniment
  \delounaForm
  \rehearsal "Intro" ""
  \fit \delounaIntro
  \rehearsal "Verse" "Accompaniment"
  \fit \repeat volta 2 \repeat percent 2 \delounaVerseAccompaniment
  \rehearsal "Verse" "Melody"
  \fit \delounaVerseMelody
  \rehearsal "Chorus" ""
  \fit \delounaChorus
  \weinForm
  \rehearsal "Verse" "Accompaniment"
  \fit \weinVerseAccompaniment
  \rehearsal "Chorus" "Accompaniment"
  \fit \weinChorusAccompaniment
  \rehearsal "Verse" "Melody"
  \fit \weinVerseMelody
  \rehearsal "Chorus" "Melody"
  \fit \weinChorusMelody
  \bar "|."
}

bassStaff = {
  \yaZarifForm
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \yaZarifVerseBass
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \yaZarifVerseBass
  \interludeForm
  \noteNamesAbove "part" \interludeBass
  \delounaForm
  \rehearsal "Intro" ""
  \noteNamesAbove "part" \delounaIntroBass
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \delounaVerseBass
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \delounaVerseBass
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \delounaChorusBass
  \weinForm
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \weinVerseBass
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \weinChorusBass
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \weinVerseBass
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \weinChorusBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
