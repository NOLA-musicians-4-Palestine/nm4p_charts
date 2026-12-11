\version "2.24.1"

% The run that closes A, into B.
aRun = \relative af { af8 bf cf df ef f gf af | }

introMid = {
  \relative bf, {
    \repeat volta 2 { bf1~ | bf1 | }
  }
  \transpose c' c \introRun
}

aMid = {
  \relative bf {
    bf4 r r2 |
    r2. af,4 |
    df4 r r2 |
    r2 bf4 af |
    bf4 r r2 |
    R1 |
    df4 r r2 |
    R1 |
    bf4 r r2 |
    bf4 r bf bf |
    df4 r r2 |
  }
  \transpose c' c \aRun
}

cMid = \relative bf, {
  \repeat volta 2 {
    bf1~ |
    bf2. af4 |
    bf1~ |
    bf2. af4 |
  }
}

dMid = \relative bf, {
  \repeat volta 2 {
    r4. bf8-. r4 bf8-. r |
    r4. bf8-. r4 bf8-. r |
  }
  r4. bf8-. r4 bf8-. r |
  r4. bf8-. r4 bf8-. r |
  ef4 r ef r |
  ef4 ef df8 cf bf af |
}

mid = {
  \anaDammiForm
  \rehearsal "Intro" "on cue · drums: Dabke |D-D-D-T-D--T--T-|"
  \fit \introMid
  \break
  \rehearsal "A" "Stops · drums: stops with the band"
  \lines 3 \fit \aMid
  \break
  \rehearsal "B" \markup { \musicglyph "scripts.segno" "Melody · drums: Malfuf |D--T--T-|" }
  \lines 3 \fit \themeMelody
  \break
  \rehearsal "C" "Accompaniment · drums: Dabke"
  \fit \cMid
  \break
  \rehearsal "D" "Accompaniment · drums: Malfuf"
  \dGraceSkip
  \lines 2 \fit \dMid
  \dsMark
  \break
  \rehearsal "Ending" "last time"
  \fit \endingLine
  \bar "|."
}
