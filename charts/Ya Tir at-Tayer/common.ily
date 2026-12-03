\version "2.24.1"

chartName = "Ya Tir at-Tayer"
chartVersion = "2026-12-03"

\header {
  title = \chartName
  composer = "Mohammed Assaf"
  arranger = "arr. Yonah, Rude Mechanical Orchestra"
  opus = \markup { "Version" \chartVersion }
}

keyMode = "minor"
concertTonic = #(ly:make-pitch -1 5 0)

\include "../lib/chart.ily"
