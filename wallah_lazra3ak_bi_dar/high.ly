\version "2.25.29"
\include "music.ly"


\header {
  instrument = "High - Concert"
}
\book{
  \bookOutputSuffix "high-concert"
  \score {
    \new Staff \with { instrumentName = "High" } {
      \clef "treble"
      \transpose c c { \global \HighPart }
    }
    \layout { }
  }
  \form
}

\header {
  instrument = "High - Bb"
}
\book{
  \bookOutputSuffix "high-Bb"
  \score {
    \new Staff \with { instrumentName = "High" } {
      \clef "treble"
      \transpose bf c' { \global \HighPart }
    }
    \layout { }
  }
  \form
}

\header {
  instrument = "High - Eb"
}
\book{
  \bookOutputSuffix "high-Eb"
  \score {
    \new Staff \with { instrumentName = "High" } {
      \clef "treble"
      \transpose ef c' { \global \HighPart }
    }
    \layout { }
  }
  \form
}

\header {
  instrument = "High - F"
}
\book{
  \bookOutputSuffix "high-F"
  \score {
    \new Staff \with { instrumentName = "High" } {
      \clef "treble"
      \transpose f c' { \global \HighPart }
    }
    \layout { }
  }
  \form
}

\header {
  instrument = "High - Bass Clef"
}
\book{
  \bookOutputSuffix "high-bass-clef"
  \score {
    \new Staff \with { instrumentName = "High" } {
      \clef "bass"
      \transpose c c, { \global \HighPart }
    }
    \layout { }
  }
  \form
}
