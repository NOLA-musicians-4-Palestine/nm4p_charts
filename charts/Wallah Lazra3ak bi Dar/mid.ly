\version "2.24.1"

mid = {
  \wallahForm
  \rehearsal "A" \maksumLabel
  \lines 3 \fit { \aMelody \refrainMelody }
  \break
  \rehearsal "A'" ""
  \lines 3 \fit { \aAccompaniment \refrainAccompaniment }
  \break
  \rehearsal "B" ""
  \repeat volta 2 \fit \bAccompaniment
  \break
  \rehearsal "B'" \bPrimeLabel
  <<
    \fit {
      \repeat volta 2 \bMelody
      \refrainAccompaniment
      \rehearsal "End" "after the D.C."
      \endNote
    }
    \bPrimeLineBreaks
  >>
  \bar "|."
}
