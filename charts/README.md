# Charts

Each folder is one chart, built on the shared framework in `lib/chart.ily`. `template/` is a minimal chart to copy when starting a new one.

## Layout of a chart

- `config.ly`: the file to build. It includes `../lib/chart.ily`, names the chart, sets `chartVersion`, `composer`, `arranger` (a name; the framework prints "arr."), then calls `\standardArrangement`:

  ```lilypond
  \song "Leve Palestina"
  ```

  or, for a medley, the chart title and its songs in order, which print under the title:

  ```lilypond
  \medley "Folk Medley" #'("Ya Zarif A'tul" "3la Del3ouna" "Wein 3a Ramallah")
  ```

- One `.ly` per song, named after its title in lowercase, spaces as hyphens and punctuation dropped (`ya-zarif-atul.ly`): what several roles share at concert pitch, in variables: the form, marks and any music more than one role plays. `\song` and `\medley` include them.
- `high.ly`, `mid.ly`, `bass.ly`: each holds the music only its role plays, then defines its role's form (`high`, `mid`, `bass`) from it and the song variables; `\standardArrangement` includes them. The three must line up bar for bar in the score, which `\standardArrangement` stacks from them; a role that loops a section adds the passes with `\scoreOnly`. The build warns when they differ in length.
- A chart with other roles includes its own role files after `\song` or `\medley`, then prints each instrument with `\part` and the score with `\stackedScore`.

The framework sets `\language "english"` for every chart file: note names are `bf`, `fs`, `ef`.

## Writing the music

- Name each block after what it holds: music (`verseMelody`, `introBass`), annotations (`songForm`: time, `\songKey` and the form line) or marks (`verseMarks`: repeats, endings, jumps). A medley keeps one `.ly` per song.
- Keep a section's block whole so it reads at once; repeating bars is fine. A block one role plays goes in that role's file; the song file keeps only what several roles share.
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
| `\lines n music` | Breaks `music` into `n` lines of equal length, the same in every part. |
| `\fit music` | Octave free: each part moves it by whole octaves to sit around the middle of its staff, or into its instrument's range when the middle leaves it. |
| `\fitLow music` / `\fitHigh music` | Like `\fit`, in the lowest / highest octave the instrument's range holds. |
| `\scoreOnly music` / `\partOnly music` | Music only the score prints / only the parts print. A bass part that loops a section once ("2x") puts the written-out passes the score needs in `\scoreOnly`, so the score lines up with high and mid. |
| `\chordsAbove staff chords` | Chord names above the staff named `staff`: `"part"` in a part, which the standard score points at each role's staff. |
| `\optionalChord chord` | Inside `\chordsAbove` chords: names it "optional, on call", with a dashed bracket. |
| `\noteNamesAbove staff music` | Prints `music` with its note names above the staff named `staff`, a reading aid for bass parts. A name repeats only after a different one. |
| `\dashedBracket label music` | Dashed bracket over `music`, opened by `label`. |
| `\standardArrangement` | Prints every part and the score from `high`, `mid` and `bass`. High and Mid: treble clef in C (flute range), B♭ (trumpet), E♭ (alto sax) and F (horn), and a bass clef part that never transposes (trombone). Bass: Bass C (bass clef, concert pitch, tuba), Bass E♭ and Bass B♭ (treble clef tuba, moved by whole octaves). Score: the three roles stacked at concert pitch, High and Mid in treble clef, Bass in bass clef, each `\centered`; each staff shows its role's section labels, other marks print once. Optional `highNote`, `midNote` and `bassNote` print top left on that role's parts. |
| `\stackedScore staves` | The concert-pitch score of a chart with other roles, stacked from its parts: `#`(("Fl./Tpt." "treble" ,high) ("Tuba" "bass" ,tuba))`. Every staff but bass reads treble clef. The build warns when the staves differ in length. |
| `\part name instrument clef sounding music` | One instrument's PDF. `instrument` names its written range in `instrument-ranges` (`flute`, `trumpet`, `sax`, `horn`, `trombone`, `tuba`, …); the build warns about notes outside it. `sounding` is the concert pitch heard for a written c: `c`, `bf`, `ef`, `f`. A `♭` in `name` is drawn as a flat and spelled `b` in the filename. |
| `\centered clef music` | Applies the `\fit` placement at concert pitch, for scores. |

## Key and maqam

Each song's form block opens with `\songKey`, which writes the key signature and names it in the key line, as each instrument reads it:

- Played in its original maqam: `\songKey d \hijaz`, read "Hijaz D". `lib/chart.ily` defines `hijaz` and `nahawand`; add others from LilyPond's [Arabic music](https://lilypond.org/doc/v2.26/Documentation/notation/arabic-music) scales as needed, and list them in `maqam-scales`.
- Played in a western scale, for instance without the half-flat: `\songKey "Bayati" d \minor`, read "D minor (orig: Bayati)". The original maqam comes first.

A medley's key line lists each song's key in order, repeats dropped ("Nahawand G / Hijaz D"), and no key signature prints where the next song stays in the same key. The build warns when the music has no `\songKey`.
