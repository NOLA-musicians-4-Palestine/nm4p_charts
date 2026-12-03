\version "2.24.1"

\include "common.ily"
\include "yatir.ily"

mid = {
  \formStart
  \rehearsal "Intro" "×4"
  \fit \intro
  \break
  \rehearsal "Verse" "×2 · Vocals, then Instrumental · pads (stems down), answers (stems up)"
  << { \fit \verseMid \fit \codaMid } \verseMarks >>
  \break
  \rehearsal "Drum Break" "on cue · ×2 · drums alone, hits on the repeat"
  \fit << \drumBreakHits \breakMarks >>
}

\part "Mid C" "bass" c \mid
\part "Mid B♭" "treble" bes \mid
\part "Mid E♭" "treble" es \mid
\part "Mid F" "treble" f \mid
