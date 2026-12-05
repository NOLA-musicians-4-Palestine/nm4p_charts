\version "2.24.1"

introLeadInHigh = \relative ef'' {
  r4 ef8 c d bf af16 g f8 |
}

aHigh = \relative ef'' {
  \repeat volta 4 {
    r2. r8 ef16 d |
    c8 d bf af g4 r |
  }
}

% The B theme, as the trumpets play it in B and the highs in B''.
bMelody = \relative d'' {
  d4 ef ef d8 d~ |
  d8 d ef4 ef2 |
  c4 d d c8 c~ |
  c8 c d4 d r |
  bf4 c c bf8 d~ |
  d8 c4 d8 bf4 af |
}

bHigh = \relative g' {
  \bMelody
  g4 r r2 |
  R1 |
}

% The saxes' melody over the trumpets' fills (stems down).
bPrimeHigh = {
  <<
    \relative d'' {
      d4 ef ef d8 d~ |
      d8 d ef4 ef r |
      c4 d d c8 c~ |
      c8 c d4 d r |
      bf4 c c bf8 d~ |
      d8 c4 d8 bf4 af |
      g4 d'8 f e4\trill c8 ef |
      d4\trill r8 c f ef g ef |
    }
    \\
    \relative f' {
      s1 |
      s2 s8 f8-. g-. af-. |
      s1 |
      s2 s8 d,8-. ef-. f-. |
      s1*4 |
    }
  >>
}

% The melody over the saxes' line (stems down).
bSecondHigh = {
  <<
    \relative d'' {
      d4 ef ef d8 d~ |
      d8 d ef4 ef r |
      c4 d d c8 c~ |
      c8 c d4 d r |
      bf4 c c bf8 d~ |
      d8 c4 d8 bf4 af |
    }
    \\
    \relative d' {
      s1 |
      r8 d8 ef f g f af g |
      s1 |
      r8 c, d ef f ef g f |
      s1*2 |
    }
  >>
}

firstEndingHigh = \relative g' {
  g4 d'8 f e4\trill c8 ef |
  d4\trill r8 c f ef g ef |
}

% Played four times, slowing down, to the final note.
secondEndingHigh = \relative g' {
  \time 3/4
  \repeat volta 4 { g4.^\markup \italic "×4, rit." bf8 af c | }
}

partOneEndHigh = { g'2.\fermata | }

cHigh = \relative g' {
  \repeat volta 2 {
    g8 af g af g4 af |
    bf4 af bf r |
    af4 bf r af |
    af8 bf16 c bf8 af af4 g |
    g8 f4 g8 f4 g |
    af4 g af r |
    f4 af r f |
    ef4 f g r |
  }
}

dHigh = \relative d'' {
  R1 |
  d4( c) c( bf) |
  R1 |
  c4( bf) bf( af) |
  R1 |
  bf4( af) af( g) |
  d'8 ef d c c d c bf |
  bf8 c bf af af bf af g |
  g8 af bf4 r g8 af |
  bf8 c16 d c8 bf bf af g4 |
  d'8 ef d c c d c bf |
  bf8 c bf af af bf af g |
}

% The tag loops the 9th and 10th bars of D, then ends on the first beat of
% that phrase.
tagHigh = \relative g' {
  \repeat volta 3 {
    g8 af bf4 r g8 af |
    bf8 c16 d c8 bf bf af g4 |
  }
  g8 af bf4 r2 |
}

high = {
  \partOneForm
  \rehearsal "Intro" "no percussion"
  \fit << { \introMelody \introLeadInHigh } { s1*6 \break } >>
  \break
  \rehearsal "A" "×4 · drums: Chiftitelli |D-TT-TT-D-D-T---|"
  \fit \aHigh
  \repeat volta 2 {
    \rehearsal "B" "trumpets: melody · repeat: features, else backgrounds"
    \fit \bHigh
    \break
    \rehearsal "B'" "saxes: melody, trumpets: fills (stems down) · everyone on the last 2 bars"
    \lines 2 \fit \bPrimeHigh
    \break
    \rehearsal "B''" "mids: melody · trumpets with them, saxes: stems down"
    \fit << \bSecondHigh { s1*4 \break } >>
    \alternative {
      \fit \firstEndingHigh
      \fit \secondEndingHigh
    }
  }
  \fit \partOneEndHigh
  \textEndMark \markup \italic "optional: taqsim"
  \break
  \partTwoForm
  \rehearsal "C" "drums start: double-time Maksum |DT-TD-T-|"
  \lines 2 \fit \cHigh
  \break
  \rehearsal "D" ""
  \lines 2 \fit \dHigh
  \break
  \rehearsal "Tag" "on cue, at the end of D"
  \fit \tagHigh
  \bar "|."
}
