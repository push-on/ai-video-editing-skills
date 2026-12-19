# AI video editing skills

Skills for editing videos with Claude: talking-head cuts, colour grading, captions (Bangla and English), HyperFrames motion graphics, music and SFX, review rounds and delivery.

## One-click install

**Mac or Linux:** open Terminal and paste:
```bash
curl -fsSL https://raw.githubusercontent.com/push-on/ai-video-editing-skills/main/install.sh | bash
```

**Windows:** open PowerShell and paste:
```powershell
irm https://raw.githubusercontent.com/push-on/ai-video-editing-skills/main/install.ps1 | iex
```

The installer copies the skills into Claude's skills folder (`~/.claude/skills`), and into Codex and Gemini too if they are on the computer. It also installs the free fonts in `fonts/` (English sans, serif and display, and Bangla) for your user account, skipping any already installed. No admin password is needed. A skill that is already installed is moved to `skill-backups` first, never deleted. Restart Claude afterwards.

## What's inside

| Skill | What it does |
|---|---|
| `video-edit-pipeline` | The whole editing workflow, stage by stage: setup, organize, transcribe, rough cut, colour, motion graphics and captions, sound, review, versions, vertical 9:16 and export. Includes the house taste guide and helper scripts. |

## Transcription
Setup builds one small script, `~/video-edit-tools/transcribe.py`, shared by every project:
- **English:** NVIDIA Parakeet, offline and free.
- **Bangla:** Deepgram. A local page on `127.0.0.1` lets you paste your API key safely; it is saved in your home folder and never shown again.

## Related tools
- Review Room (video review with timecoded comments): https://github.com/push-on/review-room
- video-use (transcript-driven cutting helpers): https://github.com/browser-use/video-use
- HyperFrames (HTML/GSAP motion graphics to video): https://hyperframes.heygen.com

## License
MIT. Fonts, music, footage and brand assets are not included.