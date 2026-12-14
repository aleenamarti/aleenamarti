# Violet Studio talking head

A 15.2 s, 9:16 talking-head edit in the "Violet Studio" style (rebuilt from palette 1 of
mirzapixie/editing-director's talking-head kit): violet grade, giant glowing words that write on
*behind* the speaker's head, a small caps kicker line, word-timed chest captions, and a lavender
cutaway card.

## Files
- `assets/speaker.mp4` — the footage (keeps its sound). `assets/speaker_cutout.webm` — the same
  clip with the background removed (`npx hyperframes remove-background assets/speaker.mp4 -o assets/speaker_cutout.webm`).
- `compositions/words.html` — the giant behind-the-head words and their times.
- `compositions/captions.html` — kicker lines and chest captions, each timed to a spoken word.
- `compositions/card.html` — the cutaway card (11.1–12.75 s).
- `index.html` — layers (footage → glow → giant words → cut-out → captions → card), camera punch-ins, grade.

## Use other footage
Swap both files in `assets/`, then change the words and their `[id, in, out]` times in the
three scene files to match what is said.

## Render
`npm run check` then `npm run render` (output in `renders/`).

Captions were timed from an offline speech recognizer; 4.2–9.0 s is left caption-free because
those words were not recognised reliably.
