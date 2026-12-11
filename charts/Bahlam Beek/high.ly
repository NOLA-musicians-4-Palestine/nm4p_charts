\version "2.24.1"

introHigh = \relative c'' {
  r2 r4 c |
  r2 r4 c |
  r2 r4 c |
  r2 r4 c |
}

% The first half of each phrase is the singer alone; the band joins on the second.
vocalsMelodyA = \relative a {
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
  r8 a4 a8 bf4 d8 cs |
  cs4 bf a r |
}

vocalsMelodyB = \relative d' {
  d4 e8 f e4 d |
  f4~ f8 d cs2 |
  cs4 d8 e d4 cs |
  e4~ e8 cs bf2 |
  d4 e8 f e4 d |
  f4~ f8 d cs2 |
  cs4 d8 e d4 cs |
  e4~ e8 cs bf2 |
}

high = {
  \bahlamForm
  \rehearsal "Intro" "once only; drums hit on 1 and 4"
  \fit \introHigh
  \break
  \maksoumMark
  \rehearsal "A" "Melody, 8va when appropriate"
  \lines 2 \fitLow \melodyA
  \break
  \fitLow \melodyB
  \break
  \rehearsal "" "answer the mids' call; optional: everyone on the last response"
  \fitLow \melodyC
  \break
  \rehearsal "A'" "Accompaniment"
  \fit \responsesA
  \break
  \fit \responsesB
  \break
  \rehearsal "" "call, the mids answer; optional: everyone on the last response"
  \fit \responsesC
  \break
  \rehearsal "B Melody" "check dynamics: vocals"
  \lines 2 \fitLow <<
    \vocalsMelodyA
    {
      \textMark \markup \italic "optional: feature one or several players only"
      s1*4
      \textMark \markup \italic "optional: together, octave as felt"
    }
  >>
  \break
  \lines 2 \fitLow <<
    \vocalsMelodyB
    \repeat unfold 2 {
      \textMark \markup \italic "optional: feature"
      s1*2
      \textMark \markup \italic "optional: together"
      s1*2
    }
  >>
  \break
  \fit <<
    \vocalsC
    {
      \textMark \markup \italic "optional: feature or mid only"
      s1*2
      \textMark \markup \italic "optional: octave up"
      s1*2
    }
  >>
  \break
  \fit {
    \toChiftitelliMark
    \finalA
    \lastTimeMark
    \endingHigh
    \endBracketsMark
  }
  \bar "|."
}
