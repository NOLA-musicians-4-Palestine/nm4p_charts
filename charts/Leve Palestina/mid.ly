\version "2.24.1"

\include "common.ily"
\include "leve-palestina.ily"

mid = {
  \chorusStart
  \rehearsal "Chorus" "Accompaniment"
  \fit \chorusAccompaniment
  \break
  \rehearsal "Feature" "loop on cue"
  \lines 2 \fit \feature
  \bar "|."
}

\part "Mid C" "bass" c \mid
\part "Mid B♭" "treble" bes \mid
\part "Mid E♭" "treble" es \mid
\part "Mid F" "treble" f \mid
