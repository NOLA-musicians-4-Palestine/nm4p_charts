\version "2.24.1"

% Wein 3a Ramallah, at concert pitch.

weinForm =
#(define-music-function (stage) (string?)
   #{
     \time 2/4
     \songKey "Bayati" d \phrygian
     \malfuf
     \tempo \markup \column {
       \line { \songTitle "Wein 3a Ramallah" }
       \line {
         \normal-text \italic \formLines #`(("March" . "|: Verse · Chorus :|")
                                            ("Stage" . ,stage))
       }
     }
   #})

% Each role's stage form.
weinHighStage = "(Verse · Chorus)^mel · |: (Verse · Chorus)^vox :| · (Verse · Chorus)^mel"
weinMidStage = "(Verse · Chorus)^acc · |: (Verse · Chorus)^vox :| · (Verse · Chorus)^acc"
weinStage = "Verse · Chorus · |: (Verse · Chorus)^vox :| · Verse · Chorus"

weinVerseMelody = \relative f' {
  \repeat volta 2 {
    f4 ef8 c |
    d4 d |
    f4 ef8 c |
    d8 ef f g |
    g8 f g ef |
    f4 ef8 c |
  }
  \alternative {
    { d4 d | }
    { d4 d | }
  }
}

weinChorusMelody = \relative g' {
  \repeat volta 2 {
    g4 g8 g |
    f8 ef d16 bf' a bf |
    g4 g8 g |
    f8 ef d ef16 f |
    g8 f g ef |
    f4 ef8 c |
    d4 d |
  }
}

% The fills answer the held notes of the melody.
weinVerseAccompaniment = \relative c' {
  \repeat volta 2 {
    R2 |
    r8. c16 d8 c |
    R2 |
    d8 ef f g~ |
    g2 |
    R2 |
  }
  \alternative {
    { r8. c,16 d8 c | }
    { r4 d8 ef16 f | }
  }
}

weinChorusAccompaniment = \relative g' {
  \repeat volta 2 {
    g2 |
    f8 ef d4 |
    g2 |
    f8 ef d4 |
    g8 f g ef |
    f4 ef8 c |
    d4 d |
  }
}

weinVerseBass = \relative d, {
  \repeat volta 2 {
    \repeat percent 4 { d8. d'8 r16 d8 | }
    g,8. g'8 r16 g8 |
    f,4 ef |
  }
  \alternative {
    { d8. d'8 r16 d8 | }
    { d,8. d'8 r16 d8 | }
  }
}

weinChorusBass = \relative g, {
  \repeat volta 2 {
    \repeat percent 5 { g8. g'8 r16 g8 | }
    f,4 ef |
    d8. d'8 r16 d8 |
  }
}
