\version "2.24.1"

mid = {
  \wallahForm \markup {
    "|:" \concat { "Verse" \super "mel" } "·" \concat { "Verse" \super "acc" }
    "·" \concat { "Chorus" \super "acc" } "·" \concat { "Chorus" \super "mel" } "· Refrain :|"
  }
  \rehearsal "Verse melody" \maksumLabel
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
  \fit { \refrainMelody \ending }
  \bar "|."
}
