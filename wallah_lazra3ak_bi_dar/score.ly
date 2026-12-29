\version "2.25.29"
\include "music.ly"

\header {
  instrument = "Full Score - Concert Pitch - Treble Clef"
}
\book{
  \bookOutputSuffix "score-concert-treble-clef"
  \score {
    \new StaffGroup
    <<
      \new Staff \with { instrumentName = "High" } {
        \global
        \clef "treble"
        \HighPart
      }

      \new Staff \with { instrumentName = "Mid" }{
        \global
        \clef "treble"
        \MidPart
      }

      \new Staff \with { instrumentName = "Low" }{
        \transpose c c''{
          \global
          \clef "treble"
          \BassPart
        }
      }
    >>
    \layout { }
  }
  \form
}
