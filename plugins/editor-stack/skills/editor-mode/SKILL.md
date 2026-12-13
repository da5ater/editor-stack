---
name: editor-mode
description: This skill should be used when the user hands over a video job, such as "make a video for the LMS project", "30-second Upwork video", "portfolio video", "dress this screen recording", "redo this video", "plan the CMS video", "launch clip", or types /editor-mode. It runs one intake, picks one video-type skill plus the motion-graphics family, and names one owner each for intake, workflow, look, camera, QA and script so the installed video skills stop fighting each other. Say "dry run" to get the routing plan only.
---

# Editor mode

The installed video skills each assume they run alone. Each asks its own intake questions, sets its own look and runs its own quality gate. Editor mode decides once who owns what, then loads only the skills the job needs and tells the rest to defer.

The full conflict list and the reasons are in [`references/skill-map.md`](references/skill-map.md). Read it when two skills disagree and this file does not settle it.

## Config

Read `~/.claude/editor-stack.md`. A missing or unreadable file, or a missing line, takes the default below. A request overrides a line for that job only.

| Line | Default | Meaning |
|---|---|---|
| `studio` | `~/Personal/video-studio` | Where all video work happens |
| `format` | `16:9 1920x1080 30fps` | Used unless the request names another |
| `surface` | `warm light` | Used unless the request names another |
| `video type` | `ask` | `ask`, or a fixed type skill |
| `intake owner` | `editor-mode` | The only skill that asks intake questions |
| `workflow owner` | `studio` | The studio's `AGENTS.md` steps and stop points |
| `look owner` | `motion-graphics` | Whose visual rules win, under `STYLE.md` |
| `camera owner` | `cinematic-camera` | Whose camera rules win |
| `qa owner` | `studio` | Whose check decides a cut is ready to show |
| `script owner` | `mohamed` | Whose words go on screen and in captions |
| `critic gate` | `off` | `on` runs the motion-graphics gate script and critic |
| `critic rounds` | `2` | Hard cap on critic rounds when the gate is on |
| `critic model` | `opus` | Model for the critic subagent |

## The studio

Work in the `studio` folder. Read its `AGENTS.md`, `STYLE.md`, and the project's `projects/<p>/BRIEF.md` and `NOTES.md` before anything else. Never copy the studio's rules or tools into this skill or into a project. Call the tools by path: `tools/bin/new-project`, `tools/bin/contact-sheet`, `tools/bin/check-final`, `tools/bin/render-final`.

Commit in the studio under the Personal git profile only.

## Always-on rules

These hold for every job and outrank every routed skill.

- Warm light surface unless the user picks another for this job.
- No glow, neon, bloom or gradients. Flat colour, neutral shadows.
- Real assets only: real captures, recordings, logos and data from the project. Never an invented screen, metric or logo. A missing asset is a `[[double bracket]]` item and a question.
- Captions and on-screen copy are the user's own words. Take captions from the transcript of the recorded voice. Never rewrite a spoken line to fit a design.
- Portfolio copy speaks as the person who built the whole project: "I built", first person, no team split and no contribution percentages.

## Step 1. Intake, once

Fill four answers. Take each from the request, then the project's `BRIEF.md`, then the config. Ask only for what is still open, in one `AskUserQuestion` call, with the recommended option first.

1. **Format.** Aspect, size, fps, length. Upwork means 16:9, 1920x1080, at most 60 s.
2. **Surface.** Warm light, clean dark, light grid or dark grid.
3. **Video type.** One row of the table in step 2.
4. **Script source.** An existing `SCRIPT.md` or voice recording, words the user will dictate, or a draft to write for approval.

When the brief contradicts an always-on rule or the config, do not pick silently. Name the contradiction in the plan and ask. Until the user answers, the default is the always-on rule or the config value, never the brief's.

No routed skill asks an intake question after this. Answer each one's intake from these four answers.

## Step 2. Pick one video type

| Job | Type skill | What it contributes |
|---|---|---|
| The app or site runs and its pages can be captured | `video-shotcraft` | Real page capture (full-page 2x textures, element crops, layout table) and shot cards as a motion vocabulary |
| The source is readable but the app cannot be run or captured, or the flow needs data that does not exist | `synthetic-ui-demo` | Screens rebuilt as static React, scripted cursor, click targets measured from stills |
| A clip of 15 to 25 s to share a launch, with music | `brag-slim` | Hook, reveal, highlights, punchline structure and beat-timed cuts |
| A screen recording or narrated footage to dress | none | The studio's own steps: audit, cut list, `ScreenFrame`, captions |

Pick exactly one row. Two type skills never run on the same cut.

Read the chosen skill's `SKILL.md` in full, then apply these limits:

- `video-shotcraft`: use the autonomous route (`references/pipeline.md`). Skip its three-mode question and its Ink Press template unless the user names the template. Take capture method and shot cards from it. Its light effects, particles and glints are out.
- `synthetic-ui-demo`: its `lib/components` (`Stage`, `Cursor`), `tools/qc.py` and `voiceover.py` are not in the studio. Use `remotion/kit` (`ScreenFrame`, `BrowserShots`) and `tools/bin/check-final`, and add a missing piece to the kit. No generated voice. The voice is the user's recording.
- `brag-slim`: tones `polished` or `default` only. Write to `projects/<p>/review/`, not `brag-output/`.

## Step 3. Add the motion-graphics family

Every job loads `motion-graphics` for its hard visual rules and `references/rejected-patterns.md`, and `cinematic-camera` for the camera. Add `terminal-inserts` only for a CLI beat and `article-highlights` only for an article or press beat.

The family runs under these changes:

- **Intake.** Already done in step 1. Its Instagram-only format question is replaced by the format from intake.
- **Camera.** One world and one camera rig per video, moving hold, travel, hold. When the type is `synthetic-ui-demo`, the `Stage` camera is that one camera and follows the same choreography.
- **Gate.** See step 5. With the gate off, do not run `promptible-gate.mjs`, do not write `.promptible/` files and do not wait for `BUILD AUTHORIZED`.
- **Text.** "No redundant narration text" applies to graphics. Burned-in captions are a separate layer and stay.

## Step 4. Script and plumbing, as needed

- **Script.** With an existing script or recording, use it word for word. To draft one, load `technical-video-script` for its two-column beat sheet only. Skip its interview, its YouTube description and its AI voice options. Write the draft in first person as the sole builder, mark it as a draft, and stop for the user's edit before anything is recorded or animated.
- **Remotion code.** `remotion-best-practices`, the copy in the studio's `.claude/skills/`.
- **Media work.** `ffmpeg` for conversion and probing. Final renders go through `tools/bin/render-final`, never a plain Remotion render.
- **Motion craft.** Load on demand, as advice inside the look owner's rules: `motion-art-direction` once at the beat sheet to fix one easing family and one timing scale, `animation-principles` when a move feels stiff or floaty, `kinetic-typography` for a title or caption reveal.

## Step 5. QA

The QA owner is the studio. A cut is ready to show when it passes the studio's self-check in `AGENTS.md` (contact sheet of the whole render, the seconds around each cut, `tools/bin/check-final`) and the always-on rules above. The user's review is the verdict.

Each family skill's "first-pass rejection gate" is a checklist to read once against the contact sheet. It is not a loop. The studio's limit of three fix passes covers all checks together. After that, show the cut and list what is left.

**Critic gate, off by default.** It turns on when the config says `critic gate: on` or the request says so ("run the critic gate", `--gate`). When on:

1. Run the motion-graphics stages 2 to 7 as written, with `--format 16:9` or the intake format, and `--background` from the intake surface.
2. Start the critic as a fresh subagent on the `critic model`. It never sees the builder's reasoning.
3. Stop after `critic rounds` rounds whatever the score. Show the user the render, each round's scores and where the rounds disagreed. Never start another round without the user's word.

## Step 6. State the routing plan, then work

Before any build, print the plan in this shape. On a dry run ("dry run", "plan only", "routing plan"), print it and stop: ask nothing, write nothing, render nothing, and list unanswered intake under open questions with the default each would take.

```
Routing plan: <job in one line>
Project: <studio>/projects/<p>   (new or existing, where the last session stopped)

Intake
  Format:   <value>   (from request | brief | config)
  Surface:  <value>   (source)
  Type:     <skill or "recording">   (why this row)
  Script:   <source>

Owners
  Intake: editor-mode | Workflow: studio AGENTS.md | Look: motion-graphics under STYLE.md
  Camera: cinematic-camera | QA: studio self-check | Script: the user's words
  Critic gate: off | on, capped at N rounds

Skills that run        <skill: the one job it does here>
Skills that defer      <skill: what it gives up>
Skills not loaded      <skill, skill>

Steps                  <the studio steps this job will take, with each stop point>
Conflicts found        <brief or asset lines that contradict a rule, each with the question>
Open questions         <only what the user must answer>
```

After the plan, follow the studio's `AGENTS.md` steps and stop points. They are the workflow. When the user wants the whole job run end to end ("automate it", "do the whole thing", "and put it on Upwork"), continue with the `automate` skill in this plugin: it does every reversible step, stops only at the script, review, approval and public-change gates, and covers Canva material, the cover, gallery slides and the Upwork update. A "redo this video" job starts from the project's `NOTES.md` and existing `src/`, keeps what the user approved and routes the same way.
