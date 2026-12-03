\version "2.24.1"

\include "common.ily"
\include "yatir.ily"

scoreHigh = {
  \formStart
  \rehearsal "Intro" "×4 · drums + mids, high in on the run"
  \fit \introHigh
  \break
  \rehearsal "Verse" "×2 · Vocals over drums + mids, then Instrumental"
  << { \fit \verseHigh \fit \codaHigh } \verseMarks >>
  \break
  \rehearsal "Drum Break" "on cue · ×2 · drums alone, hits on the repeat"
  \fit << \drumBreakHigh \breakMarks >>
}

scoreMid = {
  \fit \intro
  \fit \verseMid
  \fit \codaMid
  \fit \drumBreakHits
}

scoreBass = { \repeat volta 4 R1*2 \verseBass \codaBass \drumBreakBass }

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
        \key a \minor
        \centered "bass" \scoreMid
      }
      \new Staff \with { instrumentName = "Bass" } {
        \clef "bass"
        \key a \minor
        \centered "bass" \scoreBass
      }
    >>
    \layout { indent = 12 }
  }
}
