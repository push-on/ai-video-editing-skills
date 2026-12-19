# Review loop

Every render the user should see goes into **Review Room** (setup.md): timecoded comments, pins with notes, drawn boxes, versions and an MCP server Claude can use. Upload review renders only: never raw footage or voice recordings unless asked.

## Each round
1. Make sure the app is running: `reviewroom serve --open` (or `node <repo>/bin/reviewroom.js serve --open`); skip if http://127.0.0.1:8765 already answers.
2. `add_video` on the **same asset** for a new cut of the same piece, so it becomes the next version. Use a new asset (by `title`) for a genuinely new deliverable (Ending A, Vertical A, …).
3. Give the user the direct link: `http://127.0.0.1:8765/p/<project>/a/<asset>?v=<n>`.
4. Read feedback: `list_comments`, then `get_frame` for **every** comment. The frame shows their pins and drawn boxes in red. The box is the instruction ("place caption here", "avoid this area"). Coordinates are 0–1 fractions of the frame.
5. Write every comment into the review log first. Then fix them one at a time, each with real attention. A comment pinned at one moment often states a rule for the whole video ("same issue in all text", "bigger captions"): apply it everywhere and say so.
6. Render, extract the frames at each comment's timecode, and check the fix yourself before uploading.
7. Upload, then `reply` on each comment: what changed, with numbers. `resolve` only what you fixed and checked. Use `set_status needs-review` on the new version.
8. Leave a short Claude note at 0.5 s of the new version summarizing what's new in it (resolve these old notes when superseded).

## Interpreting comments
- Ambiguous target ("add out animation for the box")? Pick the most likely reading, do it, and say in the reply which one you picked and that you'll do another if they mark it.
- "I like the previous one better" → restore exactly that version's settings (keep backups per version).
- "Too much" → revert to the last approved state, then change less.
- Several reviewers (e.g. a teammate with numbered notes #1–#7): treat them all as tasks and keep their numbering in replies.
- A note in another language or mixed language ("Arekta ending ache..." = "there's another ending..."): read it carefully, it may define a new deliverable.

## Document the process
Keep `review/PROCESS_LOG.md`: per version, a "Built with" line (tools, references, tracks, LUTs, fonts), then each comment with its frame and the reply. A small exporter script can rebuild it from the review app's API (`GET /api/projects/<p>`, comments with `t`, `v`, `pins`, `replies`). The user uses this to document their process.

## Housekeeping
- "Delete v3, v5" → move those versions to the app's trash (the API `DELETE /api/projects/<p>/assets/<a>?v=N` does that; nothing is hard-deleted).
- "Override v18" → re-render and replace that version's file in place instead of adding a version (ask if unsure).
- Stop or start the server when asked; it's fine to leave it running otherwise.

## Without Review Room
If it can't be installed: render to `02 Project files/edit/review/<name>_vN.mp4`, show a contact sheet of key frames inline, and ask the user to send comments as `timecode: note` lines (or draw on a screenshot). Keep the same log format. Never use a generic media player or preview pane as the review surface when Review Room is available.
