\version "2.24.1"

% Ya Tal‘aeen, sections B and C, at concert pitch, one block per instrument
% group. B is played sung, then instrumental; C four times, then back to B.

% Time of B, at Ya Tal‘aeen's start in every role.
yaTalaeenForm = {
  \time 7/4
  \songKey bf \minor
}

yaTalaeenBEndMark = \textEndMark \markup \italic "end: hold the last note"

% C's repeats and times, played alongside each role's C: four passes, the 7/4
% fourth ending leading back into B.
yaTalaeenCMarks = {
  \time 5/4
  \set Score.repeatCommands = #'(start-repeat)
  s4*5
  \set Score.repeatCommands = #'((volta "1.–3."))
  s4*5
  \set Score.repeatCommands = #'((volta #f) end-repeat (volta "4."))
  \time 7/4
  s4*7
  \set Score.repeatCommands = #'((volta #f))
  \textEndMark \markup \italic "to B"
}

% Tenor plays it too.
yaTalaeenCMidOne = \relative df {
  df8 f4 f8 gf4 ef8. ef16 df8 ef |
  df8 f4 f8 ef4 bf8 c df ef |
  \relative df { df8 f4 f8 ef4 bf4 c df ef | }
}
