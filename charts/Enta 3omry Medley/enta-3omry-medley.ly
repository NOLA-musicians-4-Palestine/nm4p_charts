\version "2.24.1"

% Enta 3omry (Mohamed Abdel Wahab), at concert pitch, in two parts: part 1
% (Intro, A, B) and part 2 (C, D), from later in the same song.
% Each role's line sits at its own octave, as written for it.

% Time, key and the part 1 form line, at the start of every role.
partOneForm = {
  \time 4/4
  \songKey g \phrygian
  \tempo \markup { \bold "Part 1" "– Intro · A ×4 · |: B · B' · B'' :| · 2nd ending on cue · optional taqsim" } 4 = 120
}

% Time, key and the part 2 form line, at its start in every role.
partTwoForm = {
  \time 4/4
  % The source writes two flats here and every A♭ as an accidental.
  \songKey g \minor
  \tempo \markup { \bold "Part 2" "– |: C · D :| until cue · tag" } 4 = 150
}

% The intro theme, played by the highs and an octave lower by the mids; the
% highs add the lead-in to A.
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
