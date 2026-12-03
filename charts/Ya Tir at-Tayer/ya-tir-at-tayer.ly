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
  % Bayati played as Kurd: its half-flat second becomes a flat.
  \songKey "Bayati" d \phrygian
  \tempo \markup \normal-text \italic "|: Intro · Vocals · Instrumental :| · Coda"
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

introMelody = \fixed c {
  \repeat volta 4 {
    d'8.-. d'16->~ d'8 c' d'4 r8 c'-- |
    d'8.-. d'16->~ d'8 c' d' r r4 |
  }
}

% High joins the riff on the run that closes it, as the original melody did.
introAccompaniment = \fixed c' {
  \repeat volta 4 {
    R1 |
    r2 r8 c' f'16( ef' d' c') |
  }
}

% The Verse tune, bars 3-18.
verseMelody = \fixed c'' {
  r8 g g( ef) f4 ef8 d | d8 c d ef f4 ef8 f |
  r8 g g( ef) f4 ef8 d | d8 c d ef g f16 ef f4 |
  r8 g g( ef) f4 ef8 d | d8 c d ef f4 ef8 f |
  r8 g g( ef) f4 ef8 d | d8 c d ef d4 r |
  r8 g g( ef) f4 ef8 d | d8 c d ef f4 ef8 f |
  r8 g g( ef) f4 ef8 d | d8 c d ef g f16 ef f4 |
  r8 g g( ef) f4 ef8 d | d8 c d ef f4 ef8 f |
  r8 f f f f4-> ef8 d | d8 c d ef d4 r |
}

% A third above the tune, in its rhythm; its rests are skips, so only the
% melody voice prints them.
verseHarmony = \fixed c'' {
  s8 bf bf( g) a4 g8 f | f8 ef f g a4 g8 a |
  s8 bf bf( g) a4 g8 f | f8 ef f g bf a16 g a4 |
  s8 bf bf( g) a4 g8 f | f8 ef f g a4 g8 a |
  s8 bf bf( g) a4 g8 f | f8 ef f g f4 s |
  s8 bf bf( g) a4 g8 f | f8 ef f g a4 g8 a |
  s8 bf bf( g) a4 g8 f | f8 ef f g bf a16 g a4 |
  s8 bf bf( g) a4 g8 f | f8 ef f g a4 g8 a |
  s8 a a a a4-> g8 f | f8 ef f g f4 s |
}

% The pads of the original trombone part.
verseAccompaniment = \fixed c {
  r2 <a d'> | <a d'>4 <g ef'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf ef'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g ef'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf ef'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g ef'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf ef'> <a f'>2 |
  <a d'>2 <a d'> | <a d'>4 <g ef'> <a f'>2 | <g d'>2 <a d'> | <a d'>4 <bf ef'> <a f'>2 |
}

% The riff rhythm walking under the pads, from the original trombone part.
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

% The Coda replaces the Verse's last bar on the ending.
codaMelody = \fixed c'' { << { f4 ef f g | f1 | } \\ { d4 c d ef | d1 | } >> }

codaAccompaniment = \fixed c { <d' a'>2 <ef' a'> | <d' a'>1 | }

codaBass = \fixed c { d,2 ef, | d,1 | }
