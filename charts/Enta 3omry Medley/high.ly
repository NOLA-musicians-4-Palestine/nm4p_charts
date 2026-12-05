\version "2.24.1"

high = {
  \partOneForm
  \rehearsal "Intro" "no percussion"
  \fit << { \introMelody \introLeadIn } { s1*6 \break } >>
  \break
  \rehearsal "A" "Chiftitelli |D-TT-TT-D-D-T---|"
  \fit \aMelody
  \break
  \rehearsal "B Melody" ""
  \fit { \bMelody \bLick }
  \break
  \rehearsal "B Trumpet accompaniment" "against the sax melody"
  \fit { \bTrumpetAccompaniment \bLick }
  \break
  \rehearsal "B Sax accompaniment" "against the mid melody"
  \fit { \bSaxAccompaniment \bLick }
  \break
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \fit \partOneEnding
  \textEndMark \markup \italic "optional: taqsim"
  \break
  \partTwoForm
  \rehearsal "C" "double-time Maksum |DT-TD-T-|"
  \lines 2 \fit \cMelody
  \break
  \rehearsal "D" ""
  \lines 2 \fit \dMelody
  \break
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \fit \partTwoEnding
  \bar "|."
}
