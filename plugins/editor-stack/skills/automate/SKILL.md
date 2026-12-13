---
name: automate
description: This skill should be used when the user wants a whole portfolio video job run end to end without being walked through each step, such as "automate the LMS video", "do the whole thing", "redo it and put it on Upwork", "/automate", or "run editor-mode on autopilot". It runs editor-mode's routing, does every reversible step itself, stops only at the user's gates (script, review, approval), and finishes with the final files, the cover, the gallery slides and the Upwork project update.
---

# Automate

editor-mode decides who owns what. This skill runs the job through to the end. It uses the same owners and the same always-on rules, and adds the steps that came after the video in past jobs: Canva material, cover, gallery slides, and updating the Upwork project.

Load `editor-stack:editor-mode` first and follow its intake and routing. Everything below runs inside that plan.

## Principle

Do every reversible step yourself and report it. Stop only at these gates:

1. **Script.** The user records their own voice, so they must approve the words first.
2. **Review.** The user watches the review render and sends notes in one batch.
3. **Approval.** "Approved" makes the review render the final.
4. **Public changes.** Updating a live profile or publishing a repo needs the user's words in chat for that change. A request like "update them on Upwork" counts as that yes.

At each gate, send one push notification that leads with what the user must do. Never end a turn on "tell me when" while reversible work is left.

## Steps

### 1. Script (gate)
- Start from the project's `SCRIPT.md` and `NOTES.md`. For a sales redo, read 30 or more recent client posts in the niche and order the script around what they ask for. Write the research table into `SCRIPT.md`.
- Write the script in first person, as the sole builder. Mark every unconfirmed fact as `[[...]]`.
- Stop for the user's edit, then for the recording.

### 2. Voice
- Copy the take into `assets/<p>/voice/` and transcribe it with `tools/bin/transcribe`.
- Check every number and every proper noun by re-transcribing a short clip around it. Whisper glues numbers to the previous segment and mishears words that sound alike. Fix `words.json` by hand and note each fix.
- Cut the voice with a `voicecut` plan: tempo about 1.08, short gaps. Keep the speaker's own ad-libs only when they add something.

### 3. Material
- **Captures:** use the project's demo kit with sample data. Seed rows in the demo DB for screens that need content, such as a chat thread. Make a dev-only screen match production; for example, remove a dev login form when production shows only SSO. Never invent a screen.
- **Downloaded packs** (the user's Downloads, MegaBasterd, Torrents): use them for SFX (soft whooshes, one tonal boom, a riser into a hit, a tonal signal at the CTA) and at most one film burn. Skip light leaks (no glow) and retro looks such as VHS, CRT and punch holes. Ask once whether the packs are licensed for a public portfolio.
- **Canva** (the user's Canva Business account in Chrome): use human-made material that the agent customises, never Canva's AI generators.
  - Music: search Audio, pick a human composer's instrumental, add it to a scratch video design, then Share → Download MP4 and extract the audio. Cut a bed from the track's opening plus its real ending, and loudnorm it to −16 LUFS.
  - Hand-drawn elements (arrows, circles, underlines, checks, quote marks): in a blank 16:9 presentation, put each element on its own page, then download all pages as PNG at 3× with a transparent background. Trim each with `magick -trim`, recolour it to the accent with `-fill <accent> -colorize 100`, and use it as a mark on the slides. No handwritten words: those would be copy the user never wrote.
  - The Canva connector may be signed in to a different account than Chrome. If export says "not allowed", use Chrome.

### 4. Build, self-check, review (gate)
- Build one composition, following editor-mode's camera and look owners.
- Run the studio self-check: a contact sheet of the whole render, the seconds around each cut, the first and last 2 s, and `tools/bin/check-final`. Then send the review render and stop.

### 5. Final (after approval)
- Render with `tools/bin/render-final` to `outputs/<p>/<p>-portfolio.mp4`. Build the SRT from the cut-voice timeline. Archive the previous final to the storage drive, never delete it.
- Cover: 1600×1200 in the video's look. Use one headline that answers the hook and four short chips, with real screens only. Check it at 400 px wide.
- Gallery slides: re-skin every case-study slide to the same surface. Quotes stay word for word.

### 6. Upwork update (public, needs the user's yes)
Do this in Claude in Chrome, on the user's own profile.

1. Go to Profile → Portfolio, open the project's **More options** menu and choose **Edit**.
2. Replace the video block. Delete the old one with the block's trash button, upload the new file into the hidden `video/mp4` file input, and move it up with the arrow buttons to where the old one was.
   - The browser upload tool takes files under 10 MB. Re-encode a copy at CRF 23 for the upload; Upwork shows video at 1000×562 anyway.
3. Replace gallery images the same way, through the `image/*` file input. Keep their order.
4. Go through **Next: Preview** and **Next: Thumbnail**, upload the cover into the cropper's file input, and **Save**. Saving publishes the project.
5. Reopen the public profile and check the card's thumbnail and the video's duration. Close every tab you opened.

Browser work must never take over the user's screen. Keep Chrome on a background workspace, never focus, maximize or resize the user's windows, and drive pages with `javascript_tool` (DOM clicks, reading state), `find` and `read_page`. Mouse actions, screenshots and file uploads activate the Chrome window, and the window manager may then jump the user's screen to it. Use them only when there is no script route, keep them to one short burst, and warn the user first. If the Chrome page area is too short to work in (check `innerHeight`), ask the user to fix it. Never restart Chrome mid-job: a restart signs the user out of Upwork, and signing in is theirs to do.

### 7. Persist
Append the session to `NOTES.md`: decisions, each words-file fix, which packs and Canva assets were used, what is public and where. Commit under the personal git profile.
