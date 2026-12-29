# Charts

Each folder is one chart, built on the shared framework in `lib/chart.ily`. `template/` is a minimal chart to copy when starting a new one.

## Layout of a chart

- `config.ly`: the file to build. It includes `../lib/chart.ily`, names the chart, sets `chartVersion`, `composer`, `arranger` (a name; the framework prints "arr."), (`chartVersion = \draft "2026-12-03"` while the chart is a draft: the header prints "DRAFT" after the date, and the chart leaves draft with a new date and no `\draft`), then calls `\standardArrangement`:

  ```lilypond
  \song "Leve Palestina"
  ```

  or, for a medley, the chart title and its songs in order, which print under the title:

  ```lilypond
  \medley "Folk Medley" #'("Ya Zarif A'tul" "3la Del3ouna" "Wein 3a Ramallah")
  ```

- One `.ly` per song, named after its title in lowercase, spaces as hyphens and punctuation dropped (`ya-zarif-atul.ly`): all of its music at concert pitch, in variables, with the form and marks, so the whole song reviews in one place. `\song` and `\medley` include them.
- `high.ly`, `mid.ly`, `bass.ly`: each defines its role's part (`high`, `mid`, `bass`) from the song variables, and holds no music of its own; `\standardArrangement` includes them.
- `score.ly`: builds the score's staves from the song variables, every pass written out, and prints them with `\stackedScore`. It is apart from the parts so the score can have its own layout; the staves must line up bar for bar, and the build warns when they differ in length.
- A chart with other roles includes its own role files after `\song` or `\medley`, prints each instrument with `\part`, then includes `score.ly`.
- A song block keeps its own pickup (`\pickup`) and the notes it lands on after its last bar (`\spill`); role and score files list their sections inside `\form`, which places them over the neighbouring sections' rests.

The framework sets `\language "english"` for every chart file: note names are `bf`, `fs`, `ef`.

## Writing the music

- Name each block after its section and what it does there, never after a role: music (`verseMelody`, `verseAccompaniment`, `verseBass`; `bridge` alone when everyone plays it), annotations (`songForm`: time, `\songKey` and the form line) or marks (`verseMarks`: repeats, endings, jumps). A medley keeps one `.ly` per song.
- Keep a section's block whole so it reads at once; repeating bars is fine. Roles that play the same music refer to the same block. Use verse and chorus only for a sung song; otherwise name sections melody, interlude, bridge and so on.
- Describe every definition with a comment, unless it is obvious.
- The form line lists the sections in order only; who plays what goes in the `\rehearsal` labels.

## Building

```
cd charts/template
lilypond config.ly
```

`lib/watch.sh <chart folder>` builds a chart's `config.ly`, then rebuilds on each save there or in `lib/`. It needs `fswatch` on macOS (`brew install fswatch`) or `inotifywait` on Linux.

## Framework

| Helper | Use |
|---|---|
| `\rehearsal name label` | Section bar, boxed name (omitted when empty) and an italic cue. |
| `\formLine text`, `\formLines #'((label . text) …)` | Markup for a form line, e.g. `\tempo \markup \formLine "|: Verse^mel · Verse^acc :|"`: each `Section^role` prints the role as a superscript, and parentheses group words, `(Verse · Chorus)^(vox+acc)`. `\formLines` prints one line per form, its label in bold, for a song with a march form and a stage form. |
| `\songTitle title` | Markup for a song's title inside a medley, large and bold, e.g. `\tempo \markup \songTitle "Chirak"`. |
| `\groove text` | Text in bold under the staff where the drums change, e.g. `\groove "drums: hit on 1 and 4"`. |
| `\iqat name pattern` | `\groove` naming an iqa' and its pattern, e.g. `\iqat "Malfuf" "D--T--T-"` prints "Malfuf \|D--T--T-\|". |
| `\malfuf` `\maksum` `\baladi` `\darij` `\chiftitelliOne` `\chiftitelliTwo` `\dabkeOne` `\dabkeTwo` `\dabkeThree` | `\iqat` with that iqa' and its pattern; variants of one iqa' are numbered in the name only. |
| `\lines n music` | Breaks `music` into `n` lines of equal length, the same in every part. |
| `\fit music` | Octave free: a part moves all its `\fit` sections by the same whole octaves, the one that brings their notes' average nearest C5 in treble clef (the middle line in bass clef) while they all stay in the instrument's range, with a whole step of slack on each side. Notes still outside it warn. |
| `\fitLow music` / `\fitHigh music` | Like `\fit`, in the lowest / highest octave the instrument's range holds. |
| `\pickup music` / `\spill music` | Inside a song block: notes before its first downbeat / after its last bar. |
| `\form { … }` | A role's or the score's sections in order. Each block's pickup takes the place of the closing rests of the section before it (over notes, an upper voice from the last note on; a `\partial` bar at the very start); its spill takes the opening rests of the section after it (dropped when that section opens on notes). Both keep their block's `\fit` octave. Blocks with a pickup or spill sit at the top level of the form. |
| `\delayed duration music` | `music` played `duration` later, pickup included, cut to the length of its bars: a response that echoes a call. Notes carried across a bar line print tied. |
| `\withPickup section notes` | `section`, then `notes` in place of its closing rests, for a fill inside a block. |
| `\chordsAbove staff chords` | Chord names above the staff named `staff`: `"part"` in a part, which the standard score points at each role's staff. |
| `\optionalChord chord` | Inside `\chordsAbove` chords: names it "optional, on call", with a dashed bracket. |
| `\noteNamesAbove staff music` | Prints `music` with its note names above the staff named `staff`, a reading aid for bass parts. A name repeats only after a different one. |
| `\dashedBracket label music` | Dashed bracket over `music`, opened by `label`; drawn when the music prints, so over a block it spans the bars left once `\form` has moved the pickup and spill out. |
| `\repeat percent n music` | Plain LilyPond bar repeat; the bars are numbered only when `n` is more than 4. |
| `\standardArrangement` | Prints every part from `high`, `mid` and `bass`, then includes `score.ly`. High and Mid: treble clef in C (C4 to C6, the range a line shared by flute, violin and voice keeps to), B♭ (trumpet), E♭ (alto sax) and F (horn), and a bass clef part that never transposes (trombone). Bass: Bass C (bass clef, concert pitch, tuba), Bass E♭ and Bass B♭ (treble clef tubas, E♭ written an octave and a major sixth above concert, B♭ two octaves and a major second above). Optional `highNote`, `midNote` and `bassNote` print top left on that role's parts. |
| `partOctaves = #'(("High B♭" . -1))` | Optional, before `\standardArrangement`: moves each named part's `\fit` sections by whole octaves from their common octave; `\fitLow` and `\fitHigh` sections stay put. See [Octave exceptions](#octave-exceptions). |
| `\stackedScore staves` | The concert-pitch score, called from `score.ly`: `#`(("High" "treble" ,highStaff) ("Bass" "bass" ,bassStaff))`. Each staff is `\centered` and shows its own section labels; other marks print once. The build warns when the staves differ in length. |
| `\part name instrument clef sounding music` | One instrument's PDF. `instrument` names its written range in `instrument-ranges` (`treble-c`, `flute`, `trumpet`, `sax`, `horn`, `trombone`, `tuba`, …); the build warns about notes outside it. `sounding` is the concert pitch heard for a written middle c, `c'`, or below it for transposing instruments: `bf`, `ef`, `f`. A `♭` in `name` is drawn as a flat and spelled `b` in the filename. |
| `\centered clef music` | Applies the `\fit` placement at concert pitch, for scores. |

## Octave exceptions

`\fit` places every part by the same rule, so a part's octave follows from its notes and its instrument's range. When the rule gives a part an octave the players find wrong, `partOctaves` in the chart's `config.ly` moves that one part's `\fit` sections, and its range warnings check the moved notes. It is an exception for one chart: if the same part keeps needing it across charts, change the rule instead. Before reaching for it, check the song file writes every block of a role in one octave band: blocks an octave apart split the common octave and make parts land inconsistently.

| Chart | Parts | Shift | Why |
|---|---|---|---|
| Folk Medley | High C, High B♭, High F | -1 | The tunes span C4–C5 but sit mostly in its lower half, so the rule centres them a whole octave up (C5–C6 in C, D5–D6 on B♭). An octave lower would put High E♭ below the alto sax and High Bass Clef below the trombone. |

## Key and maqam

Each song's form block opens with `\songKey`, which writes the key signature and names it in the key line, as each instrument reads it:

- Played in its original maqam: `\songKey d \hijaz`, read "Hijaz D". `lib/chart.ily` defines `hijaz` and `nahawand`; add others from LilyPond's [Arabic music](https://lilypond.org/doc/v2.26/Documentation/notation/arabic-music) scales as needed, and list them in `maqam-scales`.
- Played in a western scale, for instance without the half-flat: `\songKey "Bayati" d \minor`, read "D minor (orig: Bayati)". The original maqam comes first.

A medley's key line lists each song's key in order, repeats dropped ("Nahawand G / Hijaz D"), and no key signature prints where the next song stays in the same key. The build warns when the music has no `\songKey`.
