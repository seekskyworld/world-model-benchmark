**语言 / Language：** [English](README.md) | **中文**

# 世界模型三方实测和传统建模对比 · 哥特塔顶卧室

- **在线试玩网页（GitHub Pages）**：<https://seekskyworld.github.io/world-model-benchmark/>（默认英文，右上角支持一键切换 **EN / 中文**）
- **核心报告**：[`World_Models_vs_Traditional_3D_Modeling.zh.md`](World_Models_vs_Traditional_3D_Modeling.zh.md)（[English](World_Models_vs_Traditional_3D_Modeling.md)）——所有图片、视频、HTML 网页、模型目录均使用相对链接，可直接整体打包成压缩包分享。
- **本地游玩入口**：双击 [`start.command`](start.command)（macOS）或 [`start_windows.bat`](start_windows.bat)（Windows），或运行 `python3 -m http.server 8796 --bind 127.0.0.1` 后访问 `http://127.0.0.1:8796/index.html`。所有 HTML 页面默认英文，右上角提供 **EN / 中文** 一键切换。

## 目录结构

- `World_Models_vs_Traditional_3D_Modeling.md` / `.zh.md`：世界模型三方实测和传统建模对比报告（英文默认 / 中文版）
- `README.md` / `README.zh.md`：目录说明（英文 / 中文）
- `index.html` / `start.command` / `start_windows.bat`：本地双语对比网页总入口与一键启动脚本
- `reference/`：统一初始参考图（`reference_image.jpg`）与提示词（`prompt.txt`）
- `assets/platform/`：各平台界面、过程与导出截图（5 张）
- `assets/captures/`：四方同角度实机浏览截图与 Genie 4 视频关键帧（17 张）
- `1_Tripo/`：`ai-modeling`（Tripo Studio）+ Opus 5.5 网页（含整屋 `web/room.glb`）与原始模型（12 件 `.glb`、单品图、贴图、压缩版 `room.blend`）
- `2_Atlas_Chisel/`：World Labs Atlas Chisel 网页与 `.chisel` 导出原件
- `3_Hunyuan/`：腾讯混元 World 2.1 网页与 `hunyuan_original.spz` 原件
- `4_Google_Genie4/`：Google Genie 4 本地录屏（`Genie4_vido.mp4`）与中英文游玩说明（`README.md` / `README.zh.md`）
