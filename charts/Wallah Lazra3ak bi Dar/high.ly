\version "2.24.1"

high = {
  \wallahForm \markup \formLines #'(("March" . "|: Verse^acc · Verse^mel · Chorus^mel · Chorus^acc · Refrain :|")
                                    ("Stage" . "Intro^(vox rubato) · (Verse · Chorus)^vox · Refrain · March form ×1 · Taksim · Verse^(vox+mel) · Chorus^(vox+acc) · Refrain"))
  \rehearsal "Verse accompaniment" ""
  \maksum
  \lines 3 \fit { \verseAccompaniment \refrainAccompaniment }
  \break
  \rehearsal "Verse melody" ""
  \lines 3 \fit { \verseMelody \refrainMelody }
  \break
  \rehearsal "Chorus melody" ""
  \repeat volta 2 \fit \chorusMelody
  \break
  \rehearsal "Chorus accompaniment" ""
  \repeat volta 2 \fit \chorusAccompaniment
  \break
  \rehearsal "Refrain" ""
  \fit { \refrainMelody \taksimMark \ending }
  \bar "|."
}
