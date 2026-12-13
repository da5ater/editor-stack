# editor-stack

A Claude Code plugin, built the way pstack is. Its front door is the `editor-mode` skill. Hand it a video job (a project, a screen recording, a script, or "redo this video") and it routes the job through the video skills already installed in `~/.claude/skills/`, so they work as one system.

The video skills each assume they run alone. Left to themselves they ask five separate intakes and run five separate quality gates. editor-mode asks once, names one owner per job, and tells the rest to defer.

## Which skill does what

| Job | Owner | Others defer how |
|---|---|---|
| Intake (format, surface, video type, script source) | `editor-mode` | No other skill asks a question |
| Steps, stop points, file layout | The studio, `~/Personal/video-studio/AGENTS.md` | Type skills do not run straight through to a finished video |
| Video type, pick one | `video-shotcraft` (real page captures), `synthetic-ui-demo` (screens rebuilt in React, scripted cursor), `brag-slim` (short launch clip), or none for a screen recording | Never two on one cut |
| Look | `motion-graphics` under the studio's `STYLE.md` | Other skills give structure and timing, never effects |
| Camera | `cinematic-camera` | One world, one camera per video |
| CLI beat, article beat | `terminal-inserts`, `article-highlights` | Loaded only for that beat |
| Script | Mohamed's own words. `technical-video-script` only shapes a draft beat sheet | No generated voice, no rewritten lines |
| Remotion code, media work | `remotion-best-practices`, `ffmpeg`, `tools/bin/render-final` | No plain Remotion render for a final |
| Motion craft | `motion-art-direction`, `animation-principles`, `kinetic-typography` | Advice on demand |
| QA | The studio self-check, then Mohamed's review | Each skill's own gate is read once as a checklist |
| Critic gate (`promptible-gate.mjs`) | Off by default | On by flag, capped at 2 rounds |

The 16 conflicts found between the skills, and how each is settled, are in [skill-map.md](plugins/editor-stack/skills/editor-mode/references/skill-map.md).

## Automate

`/automate` (or "do the whole thing", "and put it on Upwork") runs a portfolio job end to end under editor-mode's routing. It does every reversible step itself and stops only at four gates: the script, the review, the approval, and any public change. Along the way it covers voice fixes, the user's downloaded SFX packs, human-made Canva music and hand-drawn elements, the final render, the cover, the gallery slides, and the Upwork project update in Chrome. See [automate/SKILL.md](plugins/editor-stack/skills/automate/SKILL.md).

## Always-on rules

Warm light by default. No glow, neon or gradients. Real assets only. Captions in Mohamed's own words. Portfolio copy written as the builder of the whole project.

## Use

```
/editor-mode 30-second Upwork video for the LMS project
/editor-mode dry run: redo the CMS video
/editor-mode dress assets/dsr/demo.mp4, run the critic gate
```

"dry run" prints the routing plan and stops. Nothing is written or rendered.

## Config

`~/.claude/editor-stack.md`, one line per role, the same idea as `~/.claude/pstack-models.md`. The template is [editor-stack.md](plugins/editor-stack/editor-stack.md).

| Line | Default |
|---|---|
| `studio` | `~/Personal/video-studio` |
| `format` | `16:9 1920x1080 30fps` |
| `surface` | `warm light` |
| `video type` | `ask` |
| `intake owner`, `workflow owner`, `look owner`, `camera owner`, `qa owner`, `script owner` | `editor-mode`, `studio`, `motion-graphics`, `cinematic-camera`, `studio`, `mohamed` |
| `critic gate` | `off` |
| `critic rounds` | `2` |
| `critic model` | `opus` |
| `session hook` | `on`. `off` stops the session-start line that points video jobs at editor-mode |

## Install

```bash
claude plugin marketplace add da5ater/editor-stack
```

```bash
claude plugin install editor-stack@editor-stack
```

```bash
cp -n ~/Personal/editor-stack/plugins/editor-stack/editor-stack.md ~/.claude/editor-stack.md
```

After editing the plugin, raise `version` in both manifests, then:

```bash
claude plugin marketplace update editor-stack && claude plugin update editor-stack@editor-stack
```

## Layout

```
.claude-plugin/marketplace.json          local marketplace, one plugin
plugins/editor-stack/
  .claude-plugin/plugin.json
  editor-stack.md                        config template
  hooks/                                 SessionStart: prints the editor-mode pointer
  skills/editor-mode/SKILL.md            the router
  skills/editor-mode/references/skill-map.md
  skills/automate/SKILL.md               end-to-end run: script → final → cover → Upwork
```

## How it was built

Modeled on pstack (`poteto-mode` router, SessionStart mandate, `pstack-models.md` sheet, marketplace with `plugins/<name>`). Written with pstack's "Authoring a skill" playbook, `plugin-dev:skill-development` for the SKILL.md rules, and `pstack:unslop` for the prose. `pstack:automate-me` was read but not run: it mines chat history for working style, and this skill routes other skills instead.
