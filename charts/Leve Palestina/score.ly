\version "2.24.1"

\include "common.ily"
\include "leve-palestina.ily"

scoreHigh = {
  \chorusStart
  \rehearsal "Chorus" "High on melody, mid on accompaniment"
  \fitLow \chorusMelody
  \break
  \rehearsal "Feature" "loop on cue"
  \lines 2 \fitLow \feature
  \bar "|."
}

scoreMid = {
  \fit \chorusAccompaniment
  \fit \feature
}

scoreBass = {
  \chorusBass
  \featureBass
}

\book {
  \bookOutputName #(string-append chartName " - Score")
  \header {
    instrument = "Score"
    meter = #(maqam-markup #{ c #})
  }
  \score {
    <<
      \new Staff \with { instrumentName = "High" } {
        \clef "treble"
        \autoLineBreaksOff
        \centered "treble" \scoreHigh
      }
      \new Staff \with { instrumentName = "Mid" } {
        \clef "bass"
        \centered "bass" \scoreMid
      }
      \new Staff \with { instrumentName = "Bass" } {
        \clef "bass"
        \centered "bass" \scoreBass
      }
    >>
    \layout { indent = 12 }
  }
}
