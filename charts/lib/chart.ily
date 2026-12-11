\version "2.24.1"
\language "english"

% Shared chart framework, included first by each chart's config.ly; its note
% names (english: bf, fs) carry over to every chart file.
%
% config.ly names the chart with \song "Title" or \medley "Title" #'("Song" ...),
% which includes each song's file (its title in lowercase, spaces as hyphens,
% punctuation dropped: "Ya Zarif A'tul" is ya-zarif-atul.ly), then sets
% chartVersion, composer and arranger. It ends with \standardArrangement, which
% includes high.ly, mid.ly and bass.ly and prints every part and the score. Each
% song file holds what several roles share and opens its form with \songKey,
% which also names the key line. Each role file holds the music only its role
% plays and builds its form from it, wrapping each section in \rehearsal
% (section bar and boxed label), \fit (octave free) and \lines (fixed line
% breaks). A chart with other roles includes its own role files instead, then
% prints with \part per instrument and \stackedScore.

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
    % Space between the form notes and the first section.
    \override MetronomeMark.outside-staff-padding = #2
    skipBars = ##t
  }
  \context {
    \Staff
    countPercentRepeats = ##t
  }
  \context {
    \Voice
    \override TextSpanner.style = #'dashed-line
    \override TextSpanner.dash-period = #1.5
    \override TextSpanner.thickness = #2
    \override TextSpanner.bound-details.left.text = \markup \override #'(thickness . 2) \draw-line #'(0 . -1)
    \override TextSpanner.bound-details.right.text = \markup \override #'(thickness . 2) \draw-line #'(0 . -1)
    \override TextSpanner.bound-details.left.padding = #0
    \override TextSpanner.bound-details.right.padding = #0
  }
}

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
% breaks; \part turns automatic breaks off, so every part breaks on the same bars.
lines =
#(define-music-function (count music) (index? ly:music?)
   (let* ((step (ly:moment-div (ly:music-length music) (ly:make-moment count)))
          (skip (make-music 'SkipEvent 'duration (make-duration-of-length step))))
     #{ << #music { \repeat unfold #(1- count) { #skip \break } } >> #}))

% Marks a section whose octave is free: each part moves it by whole octaves,
% centred on the staff unless that leaves the instrument's range.
fit = #(define-music-function (music) (ly:music?) #{ \tag #'fit #music #})

% Like \fit, in the lowest octave the instrument's range holds.
fitLow = #(define-music-function (music) (ly:music?) #{ \tag #'fit-low #music #})

% Like \fit, in the highest octave the instrument's range holds.
fitHigh = #(define-music-function (music) (ly:music?) #{ \tag #'fit-high #music #})

% Music only the score prints, such as a pass the bass part loops but the score
% writes out to line up with the other roles; \partOnly is the reverse.
scoreOnly = #(define-music-function (music) (ly:music?) #{ \tag #'score-only #music #})
partOnly = #(define-music-function (music) (ly:music?) #{ \tag #'part-only #music #})

#(define (score-version music) #{ \removeWithTag #'part-only $music #})

% Diatonic step of each clef's middle line, counted from middle C.
#(define staff-middle-step '(("treble" . 6) ("bass" . -6)))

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
#(define (written-range instrument)
   (let ((bounds (assq-ref instrument-ranges instrument)))
     (if (not bounds)
         (ly:error "no range for instrument ~a" instrument))
     (cons (ly:pitch-semitones (car bounds)) (ly:pitch-semitones (cadr bounds)))))

% Octave shift for a section placed by \fit, \fitLow or \fitHigh within range.
% When no octave holds every note, takes the one leaving the fewest semitones
% out; print-part then warns.
#(define (section-octave placement middle-step pitches range)
   (let* ((steps (map pitch-step pitches))
          (semitones (map ly:pitch-semitones pitches))
          (lowest (apply min semitones))
          (highest (apply max semitones))
          (centred (round (/ (- middle-step (/ (+ (apply min steps) (apply max steps)) 2)) 7)))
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

% Moves every section tagged by \fit, \fitLow or \fitHigh, independently, by
% the octaves section-octave picks for range, a pair of semitones.
#(define (center-fit-sections middle-step range music)
   (music-map
    (lambda (m)
      (let* ((tags (ly:music-property m 'tags))
             (placement (find (lambda (tag) (memq tag tags)) '(fit fit-low fit-high)))
             (pitches (if placement (staff-pitches m) '())))
        (if (null? pitches)
            m
            (ly:music-transpose
             m (ly:make-pitch (section-octave placement middle-step pitches range) 0 0)))))
    music))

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

% Draws a dashed bracket over music, opened by label in italics.
dashedBracket =
#(define-music-function (label music) (markup? ly:music?)
   #{
     <<
       #music
       {
         \once \override TextSpanner.bound-details.left.text = \markup {
           \override #'(thickness . 2) \draw-line #'(0 . -1)
           \italic #label
         }
         $(bracket-skips (ly:music-length music))
       }
     >>
   #})

% Turns chords into skips of the same length, with a bracket over each
% \optionalChord.
#(define (chord-brackets chords)
   (music-map
    (lambda (m)
      (cond
       ((music-is-of-type? m 'event-chord)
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
         $(ly:music-deep-copy music)
       >>
     #}))

% Places the \fit sections of a concert-pitch staff for the given clef, as
% \part does after transposing; used by the scores.
centered =
#(define-music-function (clef music) (string? ly:music?)
   (center-fit-sections (assoc-get clef staff-middle-step)
                        (written-range (if (string=? clef "bass") 'concert-bass 'concert-treble))
                        music))

% Key signatures of maqamat the band plays without quarter tones. hijaz is as in
% LilyPond's arabic.ly, which can't be included since it switches note names to
% Italian; nahawand holds the minor signature in a list of its own.
hijaz = #`((0 . ,NATURAL) (1 . ,FLAT) (2 . ,NATURAL) (3 . ,NATURAL)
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

% Header fields every book of a chart shares, from \song or \medley,
% chartVersion, composer and arranger.
#(define (chart-header-fields)
   (let ((songs (ly:parser-lookup 'chartSongs))
         (arranger (lookup-or 'arranger "")))
     `((title . ,(ly:parser-lookup 'chartName))
       (subsubtitle . ,(if (> (length songs) 1) (string-join songs " / ") ""))
       (composer . ,(lookup-or 'composer ""))
       (arranger . ,(if (string-null? arranger) "" (string-append "arr. " arranger)))
       (opus . ,(markup "Version" (lookup-or 'chartVersion ""))))))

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
% instrument-ranges; note, when given, prints top left.
%
% Hands its book to the top-level handler: LilyPond 2.26 rejects a \book
% returned by a function at top level.
#(define* (print-part name instrument clef sounding music #:optional (note ""))
   (let* ((range (written-range instrument))
          (written (center-fit-sections
                    (assoc-get clef staff-middle-step)
                    range
                    #{ \transpose #sounding c' \removeWithTag #'score-only $music #})))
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
   `(("C" flute "treble" ,(ly:make-pitch -1 0 0))
     ("B♭" trumpet "treble" ,(ly:make-pitch -1 6 FLAT))
     ("E♭" sax "treble" ,(ly:make-pitch -1 2 FLAT))
     ("F" horn "treble" ,(ly:make-pitch -1 3 0))
     ("Bass Clef" trombone "bass" ,(ly:make-pitch 0 0 0))))

#(define (print-standard-parts role music note)
   (for-each (lambda (spec)
               (apply print-part (string-append role " " (car spec)) (append (cdr spec) (list music note))))
             standard-parts))

% Bass C reads the line at concert pitch; the treble parts move the whole line
% by octaves, keeping its leaps.
#(define (print-bass-parts music note)
   (print-part "Bass C" 'tuba "bass" (ly:make-pitch 0 0 0) music note)
   (print-part "Bass E♭" 'eb-tuba-treble "treble" (ly:make-pitch -1 2 FLAT) #{ \fit $music #} note)
   (print-part "Bass B♭" 'bb-tuba-treble "treble" (ly:make-pitch -1 6 FLAT) #{ \fit $music #} note))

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
   (if (not (apply equal? (map (lambda (staff) (ly:music-length (score-version (caddr staff))))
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
                   (let ((music (score-version (caddr staff))))
                     (score-staff (car staff) (cadr staff)
                                  (if first? music (without-text-marks music)))))
                 staves
                 (cons #t (map (const #f) (cdr staves)))))
          \layout {
            indent = 12
            short-indent = 10
            \context { \Score \remove Mark_engraver \remove Mark_tracking_translator \autoLineBreaksOff }
            \context { \Staff \consists Mark_engraver \consists Mark_tracking_translator }
          }
        }
      }
    #}))

% Includes high.ly, mid.ly and bass.ly, then prints every part and the score
% from the variables high, mid and bass they define. Optional highNote, midNote
% and bassNote print top left on that role's parts.
standardArrangement =
#(define-void-function () ()
   (ly:parser-include-string
    "\\include \"high.ly\" \\include \"mid.ly\" \\include \"bass.ly\" \\printStandardArrangement"))

% Runs once the role files are parsed: an include only takes effect after the
% command that queued it.
printStandardArrangement =
#(define-void-function () ()
   (let ((high (ly:parser-lookup 'high))
         (mid (ly:parser-lookup 'mid))
         (bass (ly:parser-lookup 'bass)))
     (print-standard-parts "High" high (lookup-or 'highNote ""))
     (print-standard-parts "Mid" mid (lookup-or 'midNote ""))
     (print-bass-parts bass (lookup-or 'bassNote ""))
     (print-score `(("High" "treble" ,high) ("Mid" "treble" ,mid) ("Bass" "bass" ,bass)))))

% A concert-pitch score stacked from parts, for a chart with other roles: a list
% of (name clef music), as #`(("Fl./Tpt." "treble" ,high) ("Tuba" "bass" ,tuba)).
% Every staff but bass reads treble clef.
stackedScore = #(define-void-function (staves) (list?) (print-score staves))
