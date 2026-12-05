\version "2.24.1"

high = {
  \anaDammiForm \markup {
    "Intro ·" \concat { "Verse" \super "mel" } "·" \concat { "Verse" \super "acc" } "· Bridge · Chants ·"
    "Intro ·" \concat { "Verse" \super "vox" } "·" \concat { "Verse" \super "mel" } "· Bridge · Ending"
  }
  \rehearsal "Intro" ""
  \dabkeThree
  \fit { \introFanfare \introRun }
  \break
  \rehearsal "Verse melody" ""
  \malfuf
  \lines 3 \fit \verseMelody
  \break
  \rehearsal "Verse accompaniment" ""
  \lines 3 \fit { \verseStops \verseAnswer }
  \break
  \rehearsal "Verse vocals" "only when singing"
  \lines 3 \fit { \verseStops \verseStopsEnd \verseRun }
  \break
  \rehearsal "Bridge" "a little trill on the quarter notes"
  \dabkeThree
  \fit \bridgeDabkeMelody
  \break
  \rehearsal "" ""
  \malfuf
  \lines 2 \fit \bridgeMalfufMelody
  \break
  \rehearsal "Ending" ""
  \fit \endingLine
  \bar "|."
}
