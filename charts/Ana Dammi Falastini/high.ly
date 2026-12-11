\version "2.24.1"

introHigh = \fixed c' {
  \repeat volta 2 {
    r4 \acciaccatura cf'8 bf8 \acciaccatura cf'8 bf \acciaccatura bf8 bf r \acciaccatura cf'8 bf \acciaccatura cf'8 bf |
    \acciaccatura bf8 bf8 r r4 \acciaccatura cf'8 bf8 \acciaccatura cf'8 bf \acciaccatura bf8 bf r |
  }
}

bHigh = \relative bf' {
  bf4 r r2 |
  r2. af4 |
  df4 r r2 |
  r2 bf4 af |
  bf4 r r2 |
  R1 |
  df4 r r2 |
  df4 f ef r |
  df4 f ef r |
  df4 f ef df8 cf |
  bf4 r r2 |
  R1 |
}

cHigh = \relative bf' {
  \repeat volta 2 {
    bf4 cf8 bf bf4 cf8 bf |
    df4 cf8 bf bf4 cf8 bf |
    bf4 cf8 bf bf4 cf8 bf |
    df8 ef cf bf bf4 cf8 bf |
  }
}

dHigh = \fixed c'' {
  \repeat volta 2 {
    \acciaccatura df8 c8 df \acciaccatura d8 df df \acciaccatura d8 df r f ef |
    ef8 r c r \acciaccatura d8 df df \acciaccatura d8 df r |
  }
  \acciaccatura df8 c8 df \acciaccatura d8 df df \acciaccatura d8 df r f ef |
  ef8 r c r df r f ef |
  ef4 f8 ef ef4 f8 ef |
  ef4 c df8 cf bf, af, |
}

high = {
  \anaDammiForm
  \rehearsal "Intro" "on cue · drums: Dabke |D-D-D-T-D--T--T-|"
  \fit { \introHigh \introRun }
  \break
  \rehearsal "A" "Melody · after chants, vocals take it · drums: stops with the band"
  \lines 3 \fit \themeMelody
  \break
  \rehearsal "B" \markup { \musicglyph "scripts.segno" "Accompaniment · drums: Malfuf |D--T--T-|" }
  \lines 3 \fit \bHigh
  \break
  \rehearsal "C" "Melody, a little trill on the quarter notes · drums: Dabke"
  \fit \cHigh
  \break
  \rehearsal "D" "Melody · drums: Malfuf"
  \lines 2 \fit \dHigh
  \dsMark
  \break
  \rehearsal "Ending" "last time"
  \fit \endingLine
  \bar "|."
}
