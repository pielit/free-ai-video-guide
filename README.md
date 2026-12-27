# 🎬 Free AI Video — In Your Browser, No API Keys

Generate AI videos **for free, locally, through a plain browser UI** — no API key, no subscription, no cloud bill. Built for "GPU-poor" machines: works on **GTX 10XX cards like the Titan X (12 GB)** and even less.

> Last checked: December 2026.

## TL;DR — Titan X (12 GB) or similar

1. `git clone https://github.com/deepbeepmeep/WanGP.git`
2. Windows: run `scripts\install.bat` → then `scripts\run.bat`. Linux/macOS: `bash scripts/install.sh` → `bash scripts/run.sh`.
3. Your browser opens the WanGP UI → pick a video model → type a prompt → generate.

That's the whole flow: clone, install, browser. [WanGP](https://github.com/deepbeepmeep/WanGP) (13.7k ⭐) explicitly supports **GTX 10XX, RTX 20XX and newer** NVIDIA cards, runs select models with as little as **4 GB VRAM / 8 GB RAM**, and states it is **free to use locally** (its license file has custom terms — check it).

## Realistic expectations for an old Titan X

Be honest with yourself before you click Generate:

| Factor | Reality on a Titan X (Pascal, 12 GB) |
|---|---|
| What works | Wan 2.1 **1.3B** at 480p, quantized (GGUF/INT8/FP8) checkpoints, Extreme Chunker mode |
| What will crawl or not fit | 14B models at 720p+, most 1080p presets |
| Speed | Minutes per clip of ~5 s — an old card is slow, period |
| The trap | **Titan X Maxwell** (2015, 900-series) is *below* the official GTX 10XX support line and lacks modern instructions — Pascal Titan X (2016) is the one that works |

Tips: close everything else, keep the first generations at 480p / ~81 frames, and let WanGP's "Memory Profile" pick quantized models for you — that's its whole specialty.

## Route A — WanGP (recommended)

**Best for: anyone who wants a full app, not a node graph.** Video (Wan 2.1/2.2, LTX, HunyuanVideo, Minimax H3), plus images, music, speech and 3D. Built-in prompt enhancer, generation queue, upscaling, and a **phone-accessible web UI**. One repo, one install script, browser only.

```bash
git clone https://github.com/deepbeepmeep/WanGP.git
cd WanGP
bash scripts/install.sh    # Windows: scripts\install.bat
bash scripts/run.sh        # Windows: scripts\run.bat  → browser UI opens
```

This repo also provides a thin launcher: [`setup.sh`](setup.sh) clones and updates WanGP in one command.

## Route B — ComfyUI (advanced)

**Best for: tinkerers.** [ComfyUI](https://github.com/Comfy-Org/ComfyUI) (153k ⭐) is the most powerful local diffusion UI — node-graph interface in the browser. For low VRAM use the **Wan 2.1 1.3B** text-to-video workflow (fits ~8 GB) or quantized GGUF models.

```bash
git clone https://github.com/Comfy-Org/ComfyUI.git
cd ComfyUI && pip install -r requirements.txt
python main.py              # → http://127.0.0.1:8188
```

## Route C — No GPU at all

Open [Hugging Face Spaces](https://huggingface.co/spaces) in any browser and find video-generation demos (Wan/LTX/Hunyuan) — **ZeroGPU gives ~2 min/day of shared GPU unauthenticated**, more with a free account. Slower and limited, but zero install.

## Which one?

| | WanGP | ComfyUI | HF Spaces (cloud) |
|---|---|---|---|
| Install | 1 script | Manual | None |
| UI | Full web app | Node graph | Web page |
| Min VRAM | ~4–8 GB | ~8 GB | None |
| Old-GPU friendliness | ⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐ |
| Control/flexibility | ⭐⭐ | ⭐⭐⭐ | ⭐ |

## ⚠️ Fine print

- Model files are large (2–30 GB downloads); disk and RAM matter as much as VRAM.
- WanGP is free for local use but ships a **custom license** — read it before commercial use.
- Generation speed depends on your card; nobody's old Titan X will match an RTX 5090.
- This guide was written from the projects' official documentation (Dec 2026); verify current steps before installing.

## ☕ Support

Find this useful? You can support continued work via PayPal: **[Donate via PayPal](https://www.paypal.com/cgi-bin/webscr?cmd=_donations&business=suhaimibakri%40rocketmail.com&currency_code=USD)**.

## License

[MIT](LICENSE).