\version "2.24.1"

\include "common.ily"
\include "leve-palestina.ily"

bass = {
  \chorusStart
  \rehearsal "Chorus" ""
  \chorusBass
  \break
  \rehearsal "Feature" "loop on cue"
  \featureBass
  \bar "|."
}

% Bass C reads the line at concert pitch (sounding c' transposes by nothing);
% the treble parts move the whole line, keeping its octave leaps.
\part "Bass C" "bass" c' \bass
\part "Bass E♭" "treble" es \fit \bass
\part "Bass B♭" "treble" bes \fit \bass
