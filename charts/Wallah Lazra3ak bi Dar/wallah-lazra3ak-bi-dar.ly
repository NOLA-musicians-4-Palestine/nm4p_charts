\version "2.24.1"

% Wallah Lazra3ak bi Dar at concert pitch. High and mid trade the melody and
% its accompaniment through each verse and chorus pass; the refrain closes the
% verses and the choruses.

% Time, key and a role's form line, at its start.
wallahForm =
#(define-music-function (form) (markup?)
   #{
     \time 4/4
     \songKey d \hijaz
     \tempo \markup \normal-text \italic #form
   #})


verseMelody = \relative g' {
  \repeat unfold 2 {
    r8 g4 g8 g4 g |
    g4 g g8 fs ef4 |
    r8 fs g fs ef4 g8 fs |
    fs8 ef ef d ef2 |
  }
}

verseAccompaniment = \relative g' {
  r8 g r g r4 g |
  r2 g8 fs ef d |
  c1 |
  r2 fs8 g ef d |
  g2 r4 g |
  r2 bf8 a g fs |
  ef1 |
  r2 g8 a fs g |
}

% The four bars closing each verse and chorus 2; high and mid meet on their last
% two.
refrainMelody = \relative d' {
  d4 ef d g |
  fs8 g a4 a r |
  g4 a g a |
  g4 bf a8 g fs ef |
}

refrainAccompaniment = \relative a' {
  a1~ |
  a2. r4 |
  g4 a g a |
  g4 bf a8 g fs ef |
}

chorusMelody = \relative d' {
  d8 d'4 d8 d4 d8 c |
  bf8 a bf a g2 |
  c4 c bf d8 c |
  bf8 a g fs ef2 |
}

chorusAccompaniment = \relative bf' {
  r8 bf~ bf2 bf8 a |
  g2 g8 gf f e |
  ef1 |
  r2 r8 \dashedBracket "1st time only" { fs g a } |
}

verseBass = \relative d, {
  \repeat unfold 2 {
    d8 g4. g,4 g' |
    g,8 g'4. g,4 g' |
    c,8 c'4. c,4 c' |
    ef,2 fs4 ef |
  }
}

refrainBass = \relative d, {
  d8 g4. g,4 g' |
  d4 d2. |
  d4 r2. |
  g4 bf a8 g fs ef |
}

chorusBass = \relative d, {
  d8 g4. g,4 g' |
  g,4 a bf b |
  c4 r c c |
  bf'4 g ef c |
}

secondChorusBass = \relative d, {
  d4. g8~ g2 |
  g,2 g' |
  c,4. c'8~ c2 |
  d,2 d' |
}

taksimMark = \textEndMark \markup \italic "optional taksim"

% The last bar of the piece, after the final refrain.
ending = \relative d' { d1 | }

endingBass = \relative d, { d1 | }
