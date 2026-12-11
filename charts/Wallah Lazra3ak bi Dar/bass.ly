\version "2.24.1"

bass = {
  \wallahForm \markup {
    "|: Verse · Verse ·" \concat { "Chorus" \super "high lead" } "·" \concat { "Chorus" \super "mid lead" } "· Refrain :|"
  }
  \rehearsal "Verse" \maksumLabel
  \lines 3 { \verseBass \refrainBass }
  \break
  \rehearsal "Chorus" "high lead"
  \repeat volta 2 \chorusBass
  \break
  \rehearsal "Chorus" "mid lead"
  \repeat volta 2 \secondChorusBass
  \break
  \rehearsal "Refrain" ""
  { \refrainBass \endingBass }
  \bar "|."
}
