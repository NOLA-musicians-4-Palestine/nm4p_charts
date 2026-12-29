\version "2.24.1"

mid = {
  \wallahForm \markup \formLines #'(("March" . "|: Verse^mel · Verse^acc · Chorus^acc · Chorus^mel · Refrain :|")
                                    ("Stage" . "Intro^(vox rubato) · (Verse · Chorus)^(vox+acc) · Refrain · March form ×1 · Taksim · Verse^(vox+mel) · Chorus^(vox+acc) · Refrain"))
  \rehearsal "Verse melody" ""
  \maksum
  \lines 3 \fit { \verseMelody \refrainMelody }
  \break
  \rehearsal "Verse accompaniment" ""
  \lines 3 \fit { \verseAccompaniment \refrainAccompaniment }
  \break
  \rehearsal "Chorus accompaniment" ""
  \repeat volta 2 \fit \chorusAccompaniment
  \break
  \rehearsal "Chorus melody" ""
  \repeat volta 2 \fit \chorusMelody
  \break
  \rehearsal "Refrain" ""
  \fit { \refrainMelody \taksimMark \ending }
  \bar "|."
}
