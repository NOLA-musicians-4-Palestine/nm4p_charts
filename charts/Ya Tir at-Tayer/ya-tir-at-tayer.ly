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

% The riff, played by the mids.
intro = \fixed c {
  \repeat volta 4 {
    d'8.-. d'16->~ d'8 c' d'4 r8 c'-- |
    d'8.-. d'16->~ d'8 c' d' r r4 |
  }
}

% High joins the Intro on the run that closes each riff, as the original
% melody did.
introHigh = \fixed c' {
  \repeat volta 4 {
    R1 |
    r2 r8 c' f'16( e' d' c') |
  }
}

% The Verse tune, bars 3-18.
verseMelody = \fixed c'' {
  r8 g g( e) f4 e8 d | d8 c d e f4 e8 f |
  r8 g g( e) f4 e8 d | d8 c d e g f16 e f4 |
  r8 g g( e) f4 e8 d | d8 c d e f4 e8 f |
  r8 g g( e) f4 e8 d | d8 c d e d4 r |
  r8 g g( e) f4 e8 d | d8 c d e f4 e8 f |
  r8 g g( e) f4 e8 d | d8 c d e g f16 e f4 |
  r8 g g( e) f4 e8 d | d8 c d e f4 e8 f |
  r8 f f f f4-> e8 d | d8 c d e d4 r |
}

% A third above the tune, in its rhythm; its rests are skips, so only the
% melody voice prints them.
verseHarmony = \fixed c'' {
  s8 bf bf( g) a4 g8 f | f8 e f g a4 g8 a |
  s8 bf bf( g) a4 g8 f | f8 e f g bf a16 g a4 |
  s8 bf bf( g) a4 g8 f | f8 e f g a4 g8 a |
  s8 bf bf( g) a4 g8 f | f8 e f g f4 s |
  s8 bf bf( g) a4 g8 f | f8 e f g a4 g8 a |
  s8 bf bf( g) a4 g8 f | f8 e f g bf a16 g a4 |
  s8 bf bf( g) a4 g8 f | f8 e f g a4 g8 a |
  s8 a a a a4-> g8 f | f8 e f g f4 s |
}

% High's Verse: harmony stems up, melody stems down.
verseHigh = << \verseHarmony \\ \verseMelody >>

% Mid's Verse: the pads of the original trombone part.
verseMid = \fixed c {
  r2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g e'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf e'> <a f'>2 |
}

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

% The Coda, in place of the Verse's last bar on the ending, by role.
codaHigh = \fixed c'' { << { f4 e f g | f1 | } \\ { d4 c d e | d1 | } >> }
codaMid = \fixed c { <d' a'>2 <e' a'> | <d' a'>1 | }
codaBass = \fixed c { d,2 e, | d,1 | }
