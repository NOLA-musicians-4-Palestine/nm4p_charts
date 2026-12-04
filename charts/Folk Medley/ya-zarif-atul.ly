\version "2.24.1"

% Ya Zarif A'tul and its interlude, at concert pitch.

yaZarifForm =
#(define-music-function (stage) (string?)
   #{
     \time 2,2,2 6/4
     % Bayati played without its half-flat: the E is an E♭.
     \songKey "Bayati" d \phrygian
     % Beam by the 2+2+2 beats to line up with the pulse; LilyPond's default 6/4 beam exceptions would override them.
     \set Timing.beamExceptions = #'()
     \dabkeOne
     \tempo \markup \column {
       \line { \songTitle "Ya Zarif A'tul" }
       \line {
         \normal-text \italic \formLines #`(("March" . "Intro · |: Verse :| · Interlude")
                                            ("Stage" . ,stage))
       }
     }
   #})

% Each role's stage form.
yaZarifHighStage = "Intro · |: Verse^mel · Verse^vox :| · Verse^mel · Interlude"
yaZarifMidStage = "Intro · |: Verse^acc · Verse^vox :| · Verse^acc · Interlude"
yaZarifStage = "Intro · |: Verse · Verse^vox :| · Verse · Interlude"

yaZarifVerseMelody = \relative c' {
  \repeat volta 2 {
    c8 d d d ef4 f8 f ef ef d4 |
    c8 d d d ef4 f8 f ef ef d4 |
    g8 g g g g4 g8 g f f ef4 |
    c8 d d d ef4 f8 f ef ef d4 |
  }
}

yaZarifVerseAccompanimentOne = \relative d' {
  \repeat volta 2 {
    r8. d16 r8 d r8. d16 r8 d r4 f16 g ef d |
    r8. d16 r8 d r8. d16 r8 d r4 f16 g a bf |
    r8. g16 r8 g r8. g16 r8 g r4 f16 g ef d |
    r8. d16 r8 d r8. d16 r8 d r2 |
  }
}

yaZarifVerseAccompanimentTwo = \relative d' {
  \repeat volta 2 {
    r8. d16 r8 d r8. d16 r8 d c4 d |
    r8. d16 r8 d r8. d16 r8 d c4 d8 ef16 f |
    g2 r8. g16 r8 g f4 ef8 c |
    d2 r8. d16 r8 d c4 d |
  }
}

yaZarifVerseBass = \relative d, {
  \repeat volta 2 {
    d8. d'16~ d4 d,8. d'16~ d4 c d |
    d,8. d'16~ d4 d,8. d'16~ d4 c d |
    g,8. g'16~ g4 g,8. g'16~ g4 f ef |
    d,8. d'16~ d4 d,8. d'16~ d4 c d |
  }
}

interludeForm = {
  \time 2/4
  \rehearsal "Interlude" ""
}

interludeMelody = \relative d' {
  \repeat volta 2 {
    d8 ef16 c d8 c |
    d8 ef16 c d8 c |
    d8 ef16 c d8 c |
  }
  \alternative {
    { d8 ef f16 g f ef | }
    { d8 ef f g16 a | }
  }
  g8. f16 g8 f |
  g8. f16 g8 f |
  g8. f16 g8 f |
  g8 a bf16 c bf a |
  g2\fermata |
}

interludeAccompaniment = \relative d'' {
  \repeat volta 2 {
    d8 r4 c8 |
    d8 r4 c8 |
    d8 r4 c8 |
  }
  \alternative {
    { d8 r c ef | }
    { d8 r4 f,8 | }
  }
  g8 r4 f8 |
  g8 r4 f8 |
  g8 r4 f8 |
  g8 r f a |
  g2\fermata |
}

interludeBass = \relative d, {
  \repeat volta 2 {
    \repeat percent 3 { d4 d | }
  }
  \alternative {
    { d4 c8 ef | }
    { d4 d8 f | }
  }
  \repeat percent 4 { g4 g | }
  g2\fermata |
}
