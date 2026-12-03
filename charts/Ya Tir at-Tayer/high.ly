\version "2.24.1"

\include "common.ily"
\include "yatir.ily"

high = {
  \formStart
  \rehearsal "Intro" "×4 · in on the run"
  \fit \introHigh
  \break
  \rehearsal "Verse" "×2 · Vocals: tacet · Instrumental: melody"
  << { \fit \verseHigh \fit \codaHigh } \verseMarks >>
  \break
  \rehearsal "Drum Break" "on cue · ×2 · drums alone, hits on the repeat"
  \fit << \drumBreakHigh \breakMarks >>
}

\part "High C" "treble" c \high
\part "High B♭" "treble" bes \high
\part "High E♭" "treble" es \high
\part "High F" "treble" f \high
