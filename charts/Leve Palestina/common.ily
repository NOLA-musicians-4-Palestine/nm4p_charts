\version "2.24.1"

chartName = "Leve Palestina"
chartVersion = "2026-12-03"

\header {
  title = \chartName
  composer = "Kofia"
  arranger = "arr. Simon Moushabeck"
  opus = \markup { "Version" \chartVersion }
}

maqam = "Nahawand"
concertTonic = #(ly:make-pitch -1 4 0)

\include "../lib/chart.ily"
