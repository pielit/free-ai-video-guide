# 🎬 Video AI Percuma — Dalam Pelayar Anda, Tanpa API Key

Jana video AI **secara percuma, di komputer sendiri, melalui UI pelayar sahaja** — tiada API key, tiada langganan. Dibina untuk mesin "GPU miskin": berfungsi pada **GTX 10XX seperti Titan X (12GB)** malah lebih rendah.

> Semak terakhir: Disember 2026.

## TL;DR — Titan X (12GB) atau serupa

1. `git clone https://github.com/deepbeepmeep/WanGP.git`
2. Windows: jalankan `scripts\install.bat` → kemudian `scripts\run.bat`. Linux/macOS: `bash scripts/install.sh` → `bash scripts/run.sh`.
3. Pelayar anda terus membuka UI WanGP → pilih model video → taip prom → jana.

Itu sahaja alurnya: klon, pasang, pelayar. [WanGP](https://github.com/deepbeepmeep/WanGP) (13.7 ribu ⭐) menyokong rasmi **GTX 10XX, RTX 20XX dan lebih baharu**, boleh jalan dengan serendah **4GB VRAM / 8GB RAM**, dan dinyatakan **percuma untuk kegunaan tempatan** (lesennya ada terma tersuai — baca dulu).

## Realiti pada Titan X lama

| Faktor | Realiti |
|---|---|
| Apa yang berfungsi | Wan 2.1 **1.3B** pada 480p, checkpoint terkuantum (GGUF/INT8/FP8), mod Extreme Chunker |
| Apa yang lembik/tak muat | Model 14B pada 720p+, kebanyakan pratetap 1080p |
| Kelajuan | Berbilang minit bagi klip ~5 saat |
| Perangkap | **Titan X Maxwell** (2015, siri-900) di bawah had sokongan GTX 10XX — yang berfungsi ialah **Titan X Pascal** (2016) |

Tip: tutup semua aplikasi lain, kekal pada 480p / ~81 bingkai untuk mula, dan biar "Memory Profile" WanGP memilih model terkuantum — itu kepakarannya.

## Laluan B & C (ringkas)

- **ComfyUI** (mahir): klon [Comfy-Org/ComfyUI](https://github.com/Comfy-Org/ComfyUI), `pip install -r requirements.txt`, `python main.py` → UI nod di `127.0.0.1:8188`. Guna aliran kerja Wan 2.1 1.3B untuk VRAM rendah.
- **Tiada GPU?** Buka [Hugging Face Spaces](https://huggingface.co/spaces) dalam pelayar — demo penjanaan video (Wan/LTX/Hunyuan), ZeroGPU beri ~2 minit/hari GPU kongsi tanpa akaun.

Skrip pelancar: [`setup.sh`](setup.sh) mengklon dan mengemas kini WanGP dalam satu arahan.

## ☕ Sokongan

Berguna? Derma melalui PayPal: **[Donate via PayPal](https://www.paypal.com/cgi-bin/webscr?cmd=_donations&business=suhaimibakri%40rocketmail.com&currency_code=USD)**.

## Lesen

[MIT](LICENSE).