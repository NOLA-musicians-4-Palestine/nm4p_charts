\version "2.24.1"

mid = {
  \partOneForm
  \rehearsal "Intro" "no percussion"
  \fit << { \transpose c c, \introMelody R1 } { s1*6 \break } >>
  \break
  \rehearsal "A" ""
  \chiftitelliOne
  \fit \aAccompaniment
  \break
  \rehearsal "B Melody" ""
  \fit \transpose c c, { \bMelody \bLick }
  \break
  \rehearsal "B Accompaniment" ""
  \fit \bAccompaniment
  \break
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \fit \transpose c c, \partOneEnding
  \textEndMark \markup \italic "optional: taqsim"
  \break
  \partTwoForm
  \rehearsal "C" "double-time"
  \maksum
  \lines 2 \fit \cAccompaniment
  \break
  \rehearsal "D" ""
  \lines 2 \fit \dAccompaniment
  \break
  \rehearsal "Ending" \markup \musicglyph "scripts.coda"
  \fit \partTwoEndingAccompaniment
  \bar "|."
}
