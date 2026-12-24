# The town: continuity for follow-up films
The owner sends follow-up prompts and wants the same town, people, voices and look as film 1. The new prompt wins over this page.

`look.jpg` shows the approved-for-reference look. `voice/*.ogg` are the original recordings, one per line id in `machluf/film.py`:
to repeat a line, convert it to `machluf/voice/raw/<id>.wav` instead of recording again.

## People (key in film.py -> engine avatar, voice)
| key | who | avatar | Gemini voice |
|---|---|---|---|
| nar | the narrator, tells the town's news from the "קול העיירה" studio; on screen as a character | jax | Puck |
| chef | שלומי, baker of "המאפייה של שלומי": great bread, big feelings, nobody notices him | lunchlady | Fenrir |
| mach | the owner's own character: black shirt, gold M pattern, original logo; calm, confident, never salesy | machluf | Orus |
| star | owner of "פיצה כוכב", the business everybody knows | pizza_guy | none yet |
| nora | the customer who looks for the famous business | nora | Leda |
| mia, kai | friends who talk about videos | mia, kai | Zephyr, Zubenelgenubi |
| rain | the odd man in the yellow coat, the only one who notices the bell | dad_rain | none yet |
| prof | confused teacher | teacher | none yet |
| skye / milo | films everything / over-reacts | skye, milo | none yet |
| news, gran, theo, mayor, rosa, tess, dex | townspeople | fogg, grandma, theo, mayor, rosa, tess, dex | none yet |

Never swap a voice or an avatar between films. A character with no voice yet gets one that no one else has; add it here.

## Places
`town_aerial` (from above), `town_square` (fountain, shops), `town_edge` (the bakery), `town_star` (the pizzeria), `town_studio` ("קול העיירה").

## What happened in film 1
Everyone knows everyone, but nobody knows Shlomi's excellent bakery, while "פיצה כוכב" is talked about by all. Shlomi rings a bell, posts a video, and gets
one comment: "אמא: אל תשכח לקנות חלב." The narrator admits that hardly anyone knows him either. The owner's character walks in, explains that a good business also has
to be seen, and helps them both. Running jokes: Mom's milk comment, the bell nobody hears, the neighbour asked to spread the word.

## How it is made
- Opening "בעיירה הזאת...". Story first; the brand and logo appear only near the end, on the shirt and the closing card. No promised results or numbers.
- Three separate cuts: `ig` cinematic, `tt` faster with a loud first second, `yt` tension and a longer entrance. Closing word in the comments: "שיווק" (ig, tt), "פרסום" (yt).
- Free tools only; nothing is bought without the owner's approval. Music is composed by `machluf/score.py`.
- For film 2, copy `machluf/film.py`, keep CAST, VOICE, sets and camera rules, and write new LINES and beats. Keep film 1's file.

## From the next film on: איתי is the baker
The owner replaced שלומי with **איתי** for all following films and sent his picture: `itay.jpg` (film 1 keeps שלומי). The sign reads "המאפייה של איתי".
Build his avatar before anything else, the way `machluf/make_avatar.py` builds the owner's character, and keep it the same in every film:
- curly dark brown hair showing under a tall white chef hat; thick dark brows, big brown eyes, closed-mouth smile, light-warm skin
- white double-breasted chef jacket with black piping and two rows of black buttons, white apron tied with a bow
- black and white checked trousers, black shoes with white laces, a wooden spoon in one hand
Show the owner a turnaround of him before the long drawing.
Places to change: the sign in `setlib/town_edge.py`, the phone screen in `machluf/edit.py`, the `chef` entry in CAST. He takes over the baker's role and voice (Fenrir)
unless the owner asks for another voice.
