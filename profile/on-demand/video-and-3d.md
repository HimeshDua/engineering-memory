# Video, 3D and sound: which tool, which model

Read this before you make a video, a 3D picture, a 3D page, a voice, music or a sound effect. Make a video only when I ask for one. Tested on my laptop on 2027-01-01.

## Pick the tool by the result

| I want | Use |
|---|---|
| A film about the team's week, a release or a story | The `matinee` skill |
| An ad, a social video, a product video, moving type, captions on a clip | HyperFrames |
| A fake app screen for a page | The `stageshow` skill |
| A scene no code can draw well: real places, liquid, cloth | A Marzigo video clip, placed inside HyperFrames |
| Carved, clay or toy figures, or a 3D object that must look real | The `real-3d-marketing` skill with Blender, then HyperFrames for words and sound |
| A real clip or screen recording shown in 3D: on a laptop or phone, with a moving camera and 3D words | Blender, fast mode (EEVEE), driven by a Python script. Words, captions and sound after that in HyperFrames |
| 3D on a web page | Pictures drawn in Blender that follow the scroll. Live three.js only when people must touch the thing |

- Start with the cheapest tool that gives the result. 3D must carry the idea. If flat motion tells the same story, use HyperFrames.
- Do not use Remotion for work videos. A company with more than 3 people must pay, even when one person uses it (25 dollars a month, checked 2027-01-01). It is free for my own personal projects and for a trial, so use it there only when I ask.
- HyperFrames is on trial from 2027-01-01. I used it once before, for the weekly demo of 18 December. The weekly demo of 24 December and the ads after it were hand-written web pages, photographed frame by frame in Chrome and joined with FFmpeg. Matinee works that way too. If HyperFrames does not look better on the next ad, go back to that way.
- Use HyperFrames as the local command (`npx hyperframes`) by default. It is free and needs no account. Use its online MCP only when I ask for it: the free plan gives 3 final videos a month in Claude (checked 2027-01-01), and it works on HeyGen's servers, so never send it private or customer files.
- HyperFrames: skip its questions when my brief is clear. Do not run its `skills update`, because the plugin already has the skills. Keep its usage reports off.

## Pick the source for pictures and sound

| Need | First | If that fails |
|---|---|---|
| Picture | Codex `$imagegen`, already paid by my plan | Marzigo `media_image` |
| Voice | Marzigo `media_voice`, quality `best` | ElevenLabs, also when no Marzigo voice fits the part |
| Music | An existing track with a licence for ads. For other films Marzigo `media_music` | Codex Sound |
| Sound effect | Codex Sound (Marzigo has none) | ElevenLabs |
| Video clip | Marzigo `media_video`: a cheap draft first, then the final | Another model from `media_models` |

- A sample that must show what Marzigo can do uses Marzigo's tools only.
- To save a sound from `codex exec`, turn internet on for that run: `-s workspace-write -c sandbox_workspace_write.network_access=true`. Without it the sound is made but not saved.
- Codex has a usage limit that can stop it for hours. Move to the second column and say so. Do not wait.
- Show me the price before a paid call over $0.50 or a batch.
- No Higgsfield.

## Pick the model by the work

| Work | Model |
|---|---|
| Idea, script, look, scenes, figures, light, motion, page | Newest Opus, `medium`. Use `high` for faces and hands, or after one failed round |
| Tools and scripts with no look: cutting, sound levels, file work | Newest Sol, `high` |
| Watching and listening to the finished file | Codex, newest Sol, `medium`. It can open sound and video, Claude cannot. If it is out, Marzigo `media_watch` |
| A new figure or film look that failed twice | The escalation row in the core profile |

- One lead makes the film. Add helpers only for parts with their own files, three at most.
- The one who watches must not have seen the plan. Ask first for the first and last spoken sentence. If that is wrong, it did not hear the file.

## My laptop

- Use Blender's own build: `export BLENDER=~/.local/opt/blender-5.3.1-linux-x64/blender`. The Omarchy package cannot use my graphics card. Do not update this build without the same test.
- Blender has two ways to draw. EEVEE is fast: devices, screens, 3D words, logos, products. Cycles is slow and looks most real: carved, clay or toy figures, glass, close faces. Start with EEVEE and change only when a still looks wrong.
- Measured with EEVEE: 4 seconds at 1280 by 720 took 5 minutes 18 seconds, 80 degrees at most. 3D words with a see-through background also work on top of a flat clip (set `OVERLAY=words-` in the example below).
- Blender needs no MCP. Write a Python script and run it with `-b -P`. A working example with a real clip on a laptop screen: `~/Projects/3d-work/clip-in-3d/scene.py`.
- Run one heavy program at a time. Put long jobs in the background.
- HyperFrames fills `/tmp`, which is memory. Set `TMPDIR` to a folder on the disk.
- Work in `~/Projects/3d-work/<name>/`, never inside a skill folder.
- Measured drawing times for 10 seconds of film with two figures: draft 14 minutes, final at 960 by 540 about 2 hours (from two timed pictures). The processor alone needs about 5 hours. Above 30 seconds of 3D film, tell me the hours first.

## Before you show it to me

1. Show one still and about 10 seconds of moving sample before the full build.
2. Look at the pictures at full size and at phone size. Passing checks do not mean it looks good.
3. Say what nobody has watched or heard yet.
