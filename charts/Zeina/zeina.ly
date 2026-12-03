\version "2.24.1"

% Zeina, at concert pitch. The main line moves between high (A, E) and mid (B,
% D); everyone plays C. The high part's dashed brackets split its line between
% trumpets and saxes.

% Time, key and the form line, at the start of every role.
zeinaForm = {
  \time 4/4
  \songKey d \hijaz
  \tempo \markup \normal-text \italic "Intro ×2 · |: A ×4 · B · C :| · on cue: stop, Malfuf, chants · |: D · E :| · on cue: a mid horn leads back to A (rit.)"
}

% Line breaks of C, D and E, the same in every role.
cLineBreaks = { s1*4 \break }
dLineBreaks = { s1*8 \break }
eLineBreaks = { s1*3 \break s1*3 \break }

% C ends twice: back to A with the pickup, or, on the cue, a stop on the first
% beat that leads into D.
toAMark = { \set Score.repeatCommands = #'((volta "to A")) }
onCueMark = { \set Score.repeatCommands = #'((volta #f) (volta "on cue: stop, then D")) }
endBracketsMark = { \set Score.repeatCommands = #'((volta #f)) }

cLine = \relative d'' {
  d4 c b g8 c~ |
  c8 bf a4 fs d |
  a'4 g fs d8 g~ |
  g8 f ef4 d a |
}

cEndings = {
  \toAMark
  \relative d' { d4 d'16( ef d c d4 c) | }
  \onCueMark
  \relative d' { d4-^ r r2 | }
  \endBracketsMark
}

ritToAMark = {
  \textEndMark \markup \italic "rit., to A"
}
