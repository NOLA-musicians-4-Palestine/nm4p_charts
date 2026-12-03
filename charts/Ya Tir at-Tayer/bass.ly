\version "2.24.1"

\include "common.ily"
\include "yatir.ily"

bass = {
  \formStart
  \rehearsal "Intro" "×4 · tacet"
  \repeat volta 4 R1*2
  \break
  \rehearsal "Verse" "×2 · Vocals: tacet · Instrumental: play"
  << { \verseBass \codaBass } \verseMarks >>
  \break
  \rehearsal "Drum Break" "on cue · ×2 · drums alone, hits on the repeat"
  << \drumBreakBass \breakMarks >>
}

% Bass C reads the line at concert pitch (sounding c' transposes by nothing);
% the treble parts move the whole line, keeping its octave leaps.
\part "Bass C" "bass" c' \bass
\part "Bass E♭" "treble" es \fit \bass
\part "Bass B♭" "treble" bes \fit \bass
