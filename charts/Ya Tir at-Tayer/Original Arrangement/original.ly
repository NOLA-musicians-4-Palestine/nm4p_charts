\version "2.24.1"

\include "../common.ily"
\include "original.ily"
\include "sections.ily"


\book {
  \bookOutputName "Ya Tir at-Tayer - Original Score"
  \header { instrument = "Original arrangement, concert pitch" }
  \score {
    <<
      \new Staff \with { instrumentName = "Flute 1" } << \sections \fluteOne >>
      \new Staff \with { instrumentName = "Flute 2" } \fluteTwo
      \new Staff \with { instrumentName = "Clarinet 1" } \clarinetOne
      \new Staff \with { instrumentName = "Clarinet 2" } \clarinetTwo
      \new Staff \with { instrumentName = "Bass Clarinet" } { \clef bass \bassClarinet }
      \new Staff \with { instrumentName = "Alto Sax" } \altoSax
      \new Staff \with { instrumentName = "Tenor Sax" } { \clef bass \tenorSax }
      \new Staff \with { instrumentName = "Bari Sax" } { \clef bass \bariSax }
      \new Staff \with { instrumentName = "Horn" } \horn
      \new Staff \with { instrumentName = "Trumpet 1" } \trumpetOne
      \new Staff \with { instrumentName = "Trumpet 2" } \trumpetTwo
      \new Staff \with { instrumentName = "Trombone" } { \clef bass \trombone }
      \new Staff \with { instrumentName = "Tuba" } { \clef bass \tuba }
    >>
    \layout { indent = 22 }
  }
}
