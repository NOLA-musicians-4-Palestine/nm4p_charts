\version "2.24.1"

\include "../lib/chart.ily"

\song "El Derecho de Vivir en Paz"
chartVersion = \draft "2026-12-10"
composer = "Víctor Jara"
arranger = "Simon Moushabeck"

% One role per source part: high, two mids and low.
\include "high.ly"
\include "mid1.ly"
\include "mid2.ly"
\include "low.ly"

\part "High C" treble-c "treble" c' \high
\part "High B♭" trumpet "treble" bf \high
\part "High E♭" sax "treble" ef \high
\part "High F" horn "treble" f \high
\part "High Bass Clef" trombone "bass" c' \high

\part "Mid 1 C" treble-c "treble" c' \midOne
\part "Mid 1 B♭" trumpet "treble" bf \midOne
\part "Mid 1 E♭" sax "treble" ef \midOne
\part "Mid 1 F" horn "treble" f \midOne
\part "Mid 1 Bass Clef" trombone "bass" c' \midOne

\part "Mid 2 C" treble-c "treble" c' \midTwo
\part "Mid 2 B♭" trumpet "treble" bf \midTwo
\part "Mid 2 E♭" sax "treble" ef \midTwo
\part "Mid 2 F" horn "treble" f \midTwo
\part "Mid 2 Bass Clef" trombone "bass" c' \midTwo

\part "Low Bass Clef" tuba "bass" c' \low
\part "Low C" treble-c "treble" c' \fit \low

\include "score.ly"
