\version "2.25.29"
\include "music.ly"

% -------------------- MID 1 ------------------------
\header {
  instrument = "Mid - Concert"
}
\book{
  \bookOutputSuffix "mid-concert"
  \score {
    \new Staff \with { instrumentName = "Mid" } {
      \clef "treble"
      \transpose c c { \global \MidPart }
    }
    \layout { }
  }
  \form
}


\header {
  instrument = "Mid - Bb"
}
\book{
  \bookOutputSuffix "mid-Bb"
  \score {
    \new Staff \with { instrumentName = "Mid" } {
      \clef "treble"
      \transpose bf c' { \global \MidPart }
    }
    \layout { }
  }
  \form
}

\header {
  instrument = "Mid - Eb"
}
\book{
  \bookOutputSuffix "mid-Eb"
  \score {
    \new Staff \with { instrumentName = "Mid" } {
      \clef "treble"
      \transpose ef c' { \global \MidPart }
    }
    \layout { }
  }
  \form
}


\header {
  instrument = "Mid - F"
}
\book{
  \bookOutputSuffix "mid-F"
  \score {
    \new Staff \with { instrumentName = "Mid" } {
      \clef "treble"
      \transpose f c' { \global \MidPart }
    }
    \layout { }
  }
  \form
}

\header {
  instrument = "Mid - Bass Clef"
}
\book{
  \bookOutputSuffix "mid-bass-clef"
  \score {
    \new Staff \with { instrumentName = "Mid" } {
      \clef "bass"
      \transpose c c, { \global \MidPart }
    }
    \layout { }
  }
  \form
}
