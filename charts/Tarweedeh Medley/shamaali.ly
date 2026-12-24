\version "2.24.1"

% Shamaali, at concert pitch. High and mid 1 swap the melody and the
% accompaniment within each pass; mid 2 and tenor double the tuba's bass line.

shamaaliForm = {
  \time 4/4
  \songKey bf \minor
  \tempo \markup \column {
    \line { \bold "Shamaali" }
    \line { \normal-text \italic "|: verse · verse :|" }
  }
}

shamaaliVerseMelody = \relative bf' {
  bf8 af bf( c) df ef c df |
  bf8 c bf( af) bf af bf( c) |
  df8 ef c df bf-- bf-^~ bf4 |
  R1 |
}

shamaaliVerseAccompaniment = \relative bf' {
  r8 bf r bf f r f r |
  r8 bf4 af8 r bf r bf |
  f8 r f r gf4 ef |
  df'4 c f, af |
}

% Under both halves of the verse.
shamaaliVerseBass = \relative bf, {
  \repeat volta 2 {
    bf4 r8 bf bf r bf r |
    r8 f4 f8 bf4 r8 bf |
    bf8 r bf r r gf4 gf8 |
    r8 ef4 ef8 df'4 c |
    bf4 r8 bf bf r bf4 |
    r8 f4 f8 r bf4 bf8 |
    bf8 r bf4 r8 gf4 gf8 |
    r8 ef4 ef8 df'4 c |
  }
}
