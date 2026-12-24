---
name: in-this-town
description: Makes finished vertical "בעיר הזאת..." / "In this town..." Roblox-style story videos in Hebrew, branded for Machluf Social (gold / silver / black, logo in the corner, closing card), entirely in a cloud session so it works from a phone. Use when the user sends a prompt, idea or script for a video, says "תעשה לי סרטון", "סרטון בעיר הזאת", "in this town", or asks to change one that was made.
---

# "בעיר הזאת" videos for Machluf Social

The user writes from a phone, in Hebrew. They send a prompt; you do everything and send back an MP4.
Answer in short, plain Hebrew. Don't show JSON or commands.

## 0. Get ready
```
bash .claude/skills/in-this-town/setup.sh      # a few minutes the first time, seconds after that
source ~/town-video/env.sh                     # in every new shell; moves into the engine folder
```
**Voice (free):** Google Gemini speech, native Hebrew, a different voice per character: `machluf/voice.py`, then `machluf/hear.py` has a
second model write down what it hears. The key is `GEMINI_API_KEY` in the engine's `keys.env` (never committed), or a Network secret for
`generativelanguage.googleapis.com`, header `x-goog-api-key`. The free tier allows few requests a day, so record several lines per request.
Give only short tags such as `[sad]`: a longer direction gets read aloud. ElevenLabs (`eleven_v3`) also speaks Hebrew, but its free plan does not
allow commercial use. Never ask for a key in chat. A recording saved as `audio/vo_raw.mp3` always wins.

## 1. Script
Read the engine's `.claude/skills/town-story-scripts/SKILL.md` for structure (hook, loophole, callback). For Hebrew:
- Open with **"בעיר הזאת,"** + the rule + its consequence, in up to 10 words.
- **Pace:** the format's hits run at 3.5-4.7 English words a second, lively, no pause over 0.8 s. Hebrew words are longer, so
  the engine paces by syllables (about 6 a second), which is about 2.5-2.8 Hebrew words a second:
  15 s = 40 words, 30 s = 80, 45 s = 120, 60 s = 155. Without a requested length, aim for 30 s.
- **Correct, natural Hebrew.** Spoken Israeli register, never translated English. Check gender and number agreement, verb
  tense, prepositions, and numbers (feminine when counting, "שלושה ימים" with masculine nouns). Read every line once
  more as an Israeli editor before voicing.
- Write numbers as words when the gender matters. Add nikud only to a word the voice misreads (לִקְנוֹת).
- Sentences of 4-10 words. A stressed word goes in plan.json `"emphasis"`: it shows in silver, the rest in gold.
- Don't invent results, prices, customers or numbers about the business. Ask or leave them out.

If the user's prompt is a full script, use it word for word. If it is an idea, write the script and go on, unless they
asked to approve it first.

## 2. Make it
```
python make_video.py new <name> --text "<script>"
python make_video.py voice <name>              # --target <sec> for a fixed length; --redo after a script change
# stage bounce/clips/<name>/plan.json: read bounce/STORY_PIPELINE.md, the top of bounce/tools/plan_story.py, examples/demo
python make_video.py check <name>              # fix every problem
python make_video.py stills <name>             # then LOOK at bounce/clips/<name>/stills.jpg and fix the staging
python make_video.py cloud <name>              # the real thing, 1080x1920; run in the background
python make_video.py post <name>               # only captions / logo / sound again. Add nothing else
```
- `cloud` takes a few seconds per frame at 24 frames a second, so a 30 s video takes the better part of an hour.
  Tell the user before starting. It resumes by itself if drawing crashes.
- Keep `life` low ([2, 1]) and crowds small: every extra costs time.
- `signs` take Hebrew text and get a gold frame. They read only from the front (camera on the +y side); from behind they are blank. Built-in school signs are in English; choose angles or sets that avoid them.
- The picture check knows common Hebrew words (list in `hebrew.py`); check the others by eye.
- The logo and closing card are automatic. Settings: `brand/brand.json` in this skill, then run setup.sh again.

**Follow-up films:** read `series/SERIES.md` first (same people, voices, places, running jokes).

## 2b. A film with characters who talk (three platform versions)
`machluf/film.py` is a complete example: a living town (sets `town_edge/star/square/studio/aerial`), the owner's own character `machluf`, lines and voices in
`LINES`, scenes in `beat(...)`. Copy it for a new story.
```
python machluf/voice.py && python machluf/voice.py finish     # voices, pace, word timing
python machluf/film.py && python make_video.py check film     # scenes from the real timing
python machluf/stills.py film                                 # LOOK, fix
python machluf/draw.py final 720x1280 3 3                     # background, resumes; about 4 s a frame over all
python machluf/edit.py ig final; python machluf/edit.py tt final; python machluf/edit.py yt final
python machluf/cover.py ig                                    # and tt, yt
```
`machluf/score.py` composes original music, so there is nothing to license. Show the brand only near the end unless asked otherwise.

## 3. Deliver
Look at `sheet_*.jpg`, check size, length and sound with ffprobe, then send `out.mp4` with SendUserFile. Say that you cannot
hear it and ask them to listen to the pronunciation. Finished videos vanish with the session: send them, don't commit them.
Engine and character items keep their own licences (Roblox items belong to Roblox and their creators).
