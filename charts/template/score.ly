\version "2.24.1"

% The concert score: each staff writes every pass out, so they line up.
highStaff = {
  \tuneForm
  \rehearsal "A" "melody"
  << \fit \melody \chordsAbove "part" \melodyChords >>
  \bar "|."
}

midStaff = {
  \tuneForm
  \rehearsal "A" "pads"
  \fit \melodyAccompaniment
  \bar "|."
}

bassStaff = {
  \tuneForm
  \rehearsal "A" ""
  \melodyBass
  \bar "|."
}

\stackedScore #`(("High" "treble" ,highStaff) ("Mid" "treble" ,midStaff) ("Bass" "bass" ,bassStaff))
