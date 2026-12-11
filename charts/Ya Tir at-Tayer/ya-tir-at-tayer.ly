\version "2.24.1"

% Ya Tir at-Tayer, at concert pitch, after the Rude Mechanical Orchestra
% arrangement in Original Arrangement/original.ily.
%
% Each role plays the Intro, the Verse, then the Coda; verseMarks lays the
% Verse's repeat and jumps on a skip voice beside each role's Verse. Mids carry
% the Intro and the sung Verse; everyone plays the instrumental Verse.

% Time, key and the form line, at the start of every role.
yaTirForm = {
  \time 4/4
  % Bayati played as a western minor: the band does not play its half-flat.
  \songKey "Bayati" d \minor
  \tempo \markup \normal-text \italic "|: Intro · Vocals · Instrumental :| · Coda on ending"
}

% Verse repeat and jumps; it also closes the Intro repeat. After the 2nd time
% the band goes back to the Intro; the ending leaves at bar 15 for the Coda.
verseMarks = {
  \set Score.repeatCommands = #'(end-repeat start-repeat)
  \repeat unfold 3 { s1*4 \break }
  s1*3
  \textEndMark \markup { \italic "ending: to Coda" \musicglyph "scripts.coda" }
  s1
  \set Score.repeatCommands = #'(end-repeat)
  \textEndMark \markup \italic "2nd time: to Intro"
}
