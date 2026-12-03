\version "2.24.1"

% The riff, played by the mids.
intro = \fixed c {
  \repeat volta 4 {
    d'8.-. d'16->~ d'8 c' d'4 r8 c'-- |
    d'8.-. d'16->~ d'8 c' d' r r4 |
  }
}

% Mid's Verse: the pads of the original trombone part.
verseMid = \fixed c {
  r2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
}

codaMid = \fixed c { <d' a'>2 <e' a'> | <d' a'>1 | }

mid = {
  \yaTirForm
  \rehearsal "Intro" "×4"
  \fit \intro
  \break
  \rehearsal "Verse" ""
  << \fit \verseMid \verseMarks >>
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \codaMid
  \bar "|."
}
