\version "2.25.29"
\include "music.ly"

\header {
  instrument = "Low - Bass Clef"
}
\book{
  \bookOutputSuffix "low-bass-clef"
  \score {
    \new Staff \with { instrumentName = "Low" } {
      \clef "bass"
      \transpose c c { \global \BassPart }
    }
    \layout { }
  }
  \form
}

\header {
  instrument = "Low - Eb"
}
\book{
  \bookOutputSuffix "low-Eb"
  \score {
    \new Staff \with { instrumentName = "Low" } {
      \clef "treble"
      \transpose bf c''' { \global \BassPart }
    }
    \layout { }
  }
  \form
}
