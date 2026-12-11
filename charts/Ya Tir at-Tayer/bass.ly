\version "2.24.1"

% Bass's Verse: the riff rhythm walking under the pads, from the original
% trombone part.
verseBass = \fixed c {
  r2 d,8.-. d,16~ d,8 c, |
  d,8.-. d,16~ d,8 c, f,8.-. f,16~ f,8 c, |
  g,8.-. g,16~ g,8 d, f,8.-. f,16~ f,8 c, |
  bf,,4 c, d,8.-. d,16~ d,8 c, |
  d,8.-. d,16~ d,8 c, d,8.-. d,16~ d,8 c, |
  d,8.-. d,16~ d,8 c, f,8.-. f,16~ f,8 c, |
  g,8.-. g,16~ g,8 d, f,8.-. f,16~ f,8 c, |
  bf,,4 c, d,8.-. d,16~ d,8 c, |
  d,8.-. d,16~ d,8 c, d,8.-. d,16~ d,8 c, |
  d,8.-. d,16~ d,8 c, f,8.-. f,16~ f,8 c, |
  g,8.-. g,16~ g,8 d, f,8.-. f,16~ f,8 c, |
  bf,,4 c, d,8.-. d,16~ d,8 c, |
  d,8.-. d,16~ d,8 c, d,8.-. d,16~ d,8 c, |
  d,8.-. d,16~ d,8 c, f,8.-. f,16~ f,8 c, |
  g,8.-. g,16~ g,8 d, f,8.-. f,16~ f,8 c, |
  bf,,4 c, d,8.-. d,16~ d,8 c, |
}

codaBass = \fixed c { d,2 e, | d,1 | }

bass = {
  \yaTirForm
  \rehearsal "Intro" "×4 · tacet"
  \repeat volta 4 R1*2
  \break
  \rehearsal "Verse" ""
  << \verseBass \verseMarks >>
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \codaBass
  \bar "|."
}
