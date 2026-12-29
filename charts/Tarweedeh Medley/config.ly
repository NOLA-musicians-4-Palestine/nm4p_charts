\version "2.24.1"

\include "../lib/chart.ily"

\medley "Tarweedeh Medley" #'("Shamaali" "Ya Tal‘aeen")
chartVersion = \draft "2026-12-03"
composer = "Palestinian folk"
arranger = "Ashlae Blum'e"

% One part per instrument, as in the source.
\include "high.ly"
\include "mid1.ly"
\include "mid2.ly"
\include "tenor.ly"
\include "bass.ly"

% Flute and trumpet read the source's octave.
\part "Flute" flute "treble" c' \high
\part "Trumpet" trumpet "treble" bf \high
\part "Mid 1 C" trombone "bass" c' \midOne
\part "Alto Sax" sax "treble" ef \midOne
\part "Mid 2 C" trombone "bass" c' \midTwo
\part "Tenor Sax" sax "treble" bf, \tenor
\part "Tuba" tuba "bass" c' \bass

\include "score.ly"
