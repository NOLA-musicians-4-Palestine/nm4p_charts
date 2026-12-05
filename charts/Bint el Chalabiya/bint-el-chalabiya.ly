\version "2.24.1"

% Bint el Chalabiya at concert pitch, from main's outline; the bass follows the
% chords.

% Time, key and the form line, at the start of every role.
chalabiyaForm = {
  \time 4/4
  \songKey c \nahawand
  \tempo \markup \normal-text \italic \line {
    "Intro · Vamp ·" \concat { "|: Verse" \super "vox" } \concat { "Verse" \super "inst" } ":| · Bridge ·"
    \concat { "Verse" \super "vox+inst" } "· Taksim · Bridge ·" \concat { "Verse" \super "vox+inst" } "· Intro"
  }
}

introDrumsMark = \groove "intro: no percussion · ending: percussion hits"

% The intro lands on the vamp's first beat. Its N.C. sits inside, since \form
% places a pickup only at the top of a block.
intro = \relative c' {
  \pickup { c8 d }
  <<
    {
      ef4 f8 g af4 b8 c |
      d4 b r ef8 d |
      c4 b8 af g f ef d |
    }
    \chordsAbove "part" \chordmode { r1*3 }
  >>
  \spill { c4 }
}

vampChords = \chordmode { c1*4:m7 }

vampBass = \fixed c { \repeat unfold 4 { c,4. g,4. c,4 | } }

% The melody from bar 9's half note to the end of the verse, which the
% counter-melody joins.
verseRun = \relative c'' {
  af2 g8 f |
  g4 f8 ef g f ef d |
  c4 d8 ef f ef ef d |
  d8 c c b c2 |
}

verseMelody = {
  \relative c' {
    \dashedBracket "feature" { r4 g' g g | }
    af8 g f af g2 |
    r4 g af c |
    b4 af8 g f2 |
    r4 af af g8 f |
    g4 f8 ef g f ef d |
    c4 d8 ef f ef ef d |
    d8 c c b c d ef f |
    g4
  }
  \verseRun
}

% Counter-melody answering the vocals where the melody holds: a C– arpeggio
% down from the fifth, then an F– one up from the root.
verseCounterFills = \fixed c' {
  r2 g4 ef |
  c4 r2. |
  r2 f4 af |
}

% The verse with the vocals, bars 2 to 12, for high and mid.
verseCounter = {
  \verseCounterFills
  \fixed c' { c'4 r2. | R1*3 | r4 }
  \verseRun
}

verseAccompaniment = { R1 \verseCounter }

% Mid opens the verse on the note its repeat leads back to.
verseLeadIn = \fixed c' { \parenthesize c4 r2. | }

% Mid's lead back into the verse, on the repeat.
verseRepeatLeadBack = \dashedBracket "on repeat" \relative c'' { g8 ef }

verseChords = \chordmode {
  r1 | c1:m7 | c:m7 | c2:7 f:m7 |
  d1:m7.5- | g:7 | c2:m7 f:m7 | g:7 c:m7 |
  af1 | g:7 | c2:m7 f:m7 | g:7 c:m7 |
}

% Malfuf |D--T--T-| on the chord roots and fifths, after a break on the first
% bar; a bar of two chords lands the second root on the last hit.
verseBass = \fixed c {
  R1 | c,4. g,4. c,4 | c,4. g,4. c,4 | c,4. g,4. f,4 |
  d,4. af,4. d,4 | g,4. d4. g,4 | c,4. g,4. f,4 | g,4. d4. c,4 |
  af,4. ef4. af,4 | g,4. d4. g,4 | c,4. g,4. f,4 | g,4. d4. c,4 |
}

% The answer's last two bars, which the sung line takes up too.
% The bridge's sung call, bars 1 to 4.
bridgeCall = \relative c' {
  \pickup \dashedBracket "to bridge" { c8 d }
  ef2. b8 c |
  d2. c8 d |
  ef2. d8 ef |
  f2. r4 |
}

% Mid answers the call half a bar later, between its phrases.
bridgeResponse = \delayed 2 \bridgeCall

% Bars 5 to 12, which high and mid play together.
bridgeSecondHalf = \relative c'' {
  g4 af4. g8 f4 |
  ef4 g4. f8 ef4 |
  f4. ef8 d4 c |
  g'2. f4 |
  af4. g8 f4 ef |
  g4. f8 ef4 d |
  f4. ef8 d4 c |
  d1 |
}

bridgeChords = \chordmode {
  c1:m7 | g:7 | c:m7 | d:m7.5- |
  f:m7 | c:m7 | d:m7.5- | g:7 |
  f:m7 | c:m7 | d:m7.5- | g:7 |
}

bridgeBass = \fixed c {
  c,4. g,4. c,4 | g,4. d4. g,4 | c,4. g,4. c,4 | d,4. af,4. d,4 |
  f,4. c4. f,4 | c,4. g,4. c,4 | d,4. af,4. d,4 | g,4. d4. g,4 |
  f,4. c4. f,4 | c,4. g,4. c,4 | d,4. af,4. d,4 | g,4. d4. g,4 |
}
