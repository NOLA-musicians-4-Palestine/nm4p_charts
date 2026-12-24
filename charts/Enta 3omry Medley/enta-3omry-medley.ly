\version "2.24.1"

% Enta 3omry (Mohamed Abdel Wahab), at concert pitch, in two parts: part 1
% (Intro, A, B) and part 2 (C, D), from later in the same song, each ending
% on an Ending. B passes its melody from trumpets to saxes to mids, so parts print
% the melody and each accompaniment once and the score writes out the passes.

% Time, key and the part 1 form line, at the start of every role.
partOneForm = {
  \time 4/4
  \songKey g \phrygian
  \tempo \markup { \bold "Part 1" "– Intro · A · |: B :| · Ending" } 4 = 120
}

% Time, key and the part 2 form line, at its start in every role.
partTwoForm = {
  \time 4/4
  % The source writes two flats here and every A♭ as an accidental.
  \songKey g \minor
  \tempo \markup { \bold "Part 2" "– |: C · D :| · Ending" } 4 = 150
}

backToC = \textEndMark \markup \italic "back to C"

toEnding = \textEndMark \markup { \italic "last time: to Ending" \musicglyph "scripts.coda" }

% Played by the highs and an octave lower by the mids.
introMelody = \relative f' {
  r4. f8 g2 |
  r4. f8 g2 |
  r4. af8 f2 |
  r4. ef16 f g2 |
  r4. af16 bf c2 |
  r4. bf16 c d2 |
  r4 ef8 c d bf16 af g4 |
  r4 ef'8 c d bf16 af g4 |
  r4 bf8 g f e16 f g4 |
  r4 bf8 g f e16 f g4 |
  r4 ef'8 c d bf16 af g4 |
  r4 ef'8 c d bf16 af g4 |
}

introLeadIn = \relative ef'' {
  r4 ef8 c d bf af16 g f8 |
}

introBass = \relative g, {
  \repeat percent 13 { g2. r4 | }
}

aMelody = \relative ef'' {
  \repeat volta 2 \repeat unfold 2 {
    r2. r8 ef16 d |
    c8 d bf af g4 r |
  }
}

% The Chiftitelli rhythm.
aAccompaniment = \relative d {
  \repeat volta 2 \repeat unfold 2 {
    d4-. g8-. g4-. g8-. g4-. |
    d4-. d-. g-. r |
  }
}

aBass = \relative d, {
  \repeat volta 2 \repeat unfold 2 {
    d4. g g4 |
    d2 g4 r |
  }
}

bMelody = \relative d'' {
  d4 ef ef d8 d~ |
  d8 d ef4 ef r |
  c4 d d c8 c~ |
  c8 c d4 d r |
  bf4 c c bf8 d~ |
  d8 c4 d8 bf4 af |
}

% Everyone joins the melody's last two bars of each B; the last time, the
% Ending replaces the last one.
bLick = \relative g' {
  g4 d'8 f e4\trill c8 ef |
  \toEnding
  d4\trill r8 c f ef g ef |
}

bTrumpetAccompaniment = \relative f' {
  R1 |
  r2 r8 f-. g-. af-. |
  R1 |
  r2 r8 d,-. ef-. f-. |
  R1*2 |
}

bSaxAccompaniment = \relative d' {
  R1 |
  r8 d ef f g f af g |
  R1 |
  r8 c, d ef f ef g f |
  R1*2 |
}

bAccompaniment = \relative g {
  \repeat unfold 3 {
    r4 g8-. g4-. g8-. g4-. |
    g4-. g-. g-. r |
  }
  r4 d8 f e4 c8 ef |
  \toEnding
  d4 r8 c f ef g ef |
}

bBass = \relative d, {
  \repeat percent 3 {
    d4. g g4 |
    d2 g4 r |
  }
}

bBassTurn = \relative g, {
  g4 f e ef |
  \toEnding
  d4 r f g |
}

% Played four times, slowing down, to the final note.
partOneEnding = \relative g' {
  \time 3/4
  \repeat volta 4 { g4.^\markup \italic "×4, rit." bf8 af c | }
  g2.\fermata |
}

cMelody = \relative g' {
  \repeat volta 2 {
    g8 af g af g4 af |
    bf4 af bf r |
    af4 bf r af |
    af8 bf16 c bf8 af af4 g |
    g8 f4 g8 f4 g |
    af4 g af r |
    f4 af r f |
    ef4 f g r |
  }
}

cAccompaniment = \relative d {
  \repeat volta 2 {
    r8 <d g> r <d g> r4 <d g> |
    r8 <d g> r <d g> r4 <d g> |
    af'4 bf r r |
    r8 <d, g> r <d g> r4 <d g> |
    r8 <c f> r <c f> r4 <c f> |
    r8 <c f> r <c f> r4 <c f> |
    f4 af r2 |
    ef4 f g r |
  }
}

cBass = \relative g, {
  \repeat volta 2 {
    g4 r g g' |
    g,4 r g g' |
    g,4 g r r |
    g4 r g' r |
    f,4 r f f' |
    f,4 r f f' |
    f,4 f r r |
    ef4 f g r |
  }
}

% The 9th and 10th bars of D, which D repeats at its end and the Ending loops.
dTurn = \relative g' {
  g8 af bf4 r g8 af |
  bf8 c16 d c8 bf bf af g4 |
}

dTurnAccompaniment = \relative g {
  g8 af bf4 r2 |
  R1 |
}

dTurnBass = \relative g, {
  g8 af bf4 r2 |
  bf2 af4 g |
}

dMelody = {
  \relative d'' {
    R1 |
    d4( c) c( bf) |
    R1 |
    c4( bf) bf( af) |
    R1 |
    bf4( af) af( g) |
    d'8 ef d c c d c bf |
    bf8 c bf af af bf af g |
  }
  \dTurn
  \relative d'' {
    d8 ef d c c d c bf |
    bf8 c bf af af bf af g |
  }
  \toEnding
  \dTurn
  \backToC
}

dAccompaniment = {
  \relative d {
    d8 ef d ef d4 ef |
    R1 |
    c8 d c d c4 d |
    R1 |
    bf8 c bf c bf4 c |
    R1 |
    r4 d'8 c r4 c8 bf |
    r4 bf8 af r4 af8 g |
  }
  \dTurnAccompaniment
  \relative d' {
    r4 d8 c r4 c8 bf |
    r4 bf8 af r4 af8 g |
  }
  \toEnding
  \dTurnAccompaniment
  \backToC
}

dBass = {
  \relative d {
    d2 d |
    d2 c |
    c2 c |
    c2 bf |
    bf2 bf |
    bf2 af |
    d2 c |
    bf2 af |
  }
  \dTurnBass
  \relative d {
    d2 c |
    bf2 af |
  }
  \toEnding
  \dTurnBass
  \backToC
}

partTwoEnding = {
  \repeat volta 3 \dTurn
  \relative g' { g8 af bf4 r2 | }
}

partTwoEndingAccompaniment = {
  \repeat volta 3 \dTurnAccompaniment
  \relative g { g8 af bf4 r2 | }
}

partTwoEndingBass = {
  \repeat volta 3 \dTurnBass
  \relative g, { g8 af bf4 r2 | }
}
