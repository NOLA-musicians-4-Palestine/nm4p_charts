\version "2.24.1"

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

% The Coda, in place of the Verse's last bar on the ending, by role.
codaHigh = \fixed c'' { << { f4 e f g | f1 | } \\ { d4 c d e | d1 | } >> }

high = {
  \yaTirForm
  \rehearsal "Intro" "×4"
  \fit \introHigh
  \break
  \rehearsal "Verse" "when possible, melody (stems down) one octave above harmony (stems up)"
  << \fit \verseHigh \verseMarks >>
  \break
  \rehearsal "Coda" \markup \musicglyph "scripts.coda"
  \fit \codaHigh
  \bar "|."
}
