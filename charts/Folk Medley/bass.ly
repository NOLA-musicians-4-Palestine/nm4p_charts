\version "2.24.1"

bass = {
  \yaZarifForm
  \rehearsal "A" "octave as appropriate"
  \noteNamesAbove "part" \yaZarifBass
  \scoreOnly \noteNamesAbove "part" \yaZarifBass
  \break
  \interludeForm
  \noteNamesAbove "part" \lines 2 \interludeBass
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm
  \rehearsal "Intro" ""
  \noteNamesAbove "part" \delounaBassIntro
  \break
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \delounaBassChorus
  \scoreOnly \noteNamesAbove "part" \delounaBassChorus
  \break
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \delounaBassVerse
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm
  \rehearsal "A" ""
  \noteNamesAbove "part" \weinBassA
  \break
  \rehearsal "B" ""
  \noteNamesAbove "part" \weinBassB
  \scoreOnly \noteNamesAbove "part" { \weinBassA \weinBassB }
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
