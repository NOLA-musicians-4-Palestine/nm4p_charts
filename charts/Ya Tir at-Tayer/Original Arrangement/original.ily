\version "2.24.1"

% The Rude Mechanical Orchestra arrangement (v3.0) at concert pitch, one
% variable per instrument. Each line is transcribed from one part as written,
% then transposed; parts that only double it at another octave reuse it.
% Riff bars 1-2, verse 3-18, drum break 19-22, coda 23-24.

% Cue-size notes, as printed small in the parts.
cueNotes =
#(define-music-function (music) (ly:music?)
   #{ \tag #'cue { \teeny #music \normalsize } #})

melodyRiff = \transpose d' c' \relative b' {
  \repeat volta 4 {
    \cueNotes { b8.-. b16->~ b8 a b4 r8 a-- | b8.-. b16->~ b8 a b }
    a8 d16( cs b a) |
  }
}

melodyVerse = \transpose d' c' \relative e'' {
  \repeat volta 3 {
    r8 e e( cs) d4 cs8 b | b a b cs d4 cs8 d |
    r8 e e( cs) d4 cs8 b | b a b cs e d16 cs d4 |
    r8 e e( cs) d4 cs8 b | b a b cs d4 cs8 d |
    r8 e e( cs) d4 cs8 b | b a b cs b4 r |
    r8 e e( cs) d4 cs8 b | b a b cs d4 cs8 d |
    r8 e e( cs) d4 cs8 b | b a b cs e d16 cs d4 |
    r8 e e( cs) d4 cs8 b | b a b cs d4 cs8 d |
    r8 d d d d4-> cs8 b | b a b cs b4 r |
  }
}

melodyBreak = \transpose d' c' \relative bf' {
  \repeat volta 2 {
    \repeat unfold 4 { r2 bf\sfz\< | }
  }
}

melodyCoda = \transpose d' c' \relative b' { b4\! a b cs | b1 | }

harmonyRiff = \transpose d' c' \relative b {
  \repeat volta 4 {
    \cueNotes { b8.-. b16->~ b8 a b4 r8 a-- | b8.-. b16->~ b8 a b }
    a8 d16( cs b a) |
  }
}

harmonyVerse = \transpose d' c' \relative g'' {
  \repeat volta 3 {
    r8 g g( e) fs4 e8 d | d cs d e fs4 e8 fs |
    r8 g g( e) fs4 e8 d | d cs d e g fs16 e fs4 |
    r8 g g( e) fs4 e8 d | d cs d e fs4 e8 fs |
    r8 g g( e) fs4 e8 d | d cs d e d4 r |
    r8 g g( e) fs4 e8 d | d cs d e fs4 e8 fs |
    r8 g g( e) fs4 e8 d | d cs d e g fs16 e fs4 |
    r8 g g( e) fs4 e8 d | d cs d e fs4 e8 fs |
    r8 fs fs fs fs4-> e8 d | d cs d e d4 r |
  }
}

harmonyBreak = \transpose d' c' \relative bf {
  \repeat volta 2 {
    \repeat unfold 4 { r2 bf\sfz\< | }
  }
}

harmonyCoda = \transpose d' c' \relative d'' { d4\! cs d e | d1 | }

ornamentRunA = { r8 g g16( a) e8 fs16( g) fs( g) fs e d8 | }
ornamentRunB = { r8 g16( a) g8 e fs16( g) fs( g) fs e d8 | }
ornamentTurn = { d8 cs d e fs16( e) fs g fs e d8 | }
ornamentCadence = { d8 cs d e g fs16 e fs4 | }

trumpetTwoFill = \fixed c' { d'8( cs'16 b) cs'8( b16 a) b2 | }
trumpetTwoRiffEnd = \fixed c' { r2 r8 a d'16( cs' b a) | }
trumpetTwoVerseBody = \relative g' {
  \ornamentRunA \ornamentTurn \ornamentRunB \ornamentCadence
  \ornamentRunA \ornamentTurn
  r8 fs~ fs fs fs4 e8 d | d cs d e fs4 r |
  \ornamentRunA \ornamentTurn \ornamentRunB \ornamentCadence
  \ornamentRunA \ornamentTurn
  r8 fs fs fs fs4-> e8 d |
}
trumpetTwoVerseLast = \fixed c' { d8 cs d e fs r \breathe e'8 d'16( cs') | }
trumpetTwoBreakFill = \fixed c' { d'8 cs'16 b cs'8 b16 a b2 }
trumpetTwoHit = \fixed c' { r2 bf'\sfz\< | }
trumpetTwoCoda = \fixed c' { d4\! cs d e | d1 | }

trumpetTwo = \transpose d' c' {
  \repeat volta 4 {
    <>^\markup \italic "2x only, connect from previous phrase"
    \cueNotes \trumpetTwoFill
    \trumpetTwoRiffEnd
  }
  \repeat volta 3 { \trumpetTwoVerseBody \trumpetTwoVerseLast }
  \repeat volta 2 {
    \cueNotes { << \trumpetTwoBreakFill \\ \fixed c' { r2 bf'\sfz\< <>\! } >> | }
    \repeat unfold 3 \trumpetTwoHit
  }
  \trumpetTwoCoda
}

altoTurn = { \cueNotes { fs8 e fs gs a } a16( gs) b( a b a | }
altoCall = { fs8) \cueNotes { b->~ b gs a4 gs8 fs | } }
altoCadence = { \cueNotes { fs8 e fs gs fs } cs'16( d cs b a gs) | }

altoSax = \transpose a' c' {
  \relative a' {
    \repeat volta 4 {
      \cueNotes { a8(^\markup \italic "2x only, connect from previous phrase" gs16 fs) gs8( fs16 e) fs2 | }
      r2 r8 e' a16( gs fs e) |
    }
  }
  \relative b' {
    \repeat volta 3 {
      r8^\markup \italic "melody cues" \cueNotes { b-> b->( gs) a4 gs8 fs | }
      \altoTurn \altoCall \altoCadence
      fs8 \cueNotes { b-> b->( gs) a4 gs8 fs | } \altoTurn \altoCall \altoCadence
      fs8 \cueNotes { b-> b->( gs) a4 gs8 fs | } \altoTurn \altoCall
      \cueNotes { fs8 e fs gs b } cs16( d cs b a gs) |
      fs8 \cueNotes { b-> b->( gs) a4 gs8 fs | } \altoTurn
      fs8) \cueNotes { a a a a4-> gs8 fs | fs8 e fs gs fs4 } b8 a16( gs) |
    }
  }
  \relative a' {
    \repeat volta 2 {
      << \cueNotes { a8\mp_\markup \italic "1x only" gs16 fs gs8 fs16 e fs2 } \\ { r2 f'\sfz\< <>\! } >> |
      \repeat unfold 3 { r2 f\sfz\< | }
    }
    fs,4\! e fs gs | fs1 |
  }
}

bariSax = \transpose a' c {
  \relative fs' {
    \repeat volta 4 {
      fs8.-. fs16->~ fs8 e fs4 r8 e-- |
      fs8.-. fs16->~ fs8 e fs e a16( gs fs e) |
    }
    \repeat volta 3 {
      r2 fs | fs4 gs a2 |
      \repeat unfold 7 { fs2 fs | fs4 gs a2 | }
    }
    \repeat volta 2 {
      \repeat unfold 3 { f2\sfz\< r\! | }
      f1\sfz |
    }
    fs2 gs | fs1 |
  }
}

tenorSax = \transpose d'' c' {
  \relative b' {
    \repeat volta 4 {
      b8.-. b16->~ b8 a b4 r8 a-- |
      b8.-. b16->~ b8 a b a d16( cs b a) |
    }
  }
  \relative fs' {
    \repeat volta 3 {
      r2 fs | fs4 e fs2 | e2 fs | fs4 g fs2 |
      \repeat unfold 3 { fs2 fs | fs4 e fs2 | e2 fs | fs4 g fs2 | }
    }
    \repeat volta 2 {
      \repeat unfold 4 { r2 bf\sfz\< | }
    }
    fs2\! fs | fs1 |
  }
}

tromboneOstinato = { a,8.-. a,16~ a,8 g, }
tromboneOstinatoC = { c8.-. c16~ c8 g, }
tromboneTurn = {
  << { <e a>4 <d b> <e c'>2 } \\ { \tromboneOstinato \tromboneOstinatoC } >> |
  << { <d a>2 <e a> } \\ { d8.-. d16~ d8 a, \tromboneOstinatoC } >> |
  << { <e a>4 <f b> <e c'>2 } \\ { f,4 g, \tromboneOstinato } >> |
}

trombone = \fixed c {
  \repeat volta 4 {
    a8.-. a16->~ a8 g a4 r8 g-- |
    a8.-. a16->~ a8 g a g c'16( b a g) |
  }
  \repeat volta 3 {
    << { r2 <e a>2 } \\ { r2 \tromboneOstinato } >> |
    \tromboneTurn
    \repeat unfold 3 {
      << { <e a>2 <e a> } \\ { \tromboneOstinato \tromboneOstinato } >> |
      \tromboneTurn
    }
  }
  \repeat volta 2 {
    \repeat unfold 3 { af,2\sfz\< r\! | }
    af,2\sfz af\sfz^\markup \italic "slide down to A in Riff" |
  }
  <a, e>2 <b, e> | <a, e>1 |
}

tuba = \fixed c {
  \repeat volta 4 {
    a,8.-. a,16->~ a,8 g, a,4 r8 g,-- |
    a,8.-. a,16->~ a,8 g, a, g, c16( b, a, g,) |
  }
  \repeat volta 3 {
    r2 a,, | a,,4 b,, c,2 |
    \repeat unfold 7 { a,,2 a,, | a,,4 b,, c,2 | }
  }
  \repeat volta 2 {
    \repeat unfold 3 { af,,2\sfz\< r\! | }
    af,2\sfz af\sfz^\markup \italic "gliss up to A in Riff" |
  }
  a,,2 b,, | a,,1 |
}

fluteOne = \transpose c c' { \melodyRiff \melodyVerse \melodyBreak \melodyCoda }
fluteTwo = {
  \transpose c c'' \harmonyRiff
  \transpose c c' \harmonyVerse
  \transpose c c'' \harmonyBreak
  \transpose c c' \harmonyCoda
}
clarinetOne = {
  \transpose c c, \melodyRiff
  \melodyVerse
  \transpose c c, \melodyBreak
  \melodyCoda
}
clarinetTwo = { \harmonyRiff \harmonyVerse \harmonyBreak \harmonyCoda }
bassClarinet = \bariSax
horn = { \melodyRiff \melodyVerse \melodyBreak \melodyCoda }
trumpetOne = { \melodyRiff \melodyVerse \melodyBreak \melodyCoda }
