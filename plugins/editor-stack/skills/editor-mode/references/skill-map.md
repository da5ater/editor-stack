# Skill map and conflicts

Read on 2026-12-13 from `~/.claude/skills/`. Each skill has one job under editor-mode.

## One job per skill

| Group | Skill | Its one job here | Runs |
|---|---|---|---|
| Front door | `editor-mode` | Intake, routing, owners | Always |
| Workflow | studio `AGENTS.md` + `STYLE.md` | Steps, stop points, house style, file layout | Always |
| Video type | `video-shotcraft` | Promo built from real page captures, shot cards | One of these, or none for a recording |
| Video type | `synthetic-ui-demo` | App screens rebuilt in React with a scripted cursor | |
| Video type | `brag-slim` | Short shareable launch clip with music | |
| Look | `motion-graphics` | Hard visual rules, rejected patterns, optional critic gate | Always |
| Camera | `cinematic-camera` | One world, one camera rig, hold then travel then hold | Always |
| Look | `terminal-inserts` | A CLI beat | Only for a terminal beat |
| Look | `article-highlights` | An article or press beat with marker highlights | Only for an article beat |
| Script | `technical-video-script` | Two-column beat sheet for a draft | Only when a script must be drafted |
| Plumbing | `remotion-best-practices` | Remotion code rules | Whenever composition code is written |
| Plumbing | `ffmpeg` | Convert, probe, tile frames | As needed |
| Motion craft | `motion-art-direction` | Fix one motion language at the beat sheet | On demand |
| Motion craft | `animation-principles` | Diagnose a move that feels wrong | On demand |
| Motion craft | `kinetic-typography` | Title and caption reveals | On demand |

## Conflicts and how editor-mode settles them

| # | Conflict | Who says what | Settled as |
|---|---|---|---|
| 1 | Five intakes | `motion-graphics`, `cinematic-camera`, `terminal-inserts` and `article-highlights` each ask format and background. `video-shotcraft` asks which of three modes. `technical-video-script` runs a 13-question interview. The studio has `BRIEF.md`. | editor-mode asks once. Every other intake is answered from it. |
| 2 | Format | The family offers only 4:3 and 9:16 Instagram sizes and allows 16:9 "only when explicitly requested". The studio and Upwork are 16:9, 1920x1080. `brag-slim` defaults to landscape. | Intake format wins. An Upwork job counts as an explicit 16:9 request. |
| 3 | Five quality gates | `motion-graphics` has the `promptible-gate.mjs` script with an independent critic (every category 8/10, average 8.5). `cinematic-camera`, `terminal-inserts` and `article-highlights` each have a "revise privately until the gate passes" list. `video-shotcraft` has a final check with beat-error limits. `synthetic-ui-demo` uses `tools/qc.py`. `brag-slim` checks stills. The studio has a self-check with three fix passes. | The studio self-check is the gate. The other lists are read once as checklists. The critic gate is off unless asked for, and capped. |
| 4 | The critic never converges | On CMS v4 the critic ran 4 rounds with contradictory scores and never passed. Likely cause, not measured: each round starts a fresh critic that does not know what the last one asked for. | Off by default. When on: `critic rounds` cap, then the user decides. |
| 5 | Build blocked on paperwork | `motion-graphics` forbids composition code before `BUILD AUTHORIZED` and delivery before `DELIVERY AUTHORIZED`. | With the gate off the script is not run. The studio's stop points (beat sheet, style test, motion sample) do that job with the user's eyes. |
| 6 | Look | `video-shotcraft` derives the look from the product's own tokens and allows single light effects, particles and glints. `brag-slim` has tone presets up to `chaotic`. `kinetic-typography` offers blur and glow reveals. `motion-graphics` bans all glow and gradients. `STYLE.md` sets fonts, one accent and no texture. | `STYLE.md` first, then `motion-graphics`. Other skills contribute structure and timing, never effects. |
| 7 | Surface | The LMS brief and older studio work say dark. The user's rule since CMS v4 is warm light. `motion-graphics` says never default to dark silently. | Warm light. A brief that says dark is a conflict to raise, not to follow. |
| 8 | Camera | `cinematic-camera` wants one world and one rig. `video-shotcraft` gives each shot card its own camera. `synthetic-ui-demo` has the `Stage` camera prop. `STYLE.md` limits zooms to what the narration names. | One camera per video under `cinematic-camera` rules. Shot cards are moves inside that world. |
| 9 | Words on screen | `motion-graphics` bans redundant narration text. The studio requires burned-in captions. `technical-video-script` writes narration. `brag-slim` writes share copy. | Captions stay and come from the user's recorded words. Graphics do not restate them. Drafts are drafts until the user edits them. |
| 10 | Voice | `synthetic-ui-demo` and `technical-video-script` offer generated or cloned voice. The studio records the user per section. | The user's voice only. |
| 11 | Missing tools | `synthetic-ui-demo` names `lib/components`, `tools/qc.py`, `voiceover.py` and example projects that the skill folder does not ship and the studio does not have. | Use `remotion/kit` and `tools/bin/check-final`. Add a missing piece to the kit. |
| 12 | Where files go | `motion-graphics` writes `.promptible/` and `out/`. `brag-slim` writes `brag-output/`. `video-shotcraft` builds its own Remotion project. The studio has `projects/<p>/review/` and `outputs/<p>/`. | The studio layout. One Remotion project, the studio's. |
| 13 | Final render | The family and `video-shotcraft` render with plain Remotion. The studio measured a colour shift that way. | `tools/bin/render-final` for every final. |
| 14 | Sound | `video-shotcraft` wants every cut on a beat and Freesound effects. `brag-slim` composes its own track. `STYLE.md` puts music 12 to 18 dB under the voice and effects only for emphasis. | `STYLE.md` audio. Beat sync applies only to a music-led clip with no voice. |
| 15 | Stop points against autonomy | `video-shotcraft` autonomous mode and `brag-slim` run to a finished video without stopping. The studio stops at the cut list, beat sheet, style test, motion sample, review and final. | The studio's stop points. |
| 16 | Honest credit | The studio says on-screen claims must be true and shown. The user's rule is portfolio copy as the builder of the whole project. Some briefs still carry contribution percentages. | First person, whole project, no percentages. Facts about the product itself still have to be true and shown. |
