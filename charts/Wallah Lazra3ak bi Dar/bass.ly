\version "2.24.1"

bass = {
  \wallahForm \markup \formLines #'(("March" . "|: Verse · Verse · Chorus^(high lead) · Chorus^(mid lead) · Refrain :|")
                                    ("Stage" . "Intro^(vox rubato) · (Verse · Chorus)^vox · Refrain · March form ×1 · Taksim · Verse^vox · Chorus^vox · Refrain"))
  \rehearsal "Verse" ""
  \maksum
  \lines 3 { \verseBass \refrainBass }
  \break
  \rehearsal "Chorus" "high lead"
  \repeat volta 2 \chorusBass
  \break
  \rehearsal "Chorus" "mid lead"
  \repeat volta 2 \secondChorusBass
  \break
  \rehearsal "Refrain" ""
  { \refrainBass \taksimMark \endingBass }
  \bar "|."
}
