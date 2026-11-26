**Language:** **English** | [中文](README.zh.md)

# 3 World Models vs. Traditional 3D Modeling · Gothic Spire Bedchamber

- **Live Playable 3D Demos (GitHub Pages):** <https://seekskyworld.github.io/world-model-benchmark/> (English default with top-right **EN / 中文** switch)
- **Full Comparison Report:** [`World_Models_vs_Traditional_3D_Modeling.md`](World_Models_vs_Traditional_3D_Modeling.md) ([中文版](World_Models_vs_Traditional_3D_Modeling.zh.md)) — all images, video, HTML pages, and model folders use relative links for easy zip packaging.
- **Local Interactive Hub:** Double-click [`start.command`](start.command) (macOS) or [`start_windows.bat`](start_windows.bat) (Windows), or run `python3 -m http.server 8796 --bind 127.0.0.1` and open `http://127.0.0.1:8796/index.html`. All HTML pages default to English with an **EN / 中文** switch in the top-right corner.

## Directory Structure

- `World_Models_vs_Traditional_3D_Modeling.md` / `.zh.md`: Detailed bilingual comparison report
- `README.md` / `README.zh.md`: Bilingual overview
- `index.html` / `start.command` / `start_windows.bat`: Bilingual hub page and one-click local servers
- `reference/`: Shared initial reference image (`reference_image.jpg`) and prompt (`prompt.txt`)
- `assets/platform/`: Platform creation, UI, and export screenshots (5 images)
- `assets/captures/`: 1280×720 walkthrough screenshots & Genie 4 video key frames (17 images)
- `1_Tripo/`: `ai-modeling` (Tripo Studio) + Opus 5.5 playable HTML (`web/room.glb`) & production models (12 `.glb` parts, textures, compressed `room.blend`)
- `2_Atlas_Chisel/`: World Labs Atlas Chisel playable HTML & original `.chisel` archive
- `3_Hunyuan/`: Tencent Hunyuan World 2.1 playable HTML & original `hunyuan_original.spz`
- `4_Google_Genie4/`: Google Genie 4 playthrough video (`Genie4_vido.mp4`) & bilingual notes (`README.md` / `README.zh.md`)
