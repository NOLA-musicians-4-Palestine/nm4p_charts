\version "2.24.1"

% Pads under the tune.
tuneMid = \relative d' {
  <d g>1 | <ef g> | <d g> | <d g> |
}

mid = {
  \tuneForm
  \rehearsal "A" "pads"
  \lines 2 \fit \tuneMid
  \bar "|."
}
