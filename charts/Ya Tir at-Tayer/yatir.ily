\version "2.24.1"

% Ya Tir at-Tayer, at concert pitch, after the Rude Mechanical Orchestra
% arrangement in Original Arrangement/original.ily. Mids carry the intro and
% the sung verse; everyone plays the instrumental verse.

formStart = {
  \time 4/4
  \key a \minor
  \tempo \markup \normal-text \italic "|: Intro · Vocals · Instrumental :| · ending on the 2nd · Drum break on cue"
}

% Verse repeat and endings, laid on a skip voice in the role files; it also
% closes the Intro repeat. Bar 18 returns to the Vocals or, after the 2nd
% time, to the Intro; the 4th time ends the tune.
verseMarks = {
  \set Score.repeatCommands = #'(end-repeat start-repeat)
  \repeat unfold 3 { s1*4 \break }
  s1*3
  \set Score.repeatCommands = #'((volta "1.–3."))
  s1
  \set Score.repeatCommands = #'((volta #f) end-repeat (volta "4."))
  \textEndMark \markup \italic "2nd time: to Intro"
  s1*2
}

intro = \fixed c {
  \repeat volta 4 {
    a8.-. a16->~ a8 g a4 r8 g-- |
    a8.-. a16->~ a8 g a r r4 |
  }
}

% High joins the Intro on the run that closes each riff, as the original melody did.
introHigh = \fixed c' {
  \repeat volta 4 {
    R1 |
    r2 r8 g c'16( b a g) |
  }
}

verseCall = { r8 <d f> q( <b, d>) <c e>4 <b, d>8 <a, c> | }
verseTurn = { <a, c>8 <g, b,> <a, c> <b, d> <c e>4 <b, d>8 <c e> | }
verseCadence = { <a, c>8 <g, b,> <a, c> <b, d> <d f> <c e>16 <b, d> <c e>4 | }
verseEnd = { <a, c>8 <g, b,> <a, c> <b, d> <a, c>4 r | }

verseHigh = \fixed c'' {
  \verseCall \verseTurn \verseCall \verseCadence
  \verseCall \verseTurn \verseCall \verseEnd
  \verseCall \verseTurn \verseCall \verseCadence
  \verseCall \verseTurn
  r8 <c e> q q q4-> <b, d>8 <a, c> |
  \verseEnd
}

answerTurn = { s2 s8 c16( b, d c d c | }
answerCall = { a,8) s s4 s2 | }
answerFree = { a,8 s s4 s2 | }
answerCadence = { s2 s8 e16( f e d c b,) | }

answers = \fixed c' {
  s1 | \answerTurn \answerCall \answerCadence
  \answerFree \answerTurn \answerCall \answerCadence
  \answerFree \answerTurn \answerCall \answerCadence
  \answerFree \answerTurn \answerCall
  s2 s4 d8 c16( b,) |
}

padTurn = { <e a>4 <d b> <e c'>2 | <d a>2 <e a> | <e a>4 <f b> <e c'>2 | }

pads = \fixed c {
  r2 <e a> | \padTurn
  \repeat unfold 3 { <e a>2 q | \padTurn }
}

verseMid = << \answers \\ \pads >>

ostinato = { a,8.-. a,16~ a,8 g, }
ostinatoC = { c8.-. c16~ c8 g, }
bassTurn = {
  \ostinato \ostinatoC |
  d8.-. d16~ d8 a, \ostinatoC |
  f,4 g, \ostinato |
}

verseBass = \fixed c {
  r2 \ostinato | \bassTurn
  \ostinato \ostinato | \bassTurn
  \ostinato \ostinato | \bassTurn
  \ostinato \ostinato |
  \ostinato \ostinatoC |
  d8.-. d16~ d8 a, \ostinatoC |
  f,4 g, \ostinato |
}

codaHigh = \fixed c'' { <a, c>4\! <g, b,> <a, c> <b, d> | <a, c>1 | }
codaMid = \fixed c { <a e'>2\! <b e'> | <a e'>1 | }
codaBass = \fixed c { a,2 b, | a,1 | }

% Played on cue, the hits on the repeat only.
drumBreakHits = \fixed c {
  \repeat volta 2 {
    \repeat unfold 4 { r2 aes\sfz\< | }
  }
  <>\!
}

drumBreakHigh = \transpose c c' \drumBreakHits

drumBreakBass = \fixed c {
  \repeat volta 2 {
    \repeat unfold 4 { aes,2\sfz\< r\! | }
  }
}

% Also closes the verse's last bracket.
breakMarks = {
  \set Score.repeatCommands = #'((volta #f) start-repeat)
  s1*4
  \textEndMark \markup \italic "to Intro"
}
