\version "2.24.1"

highStaff = {
  \partOneForm
  \rehearsal "Intro" "no percussion"
  \fit { \introMelody \introLeadIn }
  \rehearsal "A" ""
  \chiftitelliOne
  \fit \aMelody
  \set Staff.printPartCombineTexts = ##f
  \repeat volta 2 {
    \rehearsal "B" "trumpets"
    \fit { \bMelody \bLick }
    \rehearsal "B'" "saxes, trumpets under"
    \fit { \partCombine \bMelody \bTrumpetAccompaniment \bLick }
    \rehearsal "B''" "mids, saxes under"
    \fit { \partCombine \bMelody \bSaxAccompaniment \bLick }
  }
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \fit \partOneEnding
  \textEndMark \markup \italic "optional: taqsim"
  \partTwoForm
  \rehearsal "C" "double-time"
  \maksum
  \fit \cMelody
  \rehearsal "D" ""
  \fit \dMelody
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \fit \partTwoEnding
  \bar "|."
}

midStaff = {
  \partOneForm
  \rehearsal "Intro" ""
  \fit { \transpose c c, \introMelody R1 }
  \rehearsal "A" ""
  \fit \aAccompaniment
  \repeat volta 2 {
    \rehearsal "B" ""
    \fit \bAccompaniment
    \rehearsal "B'" ""
    \fit \bAccompaniment
    \rehearsal "B''" "melody"
    \fit \transpose c c, { \bMelody \bLick }
  }
  \rehearsal "Ending" ""
  \fit \transpose c c, \partOneEnding
  \partTwoForm
  \rehearsal "C" ""
  \fit \cAccompaniment
  \rehearsal "D" ""
  \fit \dAccompaniment
  \rehearsal "Ending" ""
  \fit \partTwoEndingAccompaniment
  \bar "|."
}

bassStaff = {
  \partOneForm
  \rehearsal "Intro" ""
  \noteNamesAbove "part" \introBass
  \rehearsal "A" ""
  \noteNamesAbove "part" \aBass
  \repeat volta 2 {
    \rehearsal "B" ""
    \noteNamesAbove "part" { \bBass \bBassTurn }
    \rehearsal "B'" ""
    \noteNamesAbove "part" { \bBass \bBassTurn }
    \rehearsal "B''" ""
    \noteNamesAbove "part" { \bBass \bBassTurn }
  }
  \rehearsal "Ending" ""
  \noteNamesAbove "part" \transpose c c,, \partOneEnding
  \partTwoForm
  \rehearsal "C" ""
  \noteNamesAbove "part" \cBass
  \rehearsal "D" ""
  \noteNamesAbove "part" \dBass
  \rehearsal "Ending" ""
  \noteNamesAbove "part" \partTwoEndingBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
