\version "2.24.1"

bass = {
  \yaZarifForm
  \rehearsal "Verse" "octave as appropriate"
  \noteNamesAbove "part" \yaZarifVerseBass
  \break
  \interludeForm
  \noteNamesAbove "part" \lines 2 \interludeBass
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm
  \rehearsal "Intro" ""
  \noteNamesAbove "part" \delounaIntroBass
  \break
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \delounaVerseBass
  \break
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \delounaChorusBass
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \weinVerseBass
  \break
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \weinChorusBass
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
