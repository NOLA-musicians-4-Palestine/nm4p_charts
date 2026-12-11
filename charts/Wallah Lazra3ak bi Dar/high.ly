\version "2.24.1"

high = {
  \wallahForm
  \rehearsal "A" \maksumLabel
  \lines 3 \fit { \aAccompaniment \refrainAccompaniment }
  \break
  \rehearsal "A'" ""
  \lines 3 \fit { \aMelody \refrainMelody }
  \break
  \rehearsal "B" ""
  \repeat volta 2 \fit \bMelody
  \break
  \rehearsal "B'" \bPrimeLabel
  <<
    \fit {
      \repeat volta 2 \bAccompaniment
      \refrainMelody
      \rehearsal "End" "after the D.C."
      \endNote
    }
    \bPrimeLineBreaks
  >>
  \bar "|."
}
