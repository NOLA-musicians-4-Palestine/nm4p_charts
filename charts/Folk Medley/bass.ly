\version "2.24.1"

bass = {
  \yaZarifForm \yaZarifStage
  \rehearsal "Verse" "octave as appropriate"
  \noteNamesAbove "part" \yaZarifVerseBass
  \break
  \interludeForm
  \noteNamesAbove "part" \lines 2 \interludeBass
  \textEndMark \markup \italic "then chants / drum break"
  \break
  \delounaForm \delounaStage
  \rehearsal "Intro" ""
  \noteNamesAbove "part" \delounaIntroBass
  \break
  \dabkeTwo
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \delounaVerseBass
  \break
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \delounaChorusBass
  \textEndMark \markup \italic "then chants, or straight on"
  \break
  \weinForm \weinStage
  \rehearsal "Verse" ""
  \noteNamesAbove "part" \weinVerseBass
  \break
  \rehearsal "Chorus" ""
  \noteNamesAbove "part" \weinChorusBass
  \textEndMark \markup \italic "ending: slight slow down"
  \bar "|."
}
