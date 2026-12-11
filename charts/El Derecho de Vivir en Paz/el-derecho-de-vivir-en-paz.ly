\version "2.24.1"

% El Derecho de Vivir en Paz at concert pitch, from the band's PDF parts.

% Time, key and the form line, at the start of every role.
derechoForm = {
  \time 3/4
  \songKey d \minor
  \tempo \markup \column {
    \line { "Waltz" }
    \vspace #0.3
    \line { \normal-text \italic "|: Intro :| · |: A :| · B · C · D.S. · |: A :| · B · C to Fine" }
  }
}

% A's label: the segno the D.S. comes back to.
segnoLabel = \markup \musicglyph "scripts.segno"

% The end of C on the way back; the bar after it leads into the D.S.
fineMark = { \bar "||" \textEndMark \markup \italic "Fine" }

dsMark = { \textEndMark \markup \italic "D.S. al Fine" \bar "|." }
