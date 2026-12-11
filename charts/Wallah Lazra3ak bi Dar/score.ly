\version "2.24.1"

highStaff = {
  \wallahForm \markup \formLines #'(("March" . "|: Verse · Verse · Chorus · Chorus · Refrain :|")
                                    ("Stage" . "Intro · Verse · Chorus · Refrain · March form ×1 · Taksim · Verse · Chorus · Refrain"))
  \rehearsal "Verse" ""
  \maksum
  \fit { \verseAccompaniment \refrainAccompaniment }
  \rehearsal "Verse" ""
  \fit { \verseMelody \refrainMelody }
  \rehearsal "Chorus" ""
  \repeat volta 2 \fit \chorusMelody
  \rehearsal "Chorus" ""
  \repeat volta 2 \fit \chorusAccompaniment
  \rehearsal "Refrain" ""
  \fit { \refrainMelody \taksimMark \ending }
  \bar "|."
}

midStaff = {
  \wallahForm \markup \formLines #'(("March" . "|: Verse · Verse · Chorus · Chorus · Refrain :|")
                                    ("Stage" . "Intro · Verse · Chorus · Refrain · March form ×1 · Taksim · Verse · Chorus · Refrain"))
  \rehearsal "" "melody"
  \fit { \verseMelody \refrainMelody }
  \rehearsal "" "accompaniment"
  \fit { \verseAccompaniment \refrainAccompaniment }
  \rehearsal "" "accompaniment"
  \repeat volta 2 \fit \chorusAccompaniment
  \rehearsal "" "melody"
  \repeat volta 2 \fit \chorusMelody
  \rehearsal "" ""
  \fit { \refrainMelody \ending }
  \bar "|."
}

bassStaff = {
  \wallahForm \markup \formLines #'(("March" . "|: Verse · Verse · Chorus · Chorus · Refrain :|")
                                    ("Stage" . "Intro · Verse · Chorus · Refrain · March form ×1 · Taksim · Verse · Chorus · Refrain"))
  \verseBass
  \refrainBass
  \verseBass
  \refrainBass
  \repeat volta 2 \chorusBass
  \repeat volta 2 \secondChorusBass
  \refrainBass
  \endingBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
