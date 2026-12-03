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
    a8 d16( cis b a) |
  }
}

melodyVerse = \transpose d' c' \relative e'' {
  \repeat volta 3 {
    r8 e e( cis) d4 cis8 b | b a b cis d4 cis8 d |
    r8 e e( cis) d4 cis8 b | b a b cis e d16 cis d4 |
    r8 e e( cis) d4 cis8 b | b a b cis d4 cis8 d |
    r8 e e( cis) d4 cis8 b | b a b cis b4 r |
    r8 e e( cis) d4 cis8 b | b a b cis d4 cis8 d |
    r8 e e( cis) d4 cis8 b | b a b cis e d16 cis d4 |
    r8 e e( cis) d4 cis8 b | b a b cis d4 cis8 d |
    r8 d d d d4-> cis8 b | b a b cis b4 r |
  }
}

melodyBreak = \transpose d' c' \relative bes' {
  \repeat volta 2 {
    \repeat unfold 4 { r2 bes\sfz\< | }
  }
}

melodyCoda = \transpose d' c' \relative b' { b4\! a b cis | b1 | }

harmonyRiff = \transpose d' c' \relative b {
  \repeat volta 4 {
    \cueNotes { b8.-. b16->~ b8 a b4 r8 a-- | b8.-. b16->~ b8 a b }
    a8 d16( cis b a) |
  }
}

harmonyVerse = \transpose d' c' \relative g'' {
  \repeat volta 3 {
    r8 g g( e) fis4 e8 d | d cis d e fis4 e8 fis |
    r8 g g( e) fis4 e8 d | d cis d e g fis16 e fis4 |
    r8 g g( e) fis4 e8 d | d cis d e fis4 e8 fis |
    r8 g g( e) fis4 e8 d | d cis d e d4 r |
    r8 g g( e) fis4 e8 d | d cis d e fis4 e8 fis |
    r8 g g( e) fis4 e8 d | d cis d e g fis16 e fis4 |
    r8 g g( e) fis4 e8 d | d cis d e fis4 e8 fis |
    r8 fis fis fis fis4-> e8 d | d cis d e d4 r |
  }
}

harmonyBreak = \transpose d' c' \relative bes {
  \repeat volta 2 {
    \repeat unfold 4 { r2 bes\sfz\< | }
  }
}

harmonyCoda = \transpose d' c' \relative d'' { d4\! cis d e | d1 | }

ornamentRunA = { r8 g g16( a) e8 fis16( g) fis( g) fis e d8 | }
ornamentRunB = { r8 g16( a) g8 e fis16( g) fis( g) fis e d8 | }
ornamentTurn = { d8 cis d e fis16( e) fis g fis e d8 | }
ornamentCadence = { d8 cis d e g fis16 e fis4 | }

trumpetTwoFill = \fixed c' { d'8( cis'16 b) cis'8( b16 a) b2 | }
trumpetTwoRiffEnd = \fixed c' { r2 r8 a d'16( cis' b a) | }
trumpetTwoVerseBody = \relative g' {
  \ornamentRunA \ornamentTurn \ornamentRunB \ornamentCadence
  \ornamentRunA \ornamentTurn
  r8 fis~ fis fis fis4 e8 d | d cis d e fis4 r |
  \ornamentRunA \ornamentTurn \ornamentRunB \ornamentCadence
  \ornamentRunA \ornamentTurn
  r8 fis fis fis fis4-> e8 d |
}
trumpetTwoVerseLast = \fixed c' { d8 cis d e fis r \breathe e'8 d'16( cis') | }
trumpetTwoBreakFill = \fixed c' { d'8 cis'16 b cis'8 b16 a b2 }
trumpetTwoHit = \fixed c' { r2 bes'\sfz\< | }
trumpetTwoCoda = \fixed c' { d4\! cis d e | d1 | }

trumpetTwo = \transpose d' c' {
  \repeat volta 4 {
    <>^\markup \italic "2x only, connect from previous phrase"
    \cueNotes \trumpetTwoFill
    \trumpetTwoRiffEnd
  }
  \repeat volta 3 { \trumpetTwoVerseBody \trumpetTwoVerseLast }
  \repeat volta 2 {
    \cueNotes { << \trumpetTwoBreakFill \\ \fixed c' { r2 bes'\sfz\< <>\! } >> | }
    \repeat unfold 3 \trumpetTwoHit
  }
  \trumpetTwoCoda
}

altoTurn = { \cueNotes { fis8 e fis gis a } a16( gis) b( a b a | }
altoCall = { fis8) \cueNotes { b->~ b gis a4 gis8 fis | } }
altoCadence = { \cueNotes { fis8 e fis gis fis } cis'16( d cis b a gis) | }

altoSax = \transpose a' c' {
  \relative a' {
    \repeat volta 4 {
      \cueNotes { a8(^\markup \italic "2x only, connect from previous phrase" gis16 fis) gis8( fis16 e) fis2 | }
      r2 r8 e' a16( gis fis e) |
    }
  }
  \relative b' {
    \repeat volta 3 {
      r8^\markup \italic "melody cues" \cueNotes { b-> b->( gis) a4 gis8 fis | }
      \altoTurn \altoCall \altoCadence
      fis8 \cueNotes { b-> b->( gis) a4 gis8 fis | } \altoTurn \altoCall \altoCadence
      fis8 \cueNotes { b-> b->( gis) a4 gis8 fis | } \altoTurn \altoCall
      \cueNotes { fis8 e fis gis b } cis16( d cis b a gis) |
      fis8 \cueNotes { b-> b->( gis) a4 gis8 fis | } \altoTurn
      fis8) \cueNotes { a a a a4-> gis8 fis | fis8 e fis gis fis4 } b8 a16( gis) |
    }
  }
  \relative a' {
    \repeat volta 2 {
      << \cueNotes { a8\mp_\markup \italic "1x only" gis16 fis gis8 fis16 e fis2 } \\ { r2 f'\sfz\< <>\! } >> |
      \repeat unfold 3 { r2 f\sfz\< | }
    }
    fis,4\! e fis gis | fis1 |
  }
}

bariSax = \transpose a' c {
  \relative fis' {
    \repeat volta 4 {
      fis8.-. fis16->~ fis8 e fis4 r8 e-- |
      fis8.-. fis16->~ fis8 e fis e a16( gis fis e) |
    }
    \repeat volta 3 {
      r2 fis | fis4 gis a2 |
      \repeat unfold 7 { fis2 fis | fis4 gis a2 | }
    }
    \repeat volta 2 {
      \repeat unfold 3 { f2\sfz\< r\! | }
      f1\sfz |
    }
    fis2 gis | fis1 |
  }
}

tenorSax = \transpose d'' c' {
  \relative b' {
    \repeat volta 4 {
      b8.-. b16->~ b8 a b4 r8 a-- |
      b8.-. b16->~ b8 a b a d16( cis b a) |
    }
  }
  \relative fis' {
    \repeat volta 3 {
      r2 fis | fis4 e fis2 | e2 fis | fis4 g fis2 |
      \repeat unfold 3 { fis2 fis | fis4 e fis2 | e2 fis | fis4 g fis2 | }
    }
    \repeat volta 2 {
      \repeat unfold 4 { r2 bes\sfz\< | }
    }
    fis2\! fis | fis1 |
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
    \repeat unfold 3 { aes,2\sfz\< r\! | }
    aes,2\sfz aes\sfz^\markup \italic "slide down to A in Riff" |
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
    \repeat unfold 3 { aes,,2\sfz\< r\! | }
    aes,2\sfz aes\sfz^\markup \italic "gliss up to A in Riff" |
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
