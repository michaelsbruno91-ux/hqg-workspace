# HQG-Workspace (High Quality GIF)

A local workflow for producing high-quality GIFs from video files using FFmpeg and Stacher.

## Prerequisites

- **FFmpeg** — installed via `winget install Gyan.FFmpeg` (v8.1+)
- **Stacher** — download from [stacher.io](https://stacher.io) for a GUI download manager
- **Git Bash** — for running the shell script on Windows

## Folder Structure

```
HQG-Workspace/
├── downloads/      # Place source video files here
├── output/         # Generated GIFs land here
├── make-gif.sh     # Core conversion script
└── README.md       # This file
```

## Usage

### Step 1 — Get your video

Use Stacher to download any YouTube/web video into the `downloads/` folder.

### Step 2 — Convert to GIF

Open **Git Bash** inside `HQG-Workspace/` and run:

```bash
./make-gif.sh downloads/your-video.mp4 <start_time> <duration>
```

**Arguments:**

| Argument     | Description                          | Example  |
|--------------|--------------------------------------|----------|
| `input.mp4`  | Path to source video                 | `downloads/clip.mp4` |
| `start_time` | Start timestamp (seconds or HH:MM:SS) | `30` or `0:00:30` |
| `duration`   | Length of GIF in seconds             | `5`      |

**Example — clip from 0:30 for 5 seconds:**

```bash
./make-gif.sh downloads/clip.mp4 30 5
```

Output will be saved to `output/clip.mp4.gif`.

## How It Works

The script uses a two-pass FFmpeg approach for maximum GIF quality:

1. **Pass 1** — Generates an optimized color palette from the specific clip (720px wide, 24fps, Lanczos scaling)
2. **Pass 2** — Renders the final GIF using that palette (`paletteuse`)

This avoids the washed-out colors typical of single-pass GIF conversion.

## Tips

- Keep clips under 10 seconds for manageable file sizes
- 720px wide at 24fps is a good balance of quality vs. size
- To change output size, edit `scale=720:-1` in `make-gif.sh`

---

*Workflow set up by Claude — May 2026*
