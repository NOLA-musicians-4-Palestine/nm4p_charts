\version "2.24.1"

% Ana Dammi Falastini, at concert pitch. The verse runs twice, high on the
% melody first and mid second; each role file gives its own form line.

% Time and key, at the start of every role.
anaDammiMeter = {
  \time 4/4
  \songKey "Bayati" bf \phrygian
}

% Starts a role with its form line, in two halves around the chants.
anaDammiForm =
#(define-music-function (first second) (string? string?)
   #{
     \anaDammiMeter
     \tempo \markup \normal-text \italic \column { #(string-append first " · chants ·") #second }
   #})

introFanfare = \fixed c' {
  \repeat volta 2 {
    r4 bf8 \acciaccatura cf'8 bf \acciaccatura bf8 bf r \acciaccatura cf'8 bf \acciaccatura cf'8 bf |
    \acciaccatura bf8 bf8 r r4 \acciaccatura cf'8 bf8 \acciaccatura cf'8 bf \acciaccatura bf8 bf r |
  }
}

introDrone = \relative bf, {
  \repeat volta 2 { bf1~ | bf1 | }
}

introRun = \relative bf {
  r4 bf8 bf cf cf df df |
  ef8 ef f f gf gf af af |
}

introBass = {
  \introDrone
  \relative bf, {
    bf4 r bf r |
    r2. af4 |
  }
}

verseMelody = \relative bf {
  r4 bf8 ef df4 df8 cf |
  bf4 cf df r |
  r4 bf8 ef df4 df8 cf |
  bf4 cf bf r |
  r4 bf8 ef df4 df8 cf |
  bf4 cf df8 ef16 f ef4 |
  r4 f8 f f4 f8 ef |
  df4 f ef r8 ef |
  df4 f ef r8 ef |
  df4 f ef2 |
  r4 df8 df df4 df8 df |
  df4 ef df8 cf bf af |
}

% Punctuation under the verse's first seven bars, which every role plays once.
verseStops = \relative bf {
  bf4 r r2 |
  r2. af4 |
  df4 r r2 |
  r2 bf4 af |
  bf4 r r2 |
  R1 |
  df4 r r2 |
}

verseAnswer = \relative df' {
  df4 f ef r |
  df4 f ef r |
  df4 f ef df8 cf |
  bf4 r r2 |
  R1 |
}

verseStopsEnd = \relative bf {
  R1 |
  bf4 r r2 |
  bf4 r bf bf |
  df4 r r2 |
}

verseRun = \relative af { af8 bf cf df ef f gf af | }

verseBass = \relative bf, {
  \repeat percent 2 { bf4 r bf r | }
  df4 r df r |
  \repeat percent 3 { bf4 r bf r | }
  df4 r df r |
  \repeat percent 3 { df4 r ef r | }
  bf4 r bf r |
  bf4 r af r |
}

bridgeDabkeMelody = \relative bf' {
  \repeat volta 2 {
    bf4 cf8 bf bf4 cf8 bf |
    df4 cf8 bf bf4 cf8 bf |
    bf4 cf8 bf bf4 cf8 bf |
    df8 ef cf bf bf4 cf8 bf |
  }
}

bridgeDabkeDrone = \relative bf, {
  \repeat volta 2 {
    bf1~ |
    bf2. af4 |
    bf1~ |
    bf2. af4 |
  }
}

bridgeDabkeBass = \relative bf, {
  \repeat volta 2 {
    \repeat percent 4 { bf4 r bf r | }
  }
}

bridgeMalfufMelody = \fixed c'' {
  \repeat volta 2 {
    \acciaccatura df8 c8 df \acciaccatura d8 df df \acciaccatura d8 df r f ef |
    ef8 r c r \acciaccatura d8 df df \acciaccatura d8 df r |
  }
  \acciaccatura df8 c8 df \acciaccatura d8 df df \acciaccatura d8 df r f ef |
  ef8 r c r df r f ef |
  ef4 f8 ef ef4 f8 ef |
  ef4 c df8 cf bf, af, |
}

% Grace skips line the score up with the melody's opening graces.
bridgeMalfufOffbeats = \relative bf, {
  \repeat volta 2 {
    \grace s8 r4. bf8-. r4 bf8-. r |
    r4. bf8-. r4 bf8-. r |
  }
  \grace s8 r4. bf8-. r4 bf8-. r |
  r4. bf8-. r4 bf8-. r |
  ef4 r ef r |
  ef4 ef df8 cf bf af |
}

bridgeMalfufBass = \relative df {
  \repeat volta 2 {
    \grace s8 df4 r df r |
    df4 r df r |
  }
  \grace s8 df4 r df r |
  df4 r df r |
  ef4 r ef r |
  ef4 ef ef af, |
}

endingLine = \relative df' {
  r4 df8 df df4 df8 cf |
  bf4 af bf r |
}

endingBass = \relative bf, {
  bf4 r bf r |
  bf4 af bf r |
}
