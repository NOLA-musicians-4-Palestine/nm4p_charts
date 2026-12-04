\version "2.24.1"

bass = {
  \bahlamForm
  \rehearsal "Intro" "once only; drums hit on 1 and 4"
  \introBass
  \break
  \maksoumMark
  \rehearsal "A" "2x"
  \partOnly {
    \bassA
    \break
    \bassB
    \break
    \bassC
  }
  \scoreOnly {
    \unfoldRepeats \bassA \bassB \bassC
    \unfoldRepeats \bassA \bassB \bassC
  }
  \break
  \rehearsal "B" "check dynamics: vocals"
  \vocalsBassA
  \break
  \partOnly \vocalsBassB
  \scoreOnly \unfoldRepeats \vocalsBassB
  \break
  \vocalsBassC
  \break
  \partOnly {
    \rehearsal "" "every time: before Chiftitelli and at the end"
    \endingBass
  }
  \scoreOnly {
    \toChiftitelliMark
    \endingBass
    \lastTimeMark
    \endingBass
    \endBracketsMark
  }
  \bar "|."
}
