\version "2.24.1"
\language "english"

% Shared chart framework, included first by each chart's config.ly; its note
% names (english: bf, fs) carry over to every chart file.
%
% config.ly names the chart with \song "Title" or \medley "Title" #'("Song" ...),
% which includes each song's file (its title in lowercase, spaces as hyphens,
% punctuation dropped: "Ya Zarif A'tul" is ya-zarif-atul.ly), then sets
% chartVersion, composer and arranger. It ends with \standardArrangement, which
% prints the parts of high.ly, mid.ly and bass.ly, then includes score.ly. Each
% song file holds all of its music at concert pitch, each block with its own
% \pickup and \spill notes, and opens its form with \songKey, which also names
% the key line. Each role file builds its part from the song's music inside
% \form, which places those notes, wrapping each section in \rehearsal (section
% bar and boxed label), \fit (octave free) and \lines (fixed line breaks).
% score.ly builds the score the same way, every pass written out, and prints it
% with \stackedScore. A
% chart with other roles includes its own role files instead, then prints with
% \part per instrument and includes score.ly.

% Note name of a pitch with its accidental, for the maqam line ("Nahawand A").
#(define (pitch-name-markup pitch)
   (let ((letter (string (string-ref "CDEFGAB" (ly:pitch-notename pitch))))
         (alteration (ly:pitch-alteration pitch)))
     (cond ((= alteration FLAT) #{ \markup \concat { #letter \flat } #})
           ((= alteration SHARP) #{ \markup \concat { #letter \sharp } #})
           (else letter))))

\header {
  subtitle = "For Hanoun Brass Band"
  tagline = ##f
}

#(set-global-staff-size 18)

\paper {
  indent = 0
}

\layout {
  \context {
    \Score
    \numericTimeSignature
    \override RehearsalMark.self-alignment-X = #LEFT
    \override MetronomeMark.outside-staff-priority = #2000
    % Form lines and medley song titles start at the staff's left edge, so a
    % title centers on the staff.
    \override MetronomeMark.break-align-symbols = #'(left-edge)
    % Space between the form notes and the first section.
    \override MetronomeMark.outside-staff-padding = #2
    skipBars = ##t
  }
  \context {
    \Voice
    % Splits notes that \delayed carries across a bar line.
    \remove Note_heads_engraver
    \consists Completion_heads_engraver
    \remove Rest_engraver
    \consists Completion_rest_engraver
    \override TextSpanner.style = #'dashed-line
    \override TextSpanner.dash-period = #1.5
    \override TextSpanner.thickness = #2
    \override TextSpanner.bound-details.left.text = \markup \override #'(thickness . 2) \draw-line #'(0 . -1)
    \override TextSpanner.bound-details.right.text = \markup \override #'(thickness . 2) \draw-line #'(0 . -1)
    \override TextSpanner.bound-details.left.padding = #0
    \override TextSpanner.bound-details.right.padding = #0
  }
}

% A song's title inside a medley, centered and larger than the section names
% around it. An invisible rule under it keeps the cues below from sliding up
% beside a short title.
#(define-markup-command (songTitle layout props title) (markup?)
   (let ((width (ly:output-def-lookup layout 'line-width)))
     (interpret-markup layout props
                       #{ \markup \override #(cons 'line-width width) \combine
                          \with-color #white \draw-line #(cons width 0)
                          \fill-line { \fontsize #3 \bold #title } #})))

#(use-modules (ice-9 regex))

% A form line's text, with each "Section^role" set as a superscript; parentheses
% group words, and are dropped around a role: "(Verse · Chorus)^(vox+acc)".
#(define form-role-regexp
   (make-regexp "(\\([^)]*\\)|[^ ^]+)\\^(\\([^)]*\\)|[^ ]+)"))

#(define (strip-parentheses text)
   (if (string-prefix? "(" text) (substring text 1 (1- (string-length text))) text))

#(define (form-words text)
   (let loop ((start 0) (words '()))
     (let* ((match (regexp-exec form-role-regexp text start))
            (plain (string-tokenize (substring text start (if match (match:start match) (string-length text)))))
            (words (append (reverse plain) words)))
       (if match
           (loop (match:end match)
                 (cons (make-concat-markup
                        (list (match:substring match 1)
                              (make-super-markup
                               (strip-parentheses (match:substring match 2)))))
                       words))
           (reverse words)))))

% One form line, or one labelled line per form: \formLines #'(("March" . "…")).
% Long lines wrap at the line width.
#(define-markup-command (formLine layout props text) (string?)
   (interpret-markup layout props (make-wordwrap-markup (form-words text))))

#(define-markup-command (formLines layout props forms) (list?)
   (interpret-markup
    layout props
    (make-column-markup
     (map (lambda (form)
            (make-wordwrap-markup
             (cons (make-bold-markup (string-append (car form) ":"))
                   (form-words (cdr form)))))
          forms))))

% What the drums play from here on, in bold under the staff.
groove =
#(define-music-function (text) (markup?)
   #{
     \once \override Score.TextMark.direction = #DOWN
     \textMark \markup \bold #text
   #})

% An iqa' by name and pattern, written as "Malfuf |D--T--T-|".
iqat =
#(define-music-function (name pattern) (string? string?)
   #{ \groove #(string-append name " |" pattern "|") #})

malfuf = \iqat "Malfuf" "D--T--T-"
maksum = \iqat "Maksum" "DT-TD-T-"
baladi = \iqat "Baladi" "DD-TD-T-"
chiftitelliOne = \iqat "Chiftitelli" "D-TT-TT-D-D-T---"
chiftitelliTwo = \iqat "Chiftitelli" "D--T--T-D---T---"
dabkeOne = \iqat "Dabke" "D--T--T-D--T--T-D---T---"
dabkeTwo = \iqat "Dabke" "D-TTT-D-D-TTT-D-D---T---"
dabkeThree = \iqat "Dabke" "D-D-D-T-D--T--T-"
darij = \iqat "Darij" "DTTDT-"

% Starts a section: a section bar, then the boxed name (omitted when empty)
% and an italic cue; the bar falls on the previous line end.
rehearsal =
#(define-music-function (name label) (string? markup?)
   #{
     \section
     \mark #(if (string-null? name)
                #{ \markup \italic #label #}
                #{ \markup { \box \bold #name \italic #label } #})
   #})

% Splits a section into count lines of equal length with a parallel voice of
% breaks, counting only the bars of a block, not its pickup or spill; \part
% turns automatic breaks off, so every part breaks on the same bars.
lines =
#(define-music-function (count music) (index? ly:music?)
   (let* ((ends (filter-map (lambda (tag) (find-tagged music tag)) '(section-pickup section-spill)))
          (bars (fold (lambda (end total) (ly:moment-sub total (ly:music-length (car end))))
                      (ly:music-length music) ends))
          (step (ly:moment-div bars (ly:make-moment count)))
          (skip (make-music 'SkipEvent 'duration (make-duration-of-length step))))
     #{ << #music { \repeat unfold #(1- count) { #skip \break } } >> #}))

% Marks a section whose octave is free: each part moves it by whole octaves,
% around C5 in treble clef unless that leaves the instrument's range.
fit = #(define-music-function (music) (ly:music?) #{ \tag #'fit #music #})

% Like \fit, in the lowest octave the instrument's range holds.
fitLow = #(define-music-function (music) (ly:music?) #{ \tag #'fit-low #music #})

% Like \fit, in the highest octave the instrument's range holds.
fitHigh = #(define-music-function (music) (ly:music?) #{ \tag #'fit-high #music #})

#(define (rest-like? m)
   (memq (ly:music-property m 'name) '(RestEvent SkipEvent MultiMeasureRestMusic)))

% Rests of plain durations, longest first, that fill length.
#(define (rests-filling length kind)
   (let loop ((left length) (log 0) (out '()))
     (if (or (> log 6) (not (ly:moment<? ZERO-MOMENT left)))
         (reverse out)
         (let ((step (ly:make-moment 1 (expt 2 log))))
           (if (ly:moment<? left step)
               (loop left (1+ log) out)
               (loop (ly:moment-sub left step) log
                     (cons (make-music kind 'duration (ly:make-duration log)) out)))))))

#(define (skip-of length) (make-music 'SkipEvent 'duration (make-duration-of-length length)))

% Turns the rests in the first (or, at-end, last) length of music into skips,
% so other notes can sound there; the music keeps its length. Returns the
% length still to turn, or #f when that edge holds notes.
% Chord or note names printed beside a staff: notes moved over the staff's
% rests may sound over them.
#(define (name-line? music)
   (and (eq? (ly:music-property music 'name) 'ContextSpeccedMusic)
        (memq (ly:music-property music 'context-type) '(ChordNames NoteNames))))

#(define (skip-edge-rests! music length at-end)
   (let ((name (ly:music-property music 'name))
         (element (ly:music-property music 'element))
         (elements (ly:music-property music 'elements)))
     (cond
      ((eq? name 'SequentialMusic)
       (let loop ((todo (if at-end (reverse elements) elements)) (left length) (done '()))
         (define (finish left)
           (let ((in-order (append (reverse done) todo)))
             (ly:music-set-property! music 'elements (if at-end (reverse in-order) in-order))
             left))
         (if (or (null? todo) (not (ly:moment<? ZERO-MOMENT left)))
             (finish left)
             (let* ((m (car todo)) (len (ly:music-length m)))
               (cond
                ((equal? len ZERO-MOMENT) (loop (cdr todo) left (cons m done)))
                ((rest-like? m)
                 (if (ly:moment<? left len)
                     (let ((kind (if (eq? (ly:music-property m 'name) 'SkipEvent) 'SkipEvent 'RestEvent)))
                       (loop (append (reverse (rests-filling (ly:moment-sub len left) kind)) (cdr todo))
                             ZERO-MOMENT (cons (skip-of left) done)))
                     (loop (cdr todo) (ly:moment-sub left len) (cons (skip-of len) done))))
                (else
                 (let ((inner (skip-edge-rests! m left at-end)))
                   (and inner (loop (cdr todo) inner (cons m done))))))))))
      ((eq? name 'SimultaneousMusic)
       (let ((total (ly:music-length music)))
         (and (every (lambda (m)
                       (or (and at-end (not (equal? (ly:music-length m) total)))
                           (name-line? m)
                           (equal? (skip-edge-rests! m length at-end) ZERO-MOMENT)))
                     elements)
              ZERO-MOMENT)))
      ((and (ly:music? element) (null? elements)
            (not (music-is-of-type? music 'repeated-music)))
       (skip-edge-rests! element length at-end))
      (else #f))))

% Marks the notes of a song block that sound before its first downbeat, or
% after its last bar, on the first beats of what follows; \form places them.
pickup = #(define-music-function (music) (ly:music?) #{ \tag #'section-pickup { #music } #})
spill = #(define-music-function (music) (ly:music?) #{ \tag #'section-spill { #music } #})

% The first node tagged tag in music, with the nearest \fit-style node above it.
#(define (find-tagged music tag)
   (let search ((m music) (fit #f))
     (let ((fit (if (any (lambda (t) (memq t '(fit fit-low fit-high))) (ly:music-property m 'tags)) m fit)))
       (if (memq tag (ly:music-property m 'tags))
           (cons m fit)
           (let ((element (ly:music-property m 'element)))
             (or (and (ly:music? element) (search element fit))
                 (any (lambda (e) (search e fit)) (ly:music-property m 'elements))))))))

% Takes the notes tagged tag out of block, keeping them in the block's octave.
#(define (take-end! block tag)
   (let ((found (find-tagged block tag)))
     (and found
          (let* ((node (car found)) (fit (cdr found))
                                    (notes (ly:music-deep-copy node)))
            (ly:music-set-property! node 'elements '())
            (ly:music-set-property! notes 'tags '())
            (if fit
                (let ((group (or (ly:music-property fit 'fit-group #f) (gensym "fit"))))
                  (ly:music-set-property! fit 'fit-group group)
                  (ly:music-set-property! notes 'fit-group group)
                  (ly:music-set-property!
                   notes 'tags (filter (lambda (t) (memq t '(fit fit-low fit-high))) (ly:music-property fit 'tags)))))
            notes))))

% The section before, with notes over its closing rests or as a second voice.
#(define (note-music? m)
   (or (eq? (ly:music-property m 'name) 'NoteEvent)
       (and (eq? (ly:music-property m 'name) 'EventChord)
            (any (lambda (e) (eq? (ly:music-property e 'name) 'NoteEvent))
                 (ly:music-property m 'elements)))))

% Onset of the last note in music, or #f when none can be timed.
#(define (last-note-onset music start)
   (let ((name (ly:music-property music 'name))
         (element (ly:music-property music 'element))
         (elements (ly:music-property music 'elements)))
     (cond
      ((note-music? music) start)
      ((eq? name 'SequentialMusic)
       (let loop ((todo elements) (time start) (found #f))
         (if (null? todo)
             found
             (loop (cdr todo) (ly:moment-add time (ly:music-length (car todo)))
                   (or (last-note-onset (car todo) time) found)))))
      ((eq? name 'SimultaneousMusic)
       (let ((onsets (filter-map (lambda (m) (last-note-onset m start)) elements)))
         (and (pair? onsets) (car (sort onsets (lambda (a b) (ly:moment<? b a)))))))
      ((and (ly:music? element) (null? elements)
            (not (music-is-of-type? music 'repeated-music)))
       (last-note-onset element start))
      (else #f))))

% The section before, with notes over its closing rests; over its last notes,
% the notes play as an upper voice from that last note on.
#(define (with-notes-at-end section notes)
   (let* ((copy (ly:music-deep-copy section))
          (length (ly:music-length section))
          (start (ly:moment-sub length (ly:music-length notes)))
          (lead (skip-of start)))
     (if (equal? (skip-edge-rests! copy (ly:music-length notes) #t) ZERO-MOMENT)
         #{ << $copy { $lead $notes } >> #}
         (let* ((onset (or (last-note-onset section ZERO-MOMENT) start))
                (split (if (ly:moment<? onset start) onset start)))
           #{
             <<
               $section
               { $(skip-of split) \voiceTwo $(skip-of (ly:moment-sub length split)) \oneVoice }
               \new Voice { $(skip-of split) \voiceOne $(skip-of (ly:moment-sub start split)) $notes }
             >>
           #}))))

% The section after, with notes over its opening rests; when it opens on notes
% of its own, those take the beat and the notes are dropped.
#(define (with-notes-at-start section notes)
   (let ((copy (ly:music-deep-copy section)))
     (if (equal? (skip-edge-rests! copy (ly:music-length notes) #f) ZERO-MOMENT)
         #{ << $copy $notes >> #}
         section)))

#(define (timed-leaf? m)
   (memq (ly:music-property m 'name) '(NoteEvent RestEvent SkipEvent EventChord)))

% The rhythmic events of plain music in order, pickup included.
#(define (leaves music)
   (cond
    ((timed-leaf? music) (list music))
    ((ly:music? (ly:music-property music 'element)) (leaves (ly:music-property music 'element)))
    (else (append-map leaves (ly:music-property music 'elements)))))

% The first length of an event, as notes tied to each other, or rests, of
% plain durations.
#(define (event-pieces event length)
   (let loop ((durations (map (lambda (r) (ly:music-property r 'duration))
                              (rests-filling length 'RestEvent)))
              (out '()))
     (if (null? durations)
         (reverse out)
         (let ((piece (ly:music-deep-copy event)))
           (ly:music-set-property! piece 'duration (car durations))
           (if (and (note-music? event) (pair? (cdr durations)))
               (ly:music-set-property!
                piece 'articulations
                (cons (make-music 'TieEvent) (ly:music-property piece 'articulations))))
           (loop (cdr durations) (cons piece out))))))

% Music played later by shift, pickup included, cut to the length of its bars.
delayed =
#(define-music-function (shift music) (ly:duration? ly:music?)
   (let* ((found (find-tagged music 'section-pickup))
          (pickup (if found (ly:music-length (car found)) ZERO-MOMENT))
          (body (ly:moment-sub (ly:music-length music) pickup))
          (lead (ly:moment-sub (ly:music-length (make-music 'SkipEvent 'duration shift)) pickup)))
     (let loop ((todo (leaves music)) (time lead) (kept (reverse (rests-filling lead 'RestEvent))))
       (let ((m (and (pair? todo) (car todo))))
         (if (or (not m) (not (ly:moment<? time body)))
             (make-sequential-music (reverse kept))
             (let ((end (ly:moment-add time (ly:music-length m))))
               (loop (cdr todo) end
                     (if (ly:moment<? body end)
                         (append (reverse (event-pieces m (ly:moment-sub body time))) kept)
                         (cons (ly:music-deep-copy m) kept)))))))))

% A section followed by notes that take the place of its closing rests, for a
% fill inside a block; see with-notes-at-end.
withPickup =
#(define-music-function (music notes) (ly:music? ly:music?) (with-notes-at-end music notes))

% A role's or the score's sections in order: each block's \pickup goes over the
% closing rests of the section before it (or opens the piece as a \partial
% bar), its \spill over the opening rests of the section after it. Blocks
% with ends must sit at the top level of the form.
form =
#(define-music-function (music) (ly:music?)
   (let* ((items (list->vector (map ly:music-deep-copy (ly:music-property music 'elements))))
          (count (vector-length items))
          (timed? (lambda (i) (ly:moment<? ZERO-MOMENT (ly:music-length (vector-ref items i)))))
          (neighbour (lambda (i step)
                       (let loop ((j (+ i step)))
                         (cond ((or (< j 0) (>= j count)) #f)
                               ((timed? j) j)
                               (else (loop (+ j step))))))))
     (do ((i 0 (1+ i))) ((= i count))
       (let ((block (vector-ref items i)))
         (let ((pickup (take-end! block 'section-pickup)))
           (if pickup
               (let ((before (neighbour i -1)))
                 (if before
                     (vector-set! items before (with-notes-at-end (vector-ref items before) pickup))
                     (vector-set! items i
                                  #{ { \partial #(make-duration-of-length (ly:music-length pickup)) #pickup #block } #})))))
         (let ((spill (take-end! block 'section-spill)))
           (if spill
               (let ((after (neighbour i 1)))
                 (if after
                     (vector-set! items after (with-notes-at-start (vector-ref items after) spill))
                     (vector-set! items i #{ { #block #spill } #})))))))
     (make-sequential-music (vector->list items))))

% Diatonic step each clef's sections centre on, counted from middle C: the C in
% the treble staff, the bass staff's middle line.
#(define staff-middle-step '(("treble" . 7) ("bass" . -6)))

% Diatonic distance of a pitch from middle C, ignoring accidentals.
#(define (pitch-step pitch)
   (+ (* 7 (ly:pitch-octave pitch)) (ly:pitch-notename pitch)))

% Pitches of the notes printed on the staff, in time order; chord names are
% skipped since their pitches are not on the staff.
#(define (staff-pitches music)
   (if (and (music-is-of-type? music 'context-specification)
            (eq? (ly:music-property music 'context-type) 'ChordNames))
       '()
       (let ((pitch (ly:music-property music 'pitch))
             (element (ly:music-property music 'element)))
         (append (if (ly:pitch? pitch) (list pitch) '())
                 (if (ly:music? element) (staff-pitches element) '())
                 (append-map staff-pitches (ly:music-property music 'elements))))))

% Comfortable written range of the instruments each part is written for; the
% scores use concert-treble and concert-bass.
#(define instrument-ranges
   `((flute ,(ly:make-pitch 0 0 0) ,(ly:make-pitch 2 5 0))
     (treble-c ,(ly:make-pitch 0 0 0) ,(ly:make-pitch 2 0 0))
     (trumpet ,(ly:make-pitch -1 3 SHARP) ,(ly:make-pitch 2 0 0))
     (horn ,(ly:make-pitch -1 3 SHARP) ,(ly:make-pitch 2 0 0))
     (clarinet ,(ly:make-pitch -1 2 0) ,(ly:make-pitch 2 0 0))
     (bass-clarinet ,(ly:make-pitch -1 2 0) ,(ly:make-pitch 1 4 0))
     (sax ,(ly:make-pitch -1 6 FLAT) ,(ly:make-pitch 2 3 0))
     (trombone ,(ly:make-pitch -2 2 0) ,(ly:make-pitch 0 6 FLAT))
     (tuba ,(ly:make-pitch -3 2 0) ,(ly:make-pitch 0 3 0))
     (eb-tuba-treble ,(ly:make-pitch -1 0 SHARP) ,(ly:make-pitch 2 1 0))
     (bb-tuba-treble ,(ly:make-pitch -1 3 SHARP) ,(ly:make-pitch 2 4 0))
     (concert-treble ,(ly:make-pitch -1 2 0) ,(ly:make-pitch 1 6 FLAT))
     (concert-bass ,(ly:make-pitch -3 2 0) ,(ly:make-pitch 0 3 0))))

% An instrument's written range in semitones from middle C.
% A range with a whole step of slack on each side, so a leading tone just
% outside it neither moves a section nor warns.
#(define (written-range instrument)
   (let ((bounds (assq-ref instrument-ranges instrument)))
     (if (not bounds)
         (ly:error "no range for instrument ~a" instrument))
     (cons (- (ly:pitch-semitones (car bounds)) 2) (+ (ly:pitch-semitones (cadr bounds)) 2))))

% Octave shift for a section placed by \fit, \fitLow or \fitHigh within range.
% When no octave holds every note, takes the one leaving the fewest semitones
% out; print-part then warns.
% The octave shift that brings the average of steps nearest middle-step;
% halfway between two, the lower one.
#(define (average-octave middle-step steps)
   (ceiling (- (/ (- middle-step (/ (apply + steps) (length steps))) 7) 1/2)))

#(define (section-octave placement middle-step pitches range)
   (let* ((steps (map pitch-step pitches))
          (semitones (map ly:pitch-semitones pitches))
          (lowest (apply min semitones))
          (highest (apply max semitones))
          (centred (average-octave middle-step steps))
          (overflow (lambda (k)
                      (+ (max 0 (- (car range) (+ lowest (* 12 k))))
                         (max 0 (- (+ highest (* 12 k)) (cdr range))))))
          (by-closeness (lambda (ks)
                          (sort ks (lambda (a b) (< (abs (- a centred)) (abs (- b centred)))))))
          (shifts (iota 9 -4))
          (fitting (filter (lambda (k) (zero? (overflow k))) shifts)))
     (cond ((null? fitting)
            (car (sort (by-closeness shifts) (lambda (a b) (< (overflow a) (overflow b))))))
           ((eq? placement 'fit-low) (apply min fitting))
           ((eq? placement 'fit-high) (apply max fitting))
           (else (car (by-closeness fitting))))))

#(define (fit-placement m)
   (let ((tags (ly:music-property m 'tags)))
     (find (lambda (tag) (memq tag tags)) '(fit fit-low fit-high))))

% Pitches of each fit group: a block and the pickup or spill \form took out of
% it share one octave.
#(define (fit-group-pitches music)
   (let ((table (make-hash-table)))
     (let walk ((m music))
       (let ((group (ly:music-property m 'fit-group #f)))
         (if (and group (fit-placement m))
             (hashq-set! table group (append (staff-pitches m) (hashq-ref table group '())))))
       (let ((element (ly:music-property m 'element)))
         (if (ly:music? element) (walk element)))
       (for-each walk (ly:music-property m 'elements)))
     table))

% The octave section-octave picks for every \fit section of music together.
#(define (common-octave middle-step range music)
   (let ((pitches (let walk ((m music))
                    (if (eq? (fit-placement m) 'fit)
                        (staff-pitches m)
                        (let ((element (ly:music-property m 'element)))
                          (append (if (ly:music? element) (walk element) '())
                                  (append-map walk (ly:music-property m 'elements))))))))
     (and (pair? pitches) (section-octave 'fit middle-step pitches range))))

% Moves every section tagged by \fit, \fitLow or \fitHigh by whole octaves
% within range, a pair of semitones: \fit sections all take the part's common
% octave, moved by octaves more, so notes a section has outside range warn
% rather than move it alone.
#(define* (center-fit-sections middle-step range music #:optional (octaves 0))
   (let ((groups (fit-group-pitches music))
         (common (+ octaves (or (common-octave middle-step range music) 0))))
     (music-map
      (lambda (m)
        (let* ((placement (fit-placement m))
               (group (ly:music-property m 'fit-group #f))
               (pitches (cond ((not placement) '())
                              (group (hashq-ref groups group))
                              (else (staff-pitches m)))))
          (if (null? pitches)
              m
              (ly:music-transpose
               m (ly:make-pitch (if (eq? placement 'fit)
                                    common
                                    (section-octave placement middle-step pitches range))
                                0 0)))))
      music)))

% Scientific name of a pitch, as "F♯3".
#(define (pitch-label pitch)
   (format #f "~a~a~a"
           (string-ref "CDEFGAB" (ly:pitch-notename pitch))
           (assoc-get (ly:pitch-alteration pitch) `((,FLAT . "♭") (,SHARP . "♯")) "")
           (+ 4 (ly:pitch-octave pitch))))

% Warns when a part still holds notes outside its instrument's written range.
#(define (warn-out-of-range name instrument range music)
   (let* ((pitches (staff-pitches music))
          (outside (filter (lambda (p)
                             (let ((s (ly:pitch-semitones p)))
                               (or (< s (car range)) (> s (cdr range)))))
                           pitches)))
     (if (pair? outside)
         (ly:warning "~a: ~a notes outside the ~a range, such as ~a"
                     name (length outside) instrument (pitch-label (car outside))))))

% A flat sized for running text: the text font has no ♭ glyph, so the music
% font's flat is scaled down and raised to sit beside letters.
#(define text-flat
   (make-raise-markup 0.5 (make-fontsize-markup -3 (make-flat-markup))))

% A part name as markup, with each ♭ drawn as text-flat.
% Splits on a substring: string-split takes a char, and #\♭ (U+266D) loses its
% high byte there, splitting on "m".
#(define (split-on-flat str)
   (let ((at (string-contains str "♭")))
     (if at
         (cons (substring str 0 at)
               (split-on-flat (substring str (+ at (string-length "♭")))))
         (list str))))

#(define (name-markup name)
   (let ((pieces (split-on-flat name)))
     (make-concat-markup
      (cons (car pieces)
            (append-map (lambda (piece) (list text-flat piece))
                        (cdr pieces))))))

% Chord name followed by the optional-chord note.
#(define (optional-chord-name pitches bass inversion context)
   (make-line-markup
    (list (ignatzek-chord-names pitches bass inversion context)
          (make-hspace-markup 1)
          (make-italic-markup "optional, on call"))))

% Marks a chord as optional: \chordsAbove names it with the note above and a
% dashed bracket over the bars it lasts.
optionalChord =
#(define-music-function (chord) (ly:music?)
   #{
     \tag #'optional {
       \set chordNameFunction = #optional-chord-name
       #chord
       \unset chordNameFunction
     }
   #})

% Skips lasting length that draw the dashed bracket styled in \layout; it stops
% a 64th early so it ends before the bar line.
#(define (bracket-skips length)
   (let ((tail (ly:make-moment 1/64)))
     (make-sequential-music
      (list (make-music 'SkipEvent
                        'duration (make-duration-of-length (ly:moment-sub length tail))
                        'articulations (list (make-music 'TextSpanEvent
                                                         'span-direction START)))
            (make-music 'SkipEvent
                        'duration (make-duration-of-length tail)
                        'articulations (list (make-music 'TextSpanEvent
                                                         'span-direction STOP)))))))

% Draws a dashed bracket over music, opened by label in italics. The bracket
% is laid out when the music prints, after \form has moved pickups and spills
% out of it.
dashedBracket =
#(define-music-function (label music) (markup? ly:music?)
   (make-music 'SequentialMusic 'elements (list music) 'bracket-label label))

#(define (expand-brackets music)
   (music-map
    (lambda (m)
      (let ((label (ly:music-property m 'bracket-label #f)))
        (if (not label)
            m
            (let ((inner (make-music 'SequentialMusic 'elements (ly:music-property m 'elements))))
              #{
                <<
                  #inner
                  {
                    \once \override TextSpanner.bound-details.left.text = \markup {
                      \override #'(thickness . 2) \draw-line #'(0 . -1)
                      \italic #label
                    }
                    $(bracket-skips (ly:music-length inner))
                  }
                >>
              #}))))
    music))

% Numbers the bars of a bar repeat only when it runs more than four times, so
% short repeats stay uncluttered.
#(define (count-long-repeats music)
   (music-map
    (lambda (m)
      (if (and (eq? (ly:music-property m 'name) 'PercentRepeatedMusic)
               (> (ly:music-property m 'repeat-count) 4))
          #{ \set Staff.countPercentRepeats = ##t #m \unset Staff.countPercentRepeats #}
          m))
    music))

% Turns chords into skips of the same length, with a bracket over each
% \optionalChord.
#(define (chord-brackets chords)
   (music-map
    (lambda (m)
      (cond
       ((or (music-is-of-type? m 'event-chord) (music-is-of-type? m 'rest-event))
        (make-music 'SkipEvent 'duration (make-duration-of-length (ly:music-length m))))
       ((memq 'optional (ly:music-property m 'tags))
        (bracket-skips (ly:music-length m)))
       (else m)))
    (ly:music-deep-copy chords)))

% Prints chords as names above the staff called staff, with a dashed bracket on
% the staff over each \optionalChord.
chordsAbove =
#(define-music-function (staff chords) (string? ly:music?)
   #{
     <<
       \new ChordNames \with {
         alignAboveContext = #staff
         chordChanges = ##t
         minorChordModifier = \markup "–"
       }
       $chords
       $(chord-brackets chords)
     >>
   #})

% Prints music with the name of each note above the staff called staff, a
% reading aid for bass parts. A name repeats only after a different one, so
% tied notes and octave jumps stay unnamed.
noteNamesAbove =
#(define-music-function (staff music) (string? ly:music?)
   (let ((previous #f)
         (previous-moment #f))
     (define (changed-name pitch context)
       (let ((key (cons (ly:pitch-notename pitch) (ly:pitch-alteration pitch)))
             (now (ly:context-current-moment context)))
         ;; Each \part book replays the same music from moment 0.
         (if (and previous-moment (ly:moment<? now previous-moment))
             (set! previous #f))
         (set! previous-moment now)
         (if (equal? key previous)
             ""
             (begin
              (set! previous key)
              (pitch-name-markup pitch)))))
     #{
       <<
         #music
         \new NoteNames \with {
           alignAboveContext = #staff
           noteNameFunction = #changed-name
         }
         $(without-text-marks (ly:music-deep-copy music))
       >>
     #}))

% Places the \fit sections of a concert-pitch staff for the given clef, as
% \part does after transposing; used by the scores.
centered =
#(define-music-function (clef music) (string? ly:music?)
   (center-fit-sections (assoc-get clef staff-middle-step)
                        (written-range (if (string=? clef "bass") 'concert-bass 'concert-treble))
                        music))

% Key signatures of maqamat the band plays without quarter tones. hijaz leaves
% its raised third out of the signature, so it reads as an accidental; nahawand
% holds the minor signature in a list of its own.
hijaz = #`((0 . ,NATURAL) (1 . ,FLAT) (2 . ,FLAT) (3 . ,NATURAL)
                          (4 . ,NATURAL) (5 . ,FLAT) (6 . ,FLAT))
nahawand = #`((0 . ,NATURAL) (1 . ,NATURAL) (2 . ,FLAT) (3 . ,NATURAL)
                             (4 . ,NATURAL) (5 . ,FLAT) (6 . ,FLAT))

#(define maqam-scales '(hijaz nahawand))

% A scale's name, found by the list itself (eq?) since nahawand and minor hold
% the same accidentals.
#(define (scale-name scale)
   (find (lambda (name) (eq? scale (ly:parser-lookup name)))
         (append maqam-scales '(major minor dorian phrygian lydian mixolydian locrian))))

% A song's key signature, which also names it in the key line: \songKey d \hijaz
% is "Hijaz D", \songKey d \minor "D minor". The maqam the song comes from goes
% first, since LilyPond can't leave out a last optional argument:
% \songKey "Bayati" d \minor is "D minor (orig: Bayati)".
songKey =
#(define-music-function (orig tonic scale) ((string? "") ly:pitch? list?)
   (let ((key #{ \key $tonic $scale #})
         (name (scale-name scale)))
     (if (not name)
         (ly:music-warning key "\\songKey: unknown scale, left out of the key line"))
     (ly:music-set-property! key 'song-key-scale name)
     (ly:music-set-property! key 'song-key-orig orig)
     key))

#(define (song-keys music)
   (filter (lambda (key) (symbol? (ly:music-property key 'song-key-scale)))
           (extract-named-music music 'KeyChangeEvent)))

#(define (song-key-id key)
   (let ((tonic (ly:music-property key 'tonic)))
     (list (ly:pitch-notename tonic) (ly:pitch-alteration tonic)
           (ly:music-property key 'song-key-scale)
           (ly:music-property key 'song-key-orig))))

% Song keys that restate the key before them, as when a medley's next song
% stays in the same key; left out so no signature prints at the boundary.
#(define (without-repeated-keys music)
   (let loop ((keys (song-keys music)) (previous #f) (repeats '()))
     (if (pair? keys)
         (let ((id (song-key-id (car keys))))
           (loop (cdr keys) id (if (equal? id previous) (cons (car keys) repeats) repeats)))
         (if (null? repeats)
             music
             (music-filter (lambda (m) (not (memq m repeats))) music)))))

#(define (song-key-markup key sounding)
   (let* ((tonic (pitch-name-markup
                  (ly:pitch-transpose (ly:music-property key 'tonic)
                                      (ly:pitch-diff (ly:make-pitch 0 0 0) sounding))))
          (scale (ly:music-property key 'song-key-scale))
          (name (if (memq scale maqam-scales)
                    (string-capitalize (symbol->string scale))
                    (symbol->string scale)))
          (orig (ly:music-property key 'song-key-orig)))
     (make-line-markup
      (append (if (memq scale maqam-scales) (list name tonic) (list tonic name))
              (if (string-null? orig) '() (list (string-append "(orig: " orig ")")))))))

% Key line for an instrument: each song's key as it reads it, in song order,
% repeats dropped ("Nahawand G / Hijaz D"); warns when no song has a \songKey.
#(define (key-line-markup music sounding)
   (let ((ids '()) (entries '()))
     (for-each (lambda (key)
                 (let ((id (song-key-id key)))
                   (if (not (member id ids))
                       (begin (set! ids (cons id ids))
                         (set! entries (cons (song-key-markup key sounding) entries))))))
               (song-keys music))
     (if (null? entries)
         (begin (ly:warning "no \\songKey to name in the key line") "")
         (make-line-markup (list-join (reverse entries) "/")))))

#(define (lookup-or name default)
   (let ((value (ly:parser-lookup name)))
     (if (null? value) default value)))

% File of a song, from its title: "Ya Zarif A'tul" is ya-zarif-atul.ly.
#(define (song-file title)
   (string-append
    (list->string
     (filter-map (lambda (c)
                   (cond ((char=? c #\space) #\-)
                         ((or (char-alphabetic? c) (char-numeric? c) (char=? c #\-))
                          (char-downcase c))
                         (else #f)))
                 (string->list title)))
    ".ly"))

#(define (include-files files)
   (ly:parser-include-string
    (string-join (map (lambda (f) (format #f "\\include \"~a\"" f)) files) "\n")))

#(define (name-chart! name songs)
   (ly:parser-define! 'chartName name)
   (ly:parser-define! 'chartSongs songs)
   (include-files (map song-file songs)))

% Names a single-song chart after its song and includes the song's file.
song = #(define-void-function (title) (string?) (name-chart! title (list title)))

% Names a medley chart, lists its songs under the title and includes their files.
medley =
#(define-void-function (title songs) (string? list?) (name-chart! title songs))

% Marks a chart as a draft of a version: chartVersion = \draft "2026-12-03".
draft = #(define-scheme-function (date) (string?) (cons 'draft date))

#(define (version-markup version)
   (if (pair? version)
       (markup "Version" (cdr version) #:bold "DRAFT")
       (markup "Version" version)))

% Header fields every book of a chart shares, from \song or \medley,
% chartVersion, composer and arranger.
#(define (chart-header-fields)
   (let ((songs (ly:parser-lookup 'chartSongs))
         (arranger (lookup-or 'arranger "")))
     `((title . ,(ly:parser-lookup 'chartName))
       (subsubtitle . ,(if (> (length songs) 1) (string-join songs " / ") ""))
       (composer . ,(lookup-or 'composer ""))
       (arranger . ,(if (string-null? arranger) "" (string-append "arr. " arranger)))
       (opus . ,(version-markup (lookup-or 'chartVersion ""))))))

#(define (set-chart-header! book)
   (let ((header (ly:book-header book)))
     (for-each (lambda (field) (module-define! header (car field) (cdr field)))
               (chart-header-fields))
     book))

% True when music starts inside a volta repeat, skipping the zero-length
% settings (time, key, marks) that come before its first note.
#(define (opens-on-volta? music)
   (let ((name (ly:music-property music 'name))
         (element (ly:music-property music 'element)))
     (cond ((eq? name 'VoltaRepeatedMusic) #t)
           ((eq? name 'SequentialMusic)
            (let loop ((elements (ly:music-property music 'elements)))
              (cond ((null? elements) #f)
                    ((opens-on-volta? (car elements)) #t)
                    ((ly:moment<? ZERO-MOMENT (ly:music-length (car elements))) #f)
                    (else (loop (cdr elements))))))
           ((eq? name 'SimultaneousMusic)
            (any opens-on-volta? (ly:music-property music 'elements)))
           ((ly:music? element) (opens-on-volta? element))
           (else #f))))

% LilyPond leaves out a start-repeat bar at the very beginning; this prints it.
#(define (with-opening-repeat music)
   (if (opens-on-volta? music) #{ \bar ".|:" $music #} music))

#(define (print-book book) (toplevel-book-handler (set-chart-header! book)))

% Prints one instrument as a one-page book named "<chartName> - <name>", with ♭
% spelled b in the filename. sounding is the concert pitch class heard when the
% instrument reads a written c; instrument names its written range in
% instrument-ranges; note, when given, prints top left. A chart's partOctaves
% moves a named part's \fit sections by whole octaves from the common octave.
%
% Hands its book to the top-level handler: LilyPond 2.26 rejects a \book
% returned by a function at top level.
#(define* (print-part name instrument clef sounding music #:optional (note ""))
   (let* ((range (written-range instrument))
          (octaves (assoc-get name (lookup-or 'partOctaves '()) 0))
          (written (center-fit-sections
                    (assoc-get clef staff-middle-step)
                    range
                    #{ \transpose #sounding c' $(count-long-repeats (expand-brackets music)) #}
                    octaves)))
     (warn-out-of-range name instrument range written)
     (print-book
      #{
        \book {
          \paper { page-count = 1 }
          \bookOutputName #(string-append
                            (ly:parser-lookup 'chartName)
                            " - "
                            (string-map (lambda (c) (if (char=? c #\♭) #\b c)) name))
          \header {
            instrument = #(name-markup name)
            meter = #(key-line-markup music sounding)
            poet = #note
          }
          \score {
            \new Staff = "part" {
              \clef #clef
              \autoLineBreaksOff
              #(with-opening-repeat (without-repeated-keys written))
            }
          }
        }
      #})))

% One instrument's part; see print-part.
part =
#(define-void-function (name instrument clef sounding music)
   (string? symbol? string? ly:pitch? ly:music?)
   (print-part name instrument clef sounding music))

% The parts every high or mid role prints, with the instrument whose range each
% is held to: treble clef in C, B♭, E♭ and F, and a bass clef part that never
% transposes.
#(define standard-parts
   `(("C" treble-c "treble" ,(ly:make-pitch 0 0 0))
     ("B♭" trumpet "treble" ,(ly:make-pitch -1 6 FLAT))
     ("E♭" sax "treble" ,(ly:make-pitch -1 2 FLAT))
     ("F" horn "treble" ,(ly:make-pitch -1 3 0))
     ("Bass Clef" trombone "bass" ,(ly:make-pitch 0 0 0))))

#(define (print-standard-parts role music note)
   (for-each (lambda (spec)
               (apply print-part (string-append role " " (car spec)) (append (cdr spec) (list music note))))
             standard-parts))

% Bass C reads the line at concert pitch; the treble parts read it as treble
% clef tubas, E♭ an octave and a major sixth above, B♭ two octaves and a major
% second above.
#(define (print-bass-parts music note)
   (print-part "Bass C" 'tuba "bass" (ly:make-pitch 0 0 0) music note)
   (print-part "Bass E♭" 'eb-tuba-treble "treble" (ly:make-pitch -2 2 FLAT) music note)
   (print-part "Bass B♭" 'bb-tuba-treble "treble" (ly:make-pitch -3 6 FLAT) music note))

#(define (without-text-marks music)
   (music-filter (lambda (m) (not (memq (ly:music-property m 'name) '(TextMarkEvent))))
                 music))

% Points the \chordsAbove and \noteNamesAbove of a part, written for the staff
% "part", at the score staff id instead.
#(define (aligned-to id music)
   (music-map
    (lambda (m)
      (let ((operations (ly:music-property m 'property-operations)))
        (if (pair? operations)
            (ly:music-set-property!
             m 'property-operations
             (map (lambda (op)
                    (if (and (eq? (cadr op) 'alignAboveContext) (equal? (caddr op) "part"))
                        (list (car op) (cadr op) id)
                        op))
                  operations)))
        m))
    music))

#(define (score-staff name clef music)
   (let ((id (string-downcase name)))
     #{
       \new Staff = #id \with { instrumentName = #name shortInstrumentName = #name } {
         \clef #clef
         \centered #clef #(with-opening-repeat (without-repeated-keys (aligned-to id (ly:music-deep-copy music))))
       }
     #}))

% The concert-pitch score: the parts stacked, one staff per (name clef music),
% so their sections must line up bar for bar; the build warns when they differ
% in length. Section labels print on each staff, other marks once.
#(define (print-score staves)
   (if (not (apply equal? (map (lambda (staff) (ly:music-length (caddr staff)))
                               staves)))
       (ly:warning "the score's staves differ in length; they need to line up"))
   (print-book
    #{
      \book {
        \bookOutputName #(string-append (ly:parser-lookup 'chartName) " - Score")
        \header {
          instrument = "Score"
          meter = #(key-line-markup (caddr (car staves)) (ly:make-pitch -1 0 0))
        }
        \score {
          #(make-simultaneous-music
            (map (lambda (staff first?)
                   (let ((music (count-long-repeats (expand-brackets (caddr staff)))))
                     (score-staff (car staff) (cadr staff)
                                  (if first? music (without-text-marks music)))))
                 staves
                 (cons #t (map (const #f) (cdr staves)))))
          \layout {
            indent = 12
            short-indent = 10
            \context { \Score \remove Mark_engraver \remove Mark_tracking_translator }
            \context { \Staff \consists Mark_engraver \consists Mark_tracking_translator }
          }
        }
      }
    #}))

% Includes high.ly, mid.ly and bass.ly, prints every part from the variables
% high, mid and bass they define, then includes score.ly. Optional highNote,
% midNote and bassNote print top left on that role's parts.
standardArrangement =
#(define-void-function () ()
   (ly:parser-include-string
    "\\include \"high.ly\" \\include \"mid.ly\" \\include \"bass.ly\" \\printStandardParts \\include \"score.ly\""))

% Runs once the role files are parsed: an include only takes effect after the
% command that queued it.
printStandardParts =
#(define-void-function () ()
   (print-standard-parts "High" (ly:parser-lookup 'high) (lookup-or 'highNote ""))
   (print-standard-parts "Mid" (ly:parser-lookup 'mid) (lookup-or 'midNote ""))
   (print-bass-parts (ly:parser-lookup 'bass) (lookup-or 'bassNote "")))

% The concert-pitch score, called by each chart's score.ly with its staves: a
% list of (name clef music), as #`(("High" "treble" ,highStaff) ("Bass" "bass"
% ,bassStaff)). Each staff writes every pass out, built from the song's music
% apart from the parts, so they line up bar for bar.
stackedScore = #(define-void-function (staves) (list?) (print-score staves))
