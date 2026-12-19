---
name: video-edit-pipeline
description: Full video-editing pipeline in the Narratives house style, on any computer (Windows, Mac, Linux). Takes raw footage to a finished, reviewed, multi-format delivery. Covers setup, folder organization, transcription, talking-head rough cut, natural-sounding audio cuts, eye-anchored punch-ins, color grading (S-Log/flat, reference matching, LUTs), word-by-word captions, motion graphics in HyperFrames/GSAP, music and SFX design with ducking, review rounds with timecoded comments, alternate endings, vertical 9:16 redesign with safe zones, and final renders. Use for editing prompts or whenever the user wants to edit, cut, grade, caption, animate, mix, review, version, export, pack or hand over a video project, especially talking-head promos, ads, reels, shorts or YouTube edits; when they share footage, reference videos, LUTs, review comments or "make it look like this" stills; or when they ask how to set up or install the editing pipeline, even if they don't name this skill.
---

# Video edit pipeline (Narratives workflow)

One editor's workflow, written down so any Claude on any machine edits the way this user wants. It goes from raw footage to a finished multi-format delivery.
The user's taste is the core of it: read `references/taste.md` before making any creative choice. It was learned from 100+ review comments, and every rule in it came from a correction.

## Prompt library

Use [Editing prompts](references/prompts.md) for stage-specific requests, follow-up corrections and reusable prompts. When asked for a prompt, give just the relevant wording with the known project details filled in. A request to write a prompt does not authorize starting the edit.

For an editing request, follow the current brief. For talking heads, use Video Use for the rough cut when available, then balance the image. If a manual grade is supplied, locate the matching frame and verify the look on another shot. Continue with the full edit, motion and sound. A later reference can be applied to a locked cut without rebuilding it.

For brief follow-ups, recover the target asset, version and last open note. Preserve approved elements. A request to change one detail applies only to that detail. Treat the examples as starting points and use the project's review and delivery rules.

## How to talk while editing
- **1–2 lines per message.** No recaps or lists of what was done unless asked. The work speaks: frames, before/after grids, the draft video.
- Show progress as a visual (the progress tree, see below), not text. Diagrams: icons first, 1–2 words per node.
- Questions: one line, with the question buttons if your app has them (Codex/Gemini: a numbered choice). Ask only what the footage can't answer.
- When a review round is done, reply on each comment in plain words: what changed, with numbers ("118 px", "0.6 s fade").
- Don't wait for approval between small fixes in a review round. Batch 2–3 major fixes per new version, then keep going.

## The stages
Run them in order. Each stage has a reference file; read it when you reach that stage, not before.

| id | Stage | Read | What happens | User |
|---|---|---|---|---|
| setup | 0 Setup | `references/setup.md` | Detect OS and tools, install what's missing (asks first), pick a transcriber, start the review app | picks transcriber, saves keys |
| organize | 1 Organize | `references/pipeline.md` | Probe every file, sort into the 3-folder structure (move, never delete) | — |
| understand | 2 Understand | `references/pipeline.md` | Word-level transcripts, topic/type/takes/problems, references studied | confirms the plan |
| roughcut | 3 Rough cut | `references/recipe.md` | Best take per beat, audio-snapped cuts, breathing space, crossfades, eye-anchored punch-ins | listens |
| grade | 4 Color | `references/color.md` | Log → Rec.709, grade learned from the user's stills/references, 16-bit chain | approves the look |
| motion | 5 Motion + captions | `references/motion.md` | Word-by-word captions on spoken onsets, scene graphics, transitions, GSAP eases | — |
| sound | 6 Sound | `references/sound.md` | Music choice, dynamic-EQ ducking, motion-only SFX spotted to the picture, loudness | swaps music if needed |
| review | 7 Review loop | `references/review.md` | Upload versions, read timecoded comments, fix, reply, document | comments |
| versions | 8 Versions | `references/delivery.md` | Alternate endings/offers, vertical 9:16 redesign (`references/vertical.md`) | — |
| export | 9 Export | `references/delivery.md` | Final renders in the agreed resolution and quality to `03 Export` | — |

Non-talking-head footage (montage, event, product): skip `roughcut`, build the edit around the music and B-roll beats, and use the same grade, motion, sound and review stages.

**Preserve the full project.** At intake, read [EditPack](references/editpack.md), save the client brief, messages, instructions and skill list in the project, then fingerprint every original take after organizing. Include unused footage, backups, sound and screen recordings. Update the record as new material, feedback and decisions arrive. Keep quoted client messages separate from current instructions.

**Finish once.** After final QC run EditPack yourself. Keep every untrimmed original, all relevant client records, the editing skills, editable assets and finals in one verified local handover on the project drive. Reuse a verified current package. Keep Codex outputs clear. No staging directories, account credentials or automatic deletion. Skip packaging for drafts, previews and workflow-only requests.

## Progress tree (show at every stage change)
1. Read `assets/progress_tree.html`.
2. Edit only its `const STATE = {...}` line: each node id → `"done"`, `"active"` or `"locked"`.
3. Show it with the visualize tool (`show_widget`, call `read_me` once first, silently), titled `pipeline_progress_<stage>`. No visualize tool? Save the HTML to the project and open it in a browser, or skip it and give a one-line status.
4. A click on a node sends "Run/Redo pipeline stage: <name>": treat that as the user's request.

## Non-negotiables (each one came from a mistake)
- **Folders:** `01 Assets` (raw, music, SFX, images), `02 Project files` (every script, transcript, EDL, composition and working render), `03 Export` (finished videos only). Move, never delete. The only exceptions are the rebuildable `02 Project files/edit/cache/` and verified extra copies, as `references/storage.md` describes.
- **Storage:** read `references/storage.md` at intake. Rebuildable renders go in `cache/` with a new folder per version, each final exists once in `03 Export`, and picture-only files go once the sound is muxed and checked. Check free space before big renders. Never hash or list the whole project while editing.
- **Review every visual through the review app.** Never just say "done". Upload the render, link the exact version, and read the comments back. See `references/review.md`.
- **Look before you claim.** Extract frames from the actual render and check them (placement, faces, safe zone, glitches) before uploading. You can't hear, so measure audio (levels at cuts, loudness, ducking) and ask the user to listen.
- **Keep what was liked.** "Improve it" means fix the issue in the version they liked, not replace it. If they say the previous one was better, go back to exactly that and change only what they asked.
- **One variable per grade pass.** A big jump gets rejected ("too much"). Change in small steps from the last approved look, and keep every LUT version so you can revert.
- **No 4K or long final renders until asked.** Iterate on 1080p drafts. When a final is asked for, follow `references/delivery.md`.
- **Secrets:** never print, paste or commit API keys. The user saves keys themselves (a `.env` file or the tool's own key manager).
- **Shared working folders:** if another AI agent edits the same project, work only on your own git branch or worktree, and ask before merging anything from theirs.
- **Backups before big edits:** copy the composition, EDL or script to a `*_vN_backup` file before a risky change, so "go back to v16" is one copy.

## Bundled tools
All are Python 3.10+ with ffmpeg and numpy, and work on any OS. Paths come from arguments. Run each with `--help`.
- `scripts/check_setup.py`: OK / MISSING table for this machine with the install command for its OS (keys shown only as set / not set)
- `scripts/build_edl.py`: plan.json → edl.json (beats, grade, zoom, eye anchor, breathing space)
- `scripts/analyze_cuts.py`: flags cut edges that land mid-speech; run before every render
- `scripts/render_edit.py`: EDL → draft (1080p) or `--final` (source resolution)
- `scripts/find_frame.py`: finds which raw frame a graded still or reference came from
- `scripts/match_still.py`: fits a 3D LUT that reproduces a graded still from its raw frame (numpy + scipy + Pillow)
- `scripts/mix.py`: voice + music + SFX cue sheet → dynamic-EQ ducking → −14 LUFS master
- `scripts/trace_speed_graph.py`: an After Effects speed-graph screenshot → exact GSAP CustomEase
- `scripts/safe_zone_sheet.py`: contact sheet of a 9:16 render with the safe zone drawn on
- `assets/eases.js` (house GSAP curves), `assets/textbreak.js` (WebGL red-glow word renderer), `assets/progress_tree.html`

The deeper engines (video-use for transcript-driven cutting, HyperFrames for HTML/GSAP motion rendering, a review app) are installed per `references/setup.md`. If one is unavailable, each reference file names a fallback.

- `scripts/editpack/editpack.py` (Python 3.11+) consolidates a finished project, checks duplicate content and verifies the handover in place.

## Log as you go
Keep `02 Project files/edit/project.md` (decisions, what each version changed, which LUT/track/font) and a review log (comment → fix, per version). The user documents their process from these.
