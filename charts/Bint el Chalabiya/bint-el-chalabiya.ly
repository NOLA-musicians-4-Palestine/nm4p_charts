\version "2.24.1"

% Bint el Chalabiya at concert pitch, from main's outline; the bass follows the
% chords of the band's chord chart.

% Time, key and the form line, at the start of every role.
chalabiyaForm = {
  \time 4/4
  \songKey c \minor
  \tempo \markup \normal-text \italic \line {
    "Intro · Vamp ·" \concat { "|: A" \super "vox" } \concat { "A" \super "inst" } ":| · B ·"
    \concat { "A" \super "vox+inst" } "· Taksim · B ·" \concat { "A" \super "vox+inst" } "· Intro"
  }
}

introMelody = \relative c' {
  \partial 4 c8 d |
  ef4 f8 g af4 b8 c |
  d4 b r ef8 d |
  c4 b8 af g f ef d |
  c4 r2. |
}

% The D.C. at the end of A comes back to stop here.
fineMark = { \bar "||" \textEndMark \markup \italic "Fine" }

vampRests = { R1*3 }

% The melody from bar 9's half note to the end of A, which the counter-melody
% joins.
aMelodyRun = \relative c'' {
  af2 g8 f |
  g4 f8 ef g f ef d |
  c4 d8 ef f ef ef d |
}

% A's last bar, whose last beat leads back to A or on to B.
aEndingCadence = \relative c' { d8 c c b c4 }

% Counter-melody answering the vocals where the melody holds: a C– arpeggio
% down from the fifth, then an F– one up from the root.
aCounterFills = \fixed c' {
  r2 g4 ef |
  c4 r2. |
  r2 f4 af |
}

% A with the vocals, bars 2 to 11, for high and mid.
aCounter = {
  \aCounterFills
  \fixed c' { c'4 r2. | R1*3 | r4 }
  \aMelodyRun
}

% The answer's last two bars, which high plays too.
bAnswerEnd = \relative c'' { g4 af4. g8 f4 | ef4 g4. f8 ef4 | }

% B's last six bars, sung and played by high and mid together.
bMelody = \relative c' {
  f4. ef8 d4 c |
  g'2. f4 |
  af4. g8 f4 ef |
  g4. f8 ef4 d |
  f4. ef8 d4 c |
  d1 |
}

% Line breaks of A and B, the same in every role.
aLineBreaks = { s1*4 \break s1*4 \break }
bLineBreaks = { s1*4 \break s1*4 \break }

aJumps = \textEndMark \markup \italic "after 1st B: taksim on cue, then B"

bJump = \textEndMark \markup \italic "to A, once"
