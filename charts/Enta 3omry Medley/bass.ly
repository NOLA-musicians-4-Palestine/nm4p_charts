\version "2.24.1"

bass = {
  \partOneForm
  \rehearsal "Intro" "no percussion"
  \noteNamesAbove "part" << \introBass { s1*6 \break } >>
  \break
  \rehearsal "A" ""
  \chiftitelliOne
  \noteNamesAbove "part" \aBass
  \break
  \rehearsal "B" ""
  \noteNamesAbove "part" \repeat volta 2 { \bBass \bBassTurn }
  \break
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \noteNamesAbove "part" \transpose c c,, \partOneEnding
  \textEndMark \markup \italic "optional: taqsim"
  \break
  \partTwoForm
  \rehearsal "C" "double-time"
  \maksum
  \noteNamesAbove "part" \lines 2 \cBass
  \break
  \rehearsal "D" ""
  \noteNamesAbove "part" \lines 2 \dBass
  \break
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \noteNamesAbove "part" \partTwoEndingBass
  \bar "|."
}
