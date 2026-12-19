# Setup (any computer)

Assume the user may be new to this. Use short sentences and one step at a time. **Install what's missing automatically when the request says to set everything up; otherwise ask first.** The user creates accounts themselves. Never print API key values: only check whether a key is set.

## 1. Detect the machine
Fastest: `python scripts/check_setup.py` (Windows: `python -X utf8 ...`; mac/Linux: `python3`). It prints the whole table below with this OS's install commands. If Python itself is missing, check by hand and report a ✅ / ❌ table:

| Check | Windows (PowerShell) | macOS / Linux (bash/zsh) |
|---|---|---|
| OS, CPU, GPU | `Get-CimInstance Win32_VideoController` | `uname -a`, mac: `system_profiler SPDisplaysDataType`, Linux: `nvidia-smi` |
| ffmpeg (required) | `ffmpeg -version` | same |
| Python 3.10+ (required) | `python --version` | `python3 --version` |
| numpy, scipy, Pillow | `python -c "import numpy, scipy, PIL"` | `python3 -c ...` |
| Node 18+ (motion graphics) | `node -v` | same |
| git | `git --version` | same |
| Fonts | Helvetica Neue, Li Ador Noirrit (Bangla), or brand fonts | mac has Helvetica Neue built in |

## 2. Install what's missing (one command at a time)

| Tool | Windows | macOS | Linux (Debian/Ubuntu) |
|---|---|---|---|
| ffmpeg | `winget install Gyan.FFmpeg` | `brew install ffmpeg` | `sudo apt install ffmpeg` |
| Python | `winget install Python.Python.3.12` | `brew install python@3.12` | `sudo apt install python3 python3-venv python3-pip` |
| Node LTS | `winget install OpenJS.NodeJS.LTS` | `brew install node` | `sudo apt install nodejs npm` (or nvm) |
| git | `winget install Git.Git` | `xcode-select --install` | `sudo apt install git` |
| Python libs | `pip install numpy scipy pillow` (use a venv: `python -m venv .venv`) | same with `python3` | same |

Homebrew on a Mac without it: https://brew.sh (one pasted command). After installing on Windows, close and reopen the terminal so PATH updates. Scoop (`scoop install ffmpeg nodejs-lts python git`) is an alternative to winget.

Python note: on Windows run Python helpers with `python -X utf8 ...`, or Bangla and other non-Latin text crashes the console. On mac/Linux UTF-8 is the default.

## 3. Transcription (word-level timestamps are required)
One small script, `~/video-edit-tools/transcribe.py`, shared by every project. Build it during setup. Run it on a project's videos: it writes word-level JSON (`[{word, start, end}]`) plus a plain transcript to that project's `02 Project files/Transcripts` and reuses them unless the media changed.

| Language | Engine | How |
|---|---|---|
| **English (default)** | **NVIDIA Parakeet TDT 0.6B**, offline, free | Runs on this computer. Use the `onnx-asr` package (Windows, Linux, Intel Mac) or `parakeet-mlx` (Apple Silicon). No account or key. |
| **Bangla** (often mixed with English) | **Deepgram** (Nova-3, `language=bn`), online | Needs a free Deepgram account and API key. For mixed speech, also run an English pass and merge it, so English words come out in English letters (`workshopটা`, `online-এ`). Offline Whisper is unusable on Bangla: it loops on one wrong phrase. |

**API keys, safely.** The key never goes in chat, in the project folder or in git:
- `transcribe.py --keys` starts a tiny local page on `127.0.0.1` (Python standard library only) with one password field and plain steps: sign up at deepgram.com, open API Keys, create a key, paste it here.
- The page saves the key to a config file in the user's home folder (`~/.video-edit/keys.env`, readable only by the user), then checks it with one tiny request and shows OK or the error.
- Nothing prints the key afterwards. The script reads it from that file or from `DEEPGRAM_API_KEY`.

## 4. Engines (install when the stage needs them)

**video-use** (transcript-driven cutting helpers; optional, the bundled scripts cover the core):
```
git clone https://github.com/browser-use/video-use
cd video-use && python -m venv .venv && .venv/bin/pip install -e .     # Windows: .venv\Scripts\pip
```
Link or copy it into the skills folder (`~/.claude/skills/video-use`) if the user wants it as a skill. Use its transcript packer (`helpers/pack_transcripts.py`) to read takes side by side. Don't use its ElevenLabs-only transcribe step if the user picked another engine; feed it any transcriber's word JSON.

**HyperFrames** (HTML + GSAP compositions rendered to video by headless Chrome; used for all motion graphics):
```
npx --yes hyperframes@0.9.19 --help        # no install needed, Node 18+
npx --yes hyperframes@0.9.19 render --fps 24000/1001 --quality looks --workers 6 -o out.mp4      # in the composition folder
npx --yes hyperframes@0.9.19 snapshot --at 1.0,5.2 --no-end -o snaps                               # quick frame checks
```
Pin the version, so a later release doesn't change the render. `--quality draft` is fast for checks; `--quality delivery --video-frame-format png` for finals. `--resolution 4k` for 4K masters.
Fallback if HyperFrames is unavailable: the same HTML/GSAP page captured with Playwright frame by frame, or ffmpeg overlays for simple text. Say so before falling back.

**Review app**: Review Room (timecoded comments, pins, drawings, versions, an MCP server for Claude):
```
npm install -g github:push-on/review-room#release
reviewroom serve --open                # http://127.0.0.1:8765
reviewroom setup                       # connects its MCP tools to Claude Code (Codex/Gemini: add its MCP server in their config, or use the CLI/HTTP API)
```
Its data lives in `~/ReviewRoom`. From a source checkout: `node bin/reviewroom.js serve --open` / `... setup`. If the user can't install it, fall back to `review.md` → "Without Review Room".

## 5. Assets the workflow expects (ask where they are on this machine)
- **Brand kit**: logo PNG/SVG (white and colour), fonts, brand colours.
- **SFX library**: whooshes (air, punch, light), risers, impacts/booms, shines/sparkles, foley (lock, paper, card), button clicks. Any good library works. Keep a path list in `project.md`.
- **Music library**: tracks with BPM/genre in the file names or tags.
- **Overlays**: light leaks (orange wipe), film textures.
- **Icons**: Lucide (open source, ISC). `npm i lucide` or the CDN `https://unpkg.com/lucide@latest`. Bundle the file into the composition so renders work offline.
- **GSAP**: `npm i gsap`. Copy `gsap.min.js` and `CustomEase.min.js` into the composition's `assets/vendor/`.

## 6. Paths on a different machine
The scripts take every path as an argument; nothing is hard-coded to one PC. If an old project points at folders that don't exist here, update those few paths in the project's scripts and say which files changed.

## 7. GPU notes
- NVIDIA: ffmpeg NVENC (`hevc_nvenc -preset p7 -tune hq -rc vbr -cq 12-14`) for fast intermediates. Vulkan libplacebo can apply 3D LUTs on the GPU. HEVC 4:2:2 10-bit (Sony S-Log) has no hardware decode before RTX 50, so decode on CPU.
- Apple Silicon: `hevc_videotoolbox` / `h264_videotoolbox` for fast encodes; keep finals on libx264/libx265 for quality control.
- No GPU: libx264 `-preset medium -crf 14` drafts are fine; run segments in parallel (`--jobs`).
- Show render progress (frame / total, ETA) for anything longer than a minute.

## 8. Done
Confirm in one line, e.g. "ffmpeg ✅ Python ✅ Node ✅ Deepgram ✅ HyperFrames ✅ Review Room ✅". List anything that needs the user (keys, sign-ins).
