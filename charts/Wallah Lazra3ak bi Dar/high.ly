\version "2.24.1"

high = {
  \wallahForm \markup {
    "|:" \concat { "Verse" \super "acc" } "·" \concat { "Verse" \super "mel" }
    "·" \concat { "Chorus" \super "mel" } "·" \concat { "Chorus" \super "acc" } "· Refrain :|"
  }
  \rehearsal "Verse accompaniment" \maksumLabel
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
  \fit { \refrainMelody \ending }
  \bar "|."
}
