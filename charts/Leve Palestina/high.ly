\version "2.24.1"

\include "common.ily"
\include "leve-palestina.ily"

high = {
  \chorusStart
  \rehearsal "Chorus" "Melody"
  \fitLow \chorusMelody
  \break
  \rehearsal "Feature" "loop on cue"
  \lines 2 \fitLow \feature
  \bar "|."
}

\part "High C" "treble" c \high
\part "High B♭" "treble" bes \high
\part "High E♭" "treble" es \high
\part "High F" "treble" f \high
