\version "2.24.1"

sections = {
  \songKey "Bayati" a \minor
  \mark \markup \box \bold "Riff" s1*2 \break
  % The verse repeat goes back to the riff, so bar 3 only ends the riff repeat.
  \once \set Score.doubleRepeatBarType = ":|."
  \mark \markup \box \bold "Verse" \repeat unfold 4 { s1*4 \break }
  \mark \markup \box \bold "Drum Break" s1*4
  \mark \markup \box \bold "Coda" s1*2
}
