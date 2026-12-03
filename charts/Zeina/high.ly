\version "2.24.1"

introHigh = \relative bf' {
  \repeat volta 2 {
    \dashedBracket "Trumpets" {
      <bf d>4 <c ef> <a c> <c ef> |
      r8 <bf d> r <a c> r <g bf> r <fs a> |
      <bf d>4 <c ef> <a c> <c ef> |
      <bf d>4
    }
    \dashedBracket "Saxes" { f e2\trill | }
    \dashedBracket "Trumpets" {
      <bf' d>4 <c ef> <a c> <c ef> |
      r8 <bf d> r <a c> r <g bf> r <fs a> |
      <bf d>4 <c ef> <a c> <c ef> |
      <bf d>4
    }
    \dashedBracket "Saxes" { g d r | }
  }
}

aHigh = \relative d' {
  \repeat volta 4 {
    \dashedBracket "Trumpets" {
      d4 c d ef |
      fs8 g g fs ef4 fs8 g |
      ef8 d c4 ef16 fs ef d ef4 |
      d4
    }
    \dashedBracket "Saxes" { d'16 ef d c d4( c) | }
  }
}

bHigh = \relative bf {
  \omit PercentRepeatCounter
  \repeat percent 4 { r2 r4 <bf d g> | }
  \undo \omit PercentRepeatCounter
  r4 bf' a g |
  fs4 r r2 |
  r4 a g fs |
  ef4 r r2 |
  r4 bf' a g |
  fs4 r r2 |
  r4 a g fs |
  ef4 r r2 |
}

cHigh = {
  \cLine
  \relative ef' {
    ef8 d c4 fs8 ef d4 |
    g8 fs ef4 a8 g fs4 |
    g8 fs ef g fs ef ef d |
  }
}

dHigh = {
  \repeat volta 2 {
    \relative d' {
      \omit PercentRepeatCounter
      \repeat percent 5 { r4 d8-. d-. r4 d8-. d-. | }
      \undo \omit PercentRepeatCounter
    }
  }
  \alternative {
    {
      \relative d' {
        r4 d8-. d-. r4 d8-. d-. | r4 d8-. d-. r4 d8-. d-. | r2 d'8 d d4 |
      }
    }
    {
      \relative d' {
        r4 d8-. d-. r4 d8-. d-. | r4 d8-. d-. r4 d8-. d-. | r8
        \dashedBracket "Trumpets" { d8 ef fs g a bf c | }
      }
    }
  }
}

eHigh = {
  \repeat volta 2 {
    \relative d'' {
      \dashedBracket "Trumpets" { d2 c4 b | c4 }
      \dashedBracket "Saxes" { a8 bf a bf a bf | }
      \dashedBracket "Trumpets" { c2 bf4 a | bf4 }
      \dashedBracket "Saxes" { g8 a g a g a | }
      \dashedBracket "Trumpets" { bf2 a4 g | a4 }
      \dashedBracket "Saxes" { fs8 g fs g fs g | }
    }
  }
  \alternative {
    {
      \relative a' {
        \dashedBracket "Trumpets" { a4 bf c bf8 a | bf4 }
        \dashedBracket "Saxes" { g fs8 f fs4 | }
      }
    }
    {
      \relative a' {
        \dashedBracket "Trumpets" { a4 g fs ef | d4 }
        \dashedBracket "All" { ef8 fs ef d c4 | }
      }
    }
  }
}

high = {
  \zeinaForm
  \rehearsal "Intro" "×2 · 1st time no drums or tubas · lower harmony only on repeat"
  \lines 2 \fit \introHigh
  \break
  \rehearsal "A" "×4 · Melody · drums: Baladi |DD-TD-T-|, heavy feeling"
  \fitLow \aHigh
  \break
  \rehearsal "B" "Accompaniment"
  \lines 2 \fit \bHigh
  \break
  \rehearsal "C" "All"
  \fit << { \cHigh \cEndings } \cLineBreaks >>
  \break
  \rehearsal "D" "Accompaniment · drums: Malfuf |D--T--T-|"
  \fitLow << \dHigh \dLineBreaks >>
  \break
  \rehearsal "E" "Melody"
  \fit << \eHigh \eLineBreaks >>
  \ritToAMark
  \bar "|."
}
