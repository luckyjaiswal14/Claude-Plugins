# Video production notes

What runs well without a GPU or large downloads, and what to approve first. "Free to download" is not "free for commercial use": check each licence.

## Works with light tooling
| Tool | Role | Licence |
|---|---|---|
| `hyperframes` (skill) | HTML to video, motion graphics, title cards (needs ffmpeg and Chrome) | Apache-2.0 |
| `ffmpeg-skill` | Cuts, joins, captions, vertical crops, loudness | MIT |
| `auto-editor` | Silence- and motion-based cuts | Unlicense |
| `scenedetect` (PySceneDetect) | Scene boundaries | BSD-3-Clause |
| `yt-dlp` | Download media or subtitles you may lawfully fetch | Unlicense |

## Suggested workflow
1. Script and shot table (shot, visual, voice-over, duration).
2. Motion graphics and titles with HyperFrames.
3. Edit with ffmpeg-skill; remove dead air with auto-editor; locate cut points with scenedetect.
4. Subtitles: create caption files from speech (a speech model downloads on first use: approve it) or read existing YouTube subtitles.
5. Voice-over: record your own or use a licensed service you choose.
6. Render, then probe or play the output before calling it done.

## Evaluate before installing (approval, accounts, apps or big models)
- **Editors and apps:** Blender MCP (GPL-3.0; needs Blender), TouchDesigner MCP, DaVinci Resolve MCPs, After Effects and Adobe MCPs (paid apps), OBS.
- **Code-based video:** Remotion (source-available: companies may need a paid licence), Revideo, Motion Canvas, Manim (Cairo/LaTeX), MoviePy (library).
- **Speech:** whisper.cpp (small binary, models 150 MB to several GB), WhisperX (PyTorch).
- **Heavy local models (GPU and tens of GB):** ComfyUI, Wan 2.2, FramePack, LivePortrait, LatentSync, Real-ESRGAN, RIFE, MusicGen, ACE-Step, Kokoro, Coqui TTS, Bark, CosyVoice, Fish Speech. Several carry non-commercial terms on code or weights.
- **Agentic pipelines:** OpenMontage, FrameJam, Nakkash.

Verify any upstream before use: ownership, licence, recent maintenance and install scripts.
