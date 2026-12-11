\version "2.24.1"

% El Derecho de Vivir en Paz at concert pitch, from the band's PDF parts.

% Time, key and the form line, with a role's own notes under it, at the start
% of every role.
derechoFormWith =
#(define-music-function (notes) (markup-list?)
   #{
     \time 3/4
     \songKey f \major
     \tempo \markup \column {
       \line { "Waltz" }
       \vspace #0.3
       \line { \normal-text \italic "|: Intro :| · |: Verse :| · Chorus · Vamp · D.S. · |: Verse :| · Chorus · Vamp to Fine" }
       \normal-text \italic #notes
     }
   #})

derechoForm = \derechoFormWith \markuplist { }

% The verse cue: the segno the D.S. comes back to.
segnoLabel = \markup \musicglyph "scripts.segno"

% The end of the vamp on the way back; the bar after it leads into the D.S.
fineMark = { \bar "||" \textEndMark \markup \italic "Fine" }

dsMark = { \textEndMark \markup \italic "D.S. al Fine" \bar "|." }

% The intro and verse lines run to bar 7, then take their endings.
introMelody = \fixed c' {
  r8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 d8~ d4 d4~ |
  d8 e8~ e4 e4~ |
}

introMelodyFirstEnding = \fixed c' { e8 e8~ e4 e4 | }

% The intro line split between two groups, each holding over the other's note.
introMelodyGroupOne = \fixed c' {
  r8 d8~ d2~ |
  d8 d8~ d2~ |
  d8 d8~ d2~ |
  d8 d8~ d2~ |
  d8 d8~ d2~ |
  d8 d8~ d2~ |
  d8 e8~ e2~ |
}

introMelodyGroupOneFirstEnding = \fixed c' { e8 e8~ e2 | }

introMelodyGroupTwo = \fixed c' {
  r2 d4~ |
  d2 d4~ |
  d2 d4~ |
  d2 d4~ |
  d2 d4~ |
  d2 d4~ |
  d2 e4~ |
}

introMelodyGroupTwoFirstEnding = \fixed c' { e2 e4 | }

% The intro line as held notes, for a single player or an easier read.
introMelodyHeld = \fixed c' {
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2. |
  e2.~ |
}

introMelodyHeldFirstEnding = \fixed c' { e2. | }

introMelodySecondEnding = \fixed c' { r4 a,4 g,4 | }

introAccompanimentOne = \fixed c' {
  r4 c'2~ |
  c'4 b2~ |
  b4 c'2~ |
  c'4 b2~ |
  b4 a2~ |
  a4 a2~ |
  a4 c'2~ |
}

introAccompanimentOneFirstEnding = \fixed c' { c'4 c'2 | }

introAccompanimentTwo = \fixed c' {
  r4. a4.~ |
  a4. g4.~ |
  g4. a4.~ |
  a4. g4.~ |
  g4. bf4.~ |
  bf4. bf4.~ |
  bf4. a4.~ |
}

introAccompanimentTwoFirstEnding = \fixed c' { a4. a4. | }

introBass = \fixed c {
  f,2 c4 |
  f,2 d4 |
  f,2 c4 |
  f,2 d4 |
  bf,2 f,4 |
  bf,2 f,4 |
  c2 f,4 |
}

introBassEnding = \fixed c { c2 c4 | }

% The verse's first ending repeats it, the second goes on to the chorus.
verseMelody = \fixed c' {
  f2 d4~ |
  d4 f g |
  a2. |
  r2 f4 |
  d'2 d'4 |
  d'4 c' bf |
  c'2. |
}

versePickup = \fixed c' { a4 g }

chorusPickup = \fixed c' { a4 bf }

verseAccompanimentOne = \fixed c' {
  r4 c2 |
  r4 d2 |
  r4 c2 |
  r4 d2 |
  r4 f2 |
  r4 f2 |
  r4 e2 |
}

verseAccompanimentOneFirstEnding = \fixed c' { r4 e2 | }

verseAccompanimentTwo = \fixed c' {
  r4 a2 |
  r4 b2 |
  r4 a2 |
  r4 b2 |
  r4 a2 |
  r4 g2 |
  r4 g2 |
}

verseAccompanimentTwoFirstEnding = \fixed c' { r4 c'2 | }

chorusPickupTwo = \fixed c' { c'4 d' }

verseBass = \fixed c {
  f,2. |
  g,2. |
  f,2. |
  g,2. |
  bf,2. |
  bf,2. |
  a,2. |
}

verseBassEnding = \fixed c { a,2. | }

chorusMelody = \fixed c' {
  c'2 c'4 |
  c'4 bf4. a8 |
  bf2. |
  r4 g a |
  bf2 bf4 |
  bf4 a4. g8 |
  a2. |
  r4 a g |
  f2 d4~ |
  d4 f g |
  a2. |
  g2. |
}

chorusAccompanimentOne = \fixed c' {
  g2. |
  gf2. |
  r4 g2 |
  r4 g4 f4 |
  g2. |
  g2. |
  r4 g2 |
  R2. |
  r4 c2 |
  r4 d2 |
  r4 c2 |
  r4 d2 |
}

chorusAccompanimentTwo = \fixed c' {
  ef'2. |
  ef'2. |
  r4 d'2 |
  r4 d'2 |
  cs'2. |
  cs'2. |
  r4 c'2 |
  R2. |
  r4 a2 |
  r4 b2 |
  r4 a2 |
  r4 b2 |
}

chorusBass = \fixed c {
  c2. |
  c2. |
  bf,2. |
  g,2 f,4 |
  e,2. |
  e,2. |
  f,2. |
  R2. |
  f,2. |
  g,2. |
  f,2. |
  g,2. |
}

% The vamp, held to the Fine.
vampMelody = \fixed c' {
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2.~ |
  d2. |
}

vampAccompanimentOne = \fixed c' {
  f2. |
  g2. |
  a2. |
  g2. |
  f2. |
  g2. |
  f2. |
}

vampAccompanimentTwo = \fixed c' {
  a2. |
  b2. |
  c'2. |
  b2. |
  a2. |
  b2. |
  a2. |
}

vampBass = \fixed c {
  d,2.~ |
  d,2.~ |
  d,2. |
  r4 a, c |
  d2.~ |
  d2.~ |
  d2. |
}

% The bass walk from the Fine into the D.S.
verseBassLeadIn = \fixed c { c,4 d, e, | }
