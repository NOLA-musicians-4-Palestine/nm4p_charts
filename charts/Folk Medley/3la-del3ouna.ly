\version "2.24.1"

% 3la Del3ouna, at concert pitch.

delounaForm =
#(define-music-function (stage) (string?)
   #{
     \time 2,2,2 6/4
     \songKey "Bayati" d \phrygian
     % Beam by the 2+2+2 beats to line up with the pulse; LilyPond's default 6/4 beam exceptions would override them.
     \set Timing.beamExceptions = #'()
     \groove "drums: stops on the 1 of each bar"
     \tempo \markup \column {
       \line { \songTitle "3la Del3ouna" }
       \line {
         \normal-text \italic \formLines #`(("March" . "Intro · |: Verse · Chorus :|")
                                            ("Stage" . ,stage))
       }
     }
   #})

% Each role's stage form.
delounaHighStage = "Intro · Verse^mel · Chorus · |: Verse^vox · Chorus :|"
delounaMidStage = "Intro · Verse^acc · Chorus · |: Verse^vox · Chorus :|"
delounaStage = "Intro · Verse · Chorus · |: Verse^vox · Chorus :|"

delounaIntro = \relative c' {
  \repeat volta 2 {
    c8 d d d c d d c d4 d |
    r8 a'16 g f8 g16 f ef8 f16 ef d8 c d4 d |
  }
}

delounaVerseMelody = \relative d' {
  \repeat volta 2 {
    d8 ef f g g g g g f4 ef |
    ef8 f g f16 ef d8 g g ef f8. ef16 d4 |
  }
}

delounaChorus = \relative d' {
  \repeat volta 2 {
    d8 a' a a d, a' a g f4 g |
    f8 g g f16 ef d8 g g ef f8. ef16 d4 |
  }
}

% One bar, looped under the verse; everyone plays the chorus.
delounaVerseAccompaniment = \relative d' {
  r8 d16 d d8 r r d16 d d8 r r d16 d d8 r |
}

delounaIntroBass = \relative d, {
  \repeat volta 2 {
    \repeat percent 2 { d2~ d4. c'8 d4 d | }
  }
}

delounaVerseBass = \relative d, {
  \repeat volta 2 {
    d4. d8 d4. d8 d4. d8 |
    c4. c8 c4. c8 d4. c8 |
  }
}

delounaChorusBass = \relative d, {
  \repeat volta 2 {
    d4. c8 d4. d8 f4 g |
    d4. c8 d4. d8 c4 d |
  }
}
