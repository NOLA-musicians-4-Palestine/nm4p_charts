\version "2.24.1"

% Wallah Lazra3ak bi Dar at concert pitch. High and mid trade the melody and
% its accompaniment: mid leads A and B', high leads A' and B.

% Time, key and the form line, at the start of every role.
wallahForm = {
  \time 4/4
  \songKey d \hijaz
  \tempo \markup \normal-text \italic "|: A · A' · B · B' · Taqasim (optional) :| · End"
}

maksumLabel = "drums: Maksum |DT-TD-T-|"
% The B' cue also names the jump at its end: a \textEndMark there would share
% its moment with the End mark, which LilyPond then prints a line early.
bPrimeLabel = "drums: Chiftitelli |D-TT-TT-D-D-T---| · then: optional taqasim, D.C."

aMelody = \relative g' {
  \repeat unfold 2 {
    r8 g4 g8 g4 g |
    g4 g g8 fs ef4 |
    r8 fs g fs ef4 g8 fs |
    fs8 ef ef d ef2 |
  }
}

aAccompaniment = \relative g' {
  r8 g r g r4 g |
  r2 g8 fs ef d |
  c1 |
  r2 fs8 g ef d |
  g2 r4 g |
  r2 bf8 a g fs |
  ef1 |
  r2 g8 a fs g |
}

% The last four bars of A, A' and B'; high and mid meet on their last two.
refrainMelody = \relative d' {
  d4 ef d g |
  fs8 g a4 a r |
  g4_\markup \small "(chiftitelli)" a g a |
  g4 bf a8 g fs ef |
}

refrainAccompaniment = \relative a' {
  a1~ |
  a2. r4 |
  g4_\markup \small "(chiftitelli)" a g a |
  g4 bf a8 g fs ef |
}

bMelody = \relative d' {
  d8 d'4 d8 d4 d8 c |
  bf8 a bf a g2 |
  c4 c bf d8 c |
  bf8 a g fs ef2 |
}

bAccompaniment = \relative bf' {
  r8 bf~ bf2 bf8 a |
  g2 g8 gf f e |
  ef1 |
  r2 r8 fs_"1st time only" g a |
}

% The last bar, after the second pass.
endNote = \relative d' { d4 r2. | }

% B' ends the pass; the End bar shares its last line.
bPrimeLineBreaks = { s1*4 \break }
