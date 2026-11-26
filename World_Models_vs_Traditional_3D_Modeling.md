**Language:** **English** | [中文](World_Models_vs_Traditional_3D_Modeling.zh.md)

# 3 World Models vs. Traditional 3D Modeling: Gothic Spire Bedchamber

> **Date:** 2026-11-26  
> **Scene:** Circular Gothic tower bedchamber (identical initial reference image + identical English prompt)  
> **Subjects:** Three World Models (World Labs Atlas Chisel · Tencent Hunyuan 3D World 2.1 · Google Project Genie / Genie 4) + One AI-Assisted Traditional 3D Modeling Pipeline (`ai-modeling` Tripo Studio + Opus 5.5 part generation & Blender assembly)  
> **Deliverables Compared:** 3 locally playable first-person interactive HTML scenes + 1 recorded 80.7s Genie 4 playthrough video (with live web share link)

---

## Table of Contents

1. [Benchmark Baseline: Shared Reference Image & Prompt](#1-benchmark-baseline-shared-reference-image--prompt)
2. [Summary Comparison Matrix](#2-summary-comparison-matrix)
3. [Creation Process, Platform Experience & Hands-On Breakdown](#3-creation-process-platform-experience--hands-on-breakdown)
   - [3.1 World Labs Atlas Chisel](#31-world-labs-atlas-chisel)
   - [3.2 Traditional 3D Modeling: `ai-modeling` (Tripo Studio) + Opus 5.5](#32-traditional-3d-modeling-ai-modeling-tripo-studio--opus-55)
   - [3.3 Tencent Hunyuan 3D World Model (World 2.1)](#33-tencent-hunyuan-3d-world-model-world-21)
   - [3.4 Google Project Genie (Genie 4)](#34-google-project-genie-genie-4)
4. [Side-by-Side Visual Comparison](#4-side-by-side-visual-comparison)
5. [Key Conclusions & Practical Selection Guide](#5-key-conclusions--practical-selection-guide)
6. [Directory Asset Index & Local Play Instructions](#6-directory-asset-index--local-play-instructions)

---

## 1. Benchmark Baseline: Shared Reference Image & Prompt

All four approaches started from the exact same 16:9 interior reference image and the same English scene description, designed to stress-test complex interior geometry and lighting: circular cut-stone walls, pointed ribbed vaulted ceiling, carved Gothic bed, deep-red Persian rug, triple-lancet stained-glass window with a distant stormy spire, warm candlelight vs. cool dusk contrast, and **360° turnaround spatial consistency during free exploration**.

### Initial Reference Image

File: [`reference/reference_image.jpg`](reference/reference_image.jpg)

![Initial Reference Image: Gothic Spire Bedchamber](reference/reference_image.jpg)

### Initial Prompt

File: [`reference/prompt.txt`](reference/prompt.txt)

```text
A circular Gothic bedchamber at the top of a dark charcoal-stone tower, seen at standing eye height. Stone ribbed vaulted ceiling with tall pointed arches; curved walls of dark grey-brown cut stone hung with gilt-framed oil paintings and a crimson tapestry; iron wall sconces with three lit candles and a black iron ring chandelier of candles. Dark polished flagstone floor with a large deep-red Persian rug. A huge near-black carved wooden bed with a tall Gothic spired headboard, amber-gold brocade coverlet, crimson and gold pillows and a brown fur throw, a carved wooden chest at its foot, a bedside table with a crystal goblet and a silver lidded jar, a small writing desk and chair. Behind the bed a giant triple-lancet stained-glass window in deep reds, blues and golds, stormy blue dusk and a distant spire outside, a stone balustrade under the window. Warm amber candlelight against cool blue-teal window light, light haze. The room is empty of people. Photoreal.
```

---

## 2. Summary Comparison Matrix

| Dimension | World Labs Atlas Chisel | `ai-modeling` (Tripo) + Opus 5.5 (Traditional 3D) | Tencent Hunyuan 3D World (World 2.1) | Google Project Genie (Genie 4) |
| --- | --- | --- | --- | --- |
| **Underlying Paradigm** | Blockout layout (Chisel) + multi-view guided synthesis + Refined 3D Gaussian Splatting (3DGS) | AI part isolation (GPT Image 2.5) + Tripo 3D meshes + procedural Blender assembly | Panorama-driven world generation + 3D Gaussian Splatting (3DGS) | End-to-end real-time interactive video world model (no persistent 3D geometry) |
| **Comparison Format** | Local playable HTML (Spark 3DGS, [`2_Atlas_Chisel/web/index.html`](2_Atlas_Chisel/web/index.html)) | Local playable HTML (Three.js PBR, [`1_Tripo/web/index.html`](1_Tripo/web/index.html)) | Local playable HTML (Spark 3DGS, [`3_Hunyuan/web/index.html`](3_Hunyuan/web/index.html)) | 80.7s recorded playthrough ([`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4)) + [Online Play Link](https://labs.google/fx/projectgenie/tools/projectgenie/e?experienceId=ebc70cf0-90a5-469b-aeb3-e82664f282af) |
| **Workflow & Reliability** | Built directly in web Chisel; built-in Agent requires 2 manual confirmations to generate textures & lighting; supports multi-mood re-renders | Automated agent workflow: 12 isolated furniture refs + 5 tile textures → Tripo modeling → Blender script (~1 hour total) | **Most fragile pipeline:** UI estimated **600 min** generation; first 2 runs timed out at `Step2/2`; 3rd run succeeded only by feeding the timed-out run's 360° panorama into Panorama-to-World | Instant web generation and play; supports real-time **World Steering** atmospheric prompts |
| **Observed Cost / Credits** | Started at **10,000** Studio credits → ended at **443** remaining (~**9,557** credits spent across Chisel & render iterations; extra video render costs 1,568 credits) | **1,496 Tripo Studio credits** total (17 images/textures + 12 3D models) + LLM orchestration cost | Platform task quota / queue (main friction was 600 min wait estimate & Step 2/2 timeouts) | Requires Google Labs **Ultra** access (web session-based) |
| **Export & Editability** | `.chisel` archive (66.3 MB zip containing 221 blockout nodes, 16 view renders, and 31.5 MB refined SPZ) | **Full production 3D pipeline:** 12 separate `.glb` parts + 17 source images/textures + `room.blend` + 62 MB assembled `room.glb` | **Richest official export formats:** `Splats (.spz)`, `Splats (.ply)`, `Collider mesh`, `360° panorama` (14 MB `.spz`, ~850k splats used here) | **No 3D/splat/offline HTML export** — online share link and screen recording only |
| **First-Impression Visual Fidelity** | ★★★★★ Photoreal stone masonry, carvings, textiles, and warm candlelight | ★★★★☆ Faithful layout & composition; looks like a crisp real-time 3D game engine | ★★★☆☆ Acceptable composition from the exact origin view / web preview | ★★★★★ Nearly 1:1 reproduction of the reference image at `00:01`, with live rain & ambient cello audio |
| **Close-Up Detail Quality** | ★★★★★ Crisp carvings, brocade, stonework, and desk details even up close; minimal splat artifacts | ★★★★☆ Clean rigid geometry with zero splat smearing; columns/wall shaders look slightly simpler | ★★☆☆☆ **Noticeably rough up close:** ~850k splats smear/melt on bed, paintings, and tapestries; double-ring chandelier distortion | ★★★★★ Stained-glass lattice, falling rain streaks, and distant spires remain very sharp up close |
| **360° Turnaround Consistency** | ★★★★★ **Fully closed & consistent:** turning 180° reveals solid double Gothic doors, curved stone wall, and tapestries | ★★★★★ **100% rigid-body consistency:** closed circular tower, pointed archway door, zero drift from any angle | ★★★☆☆ Topology stays fixed (no forgetting), but obvious vertical stretched floating artifacts near the doorway; corridor blurs rapidly | ★☆☆☆☆ **Critical weakness:** after turning right past half a circle, the model forgets the bed, rug, and window, falling into an infinite loop of stone wall + portrait + low cabinet |
| **Navigation & Interaction** | WASD + Mouse + Shift sprint + Space high jump (onto bed & chest); blockout wall & furniture collision | WASD + Mouse + Shift sprint + Space high jump (onto bed & chest); live flickering candlelights, shadows, and raycast surface collision | WASD + Mouse + Shift sprint + Space high jump (onto bed); auto-computed ~**35.5 m²** walkable floor + climbable bed grid from splats | WASD + Arrow keys + real-time World Steering events (thunder, candles, raven) + native audio |
| **Web Runtime Footprint** | `web/` 69 MB (`bedroom_refined.spz` 31.5 MB) | `web/` 85 MB (`room.glb` 62 MB) | `web/` 53 MB (`hunyuan.spz` 14 MB) | Cloud-streamed only (local MP4 recording 11 MB) |

---

## 3. Creation Process, Platform Experience & Hands-On Breakdown

### 3.1 World Labs Atlas Chisel

- **Platform:** <https://atlas.worldlabs.ai/>
- **Local Playable HTML:** [`2_Atlas_Chisel/web/index.html`](2_Atlas_Chisel/web/index.html)
- **Original Exported Model:** [`2_Atlas_Chisel/model/`](2_Atlas_Chisel/model/) (`.chisel` archive, ~66.3 MB)

#### Hands-On Creation Workflow

1. Constructed directly inside Atlas Studio's **Chisel** tool. The built-in Agent guided the layout and required **two manual confirmations** before generating the final textures and lighting.
2. **Multi-Mood Re-Rendering:** A standout capability of Atlas Chisel is that its Agent automatically proposed additional lighting/atmosphere prompts on top of the same spatial layout (visible in the right-hand Outputs panel as `3 Cold misty pre-dawn`, `2 Midnight thunderstorm`, and `1 Stormy blue-teal dusk`):

<details>
<summary>Expand the two additional lighting/atmosphere prompts auto-generated by the Atlas Agent</summary>

**Extra Render Prompt A (Midnight Thunderstorm):**
```text
Midnight thunderstorm with silver-blue lightning outside: a photoreal circular Gothic bedchamber of dark charcoal-brown cut stone with a ribbed vaulted ceiling and tall pointed arches. A giant triple-lancet stained-glass window in deep reds, blues and golds frames a distant Gothic spire against storm clouds, over a stone balustrade. A huge near-black carved wooden Gothic bed with a tall spired headboard holds an amber-gold brocade coverlet, crimson and gold pillows, and a brown fur throw, with a carved chest at its foot on a deep-red Persian rug over dark flagstones. Gilt-framed oil paintings, crimson tapestries, three-candle iron sconces, a black iron ring chandelier, bedside silver jar and crystal goblet, and a writing desk and chair glow in warm amber candlelight.
```

**Extra Render Prompt B (Stormy Blue-Teal Dusk):**
```text
Stormy blue-teal dusk outside: a photoreal circular Gothic bedchamber of dark charcoal-brown cut stone with a ribbed vaulted ceiling and tall pointed arches. A giant triple-lancet stained-glass window in deep reds, blues and golds frames a distant Gothic spire in stormy dusk clouds, over a stone balustrade. A huge near-black carved wooden Gothic bed with a tall spired headboard holds an amber-gold brocade coverlet, crimson and gold pillows, and a brown fur throw, with a carved chest at its foot on a deep-red Persian rug over dark flagstones. Gilt-framed oil paintings, crimson tapestries, three-candle iron sconces, a black iron ring chandelier, bedside silver jar and crystal goblet, and a writing desk and chair glow in warm amber candlelight.
```

</details>

3. **Credit Consumption:** The account started with **10,000 Studio credits** and ended with **443 Studio credits** remaining after completing the Chisel scene and iterative exploration (~**9,557 credits** consumed; triggering an additional flythrough video render is listed at 1,568 credits / ~2 min).
4. **Export Format:** Exports as a `.chisel` archive (~66.3 MB) with checkboxes for rendered images, flythrough videos, and iteration selection (1/2/3). Inside the zip are 221 blockout nodes (`scene.json`), 16 view renders, and refined/depth SPZ point clouds (the HTML uses the 31.5 MB `bedroom_refined.spz`).

| Atlas Chisel Web UI & 3 Iterations (443 credits at bottom-left) | Atlas `.chisel` Export Dialog (~66.3 MB) |
| :---: | :---: |
| ![Atlas Chisel Web UI](assets/platform/atlas_chisel_web.png) | ![Atlas Export Dialog](assets/platform/atlas_export_dialog.png) |

#### Local HTML Walkthrough Inspection

Captured via headless Chromium at 1280×720 across four viewpoints (0 console errors):

| Room Overview (Bed, Tapestry, Window & Desk) | Close-Up of Carved Headboard, Brocade & Stonework |
| :---: | :---: |
| ![Atlas Overview](assets/captures/atlas_01b_bed_window.jpg) | ![Atlas Bed Close-up](assets/captures/atlas_02_bed_closeup.jpg) |
| **Window Tracery, Side Chair & Writing Desk** | **180° Turnaround: Closed Double Gothic Doors & Curved Wall** |
| ![Atlas Window & Desk](assets/captures/atlas_03_window_desk.jpg) | ![Atlas Turnaround](assets/captures/atlas_04_turnaround.jpg) |

- **Strengths:** Clearly the highest photorealism among the three freely navigable HTML scenes. Cut-stone mortar relief, intricate dark wood carvings, silk/fur bedding, and rug patterns hold up remarkably well even at close range. Anchored by 221 blockout nodes, turning 180° reveals a completely coherent curved stone wall and double pointed-arch wooden doors.
- **Limitations:** The stained-glass window was creatively re-interpreted into cool-blue leaded diamond glass with stone tracery rather than faithfully preserving the red-blue-gold stained glass and distant Gothic spire of the original reference. Credit burn rate is also the highest of the four.

---

### 3.2 Traditional 3D Modeling: `ai-modeling` (Tripo Studio) + Opus 5.5

- **Repository:** <https://github.com/seekskyworld/ai-modeling>
- **Local Playable HTML:** [`1_Tripo/web/index.html`](1_Tripo/web/index.html)
- **Original Production Models:** [`1_Tripo/model/`](1_Tripo/model/) (12 Tripo `.glb` parts, 17 source images/textures, compressed `room.blend`; assembled 62 MB `room.glb` is served directly in [`1_Tripo/web/`](1_Tripo/web/))

#### Creation Pipeline

1. **Opus 5.5** orchestrated `ai-modeling` with Tripo Studio: first isolating **12 individual furniture/prop reference renders + 5 architectural textures** (stone wall, flagstone floor, rug, tapestry, stained glass) via GPT Image 2.5.
2. Each isolated prop was converted to a 3D mesh via Tripo `Nexus-v2.0` (10k–40k face limit, detailed PBR textures), spending **1,496 Tripo Studio credits** in total.
3. A Blender 4.5 Python script built the circular tower wall, pointed ribbed vaults, pilasters, stained-glass window, floor, and rug, then positioned all 12 Tripo meshes to match the reference composition—exporting both an editable `room.blend` and a 62 MB `room.glb`.
4. The Three.js runtime adds animated flickering candlelights, shadow-casting chandelier lighting, a `RectAreaLight` window fill, subtle atmospheric fog, bloom, and mesh-raycast collision (including jumping onto the bed and chest).

![12 Isolated Gothic Furniture Props Generated via ai-modeling](assets/platform/tripo_parts_sheet.jpg)

#### Local HTML Walkthrough Inspection

| Reference-Matched Overview (Accurate Layout & Spire View) | Close-Up of Foot Chest, Carved Bed & Dragon Tapestry |
| :---: | :---: |
| ![Tripo Overview](assets/captures/tripo_01_overview.jpg) | ![Tripo Bed Close-up](assets/captures/tripo_02_bed_closeup.jpg) |
| **Triple-Lancet Stained Glass, Balustrade & Writing Desk** | **180° Turnaround: Pointed Wooden Door & Circular Stone Wall** |
| ![Tripo Window & Desk](assets/captures/tripo_03_window_desk.jpg) | ![Tripo Turnaround](assets/captures/tripo_04_turnaround.jpg) |

- **Strengths:** The **only true polygonal mesh pipeline** in this test. Every piece of furniture is an independent, reusable, editable 3D asset ready for Unity, Unreal Engine, Blender animation, or interactive gameplay logic. Composition fidelity to the reference image (bed, chest, rug, red-blue-gold stained glass, distant spire) is very high, geometry edges stay razor-sharp up close with zero splat floating artifacts, and 360° spatial consistency is 100% physically guaranteed.
- **Limitations:** Real-time WebGL shading looks more like a solid 3D game level than a baked photoreal render (pilasters and oil painting interiors look somewhat flat compared to Atlas Chisel), and setup requires agent + Blender scripting rather than a single web click.

---

### 3.3 Tencent Hunyuan 3D World Model (World 2.1)

- **Local Playable HTML:** [`3_Hunyuan/web/index.html`](3_Hunyuan/web/index.html)
- **Original Exported Model:** [`3_Hunyuan/model/`](3_Hunyuan/model/) (`hunyuan_original.spz`, 14 MB)

#### Hands-On Creation Workflow & Friction

1. **Long Wait Estimate & Timeouts:** The platform estimated **600 minutes** for generation. The first two end-to-end tasks timed out at **`Step2/2`** ("任务处理超时，请重试" visible in the right-hand asset panel below), likely due to a long multi-stage pipeline.
2. **Workaround to Succeed:** The third attempt succeeded by taking the **360° panorama** produced during the earlier timed-out workflow and switching to **Panorama-to-World (`全景图生` + `World2.1模型`)**.
3. **Export Convenience:** Officially offers 4 clean download formats—`Splats (.spz)`, `Splats (.ply)`, `Collider mesh`, and `360° panorama`. We selected `.spz` (14 MB, ~850k Gaussians), converted Z-up to Y-up, and wrapped it in Spark with automatic splat-derived walkability (~35.5 m² including an auto-extended doorway corridor).

![Tencent Hunyuan 3D World Web UI (Panorama-to-World 2.1 + two Step2/2 timeouts on the right)](assets/platform/hunyuan_platform.png)

#### Local HTML Walkthrough Inspection

| Origin View (Composition Looks Decent from Spawn Point) | Close-Up of Bed, Painting & Tapestry (Heavy Smearing) |
| :---: | :---: |
| ![Hunyuan Overview](assets/captures/hunyuan_01_overview.jpg) | ![Hunyuan Bed Close-up](assets/captures/hunyuan_02_bed_closeup.jpg) |
| **Window & Desk View (Distorted Chandelier & Blurred Tapestries)** | **180° Turnaround: Doorway Corridor with Stretched Forefront Artifact** |
| ![Hunyuan Window & Desk](assets/captures/hunyuan_03_window_desk.jpg) | ![Hunyuan Turnaround](assets/captures/hunyuan_04_turnaround.jpg) |

- **Directly Confirms First-Hand Experience ("Looks okay in web preview, rough when actually walking inside"):**
  - At the spawn origin (top-left), layout and stained-glass framing match the reference fairly well because the camera sits right at the panorama center.
  - Once walking closer (top-right, bottom-left), the low splat budget (~850k) and single-panorama extrapolation break down: pillows, carvings, paintings, and tapestries melt into blurry painterly blobs, and the chandelier splits into distorted double rings.
  - Turning around toward the door (bottom-right) shows a noticeable vertical stretched floating artifact in the foreground, and walking further into the generated exterior corridor degrades rapidly.

---

### 3.4 Google Project Genie (Genie 4)

- **Platform:** <https://labs.google/fx/projectgenie>
- **Live Online Play Link:** <https://labs.google/fx/projectgenie/tools/projectgenie/e?experienceId=ebc70cf0-90a5-469b-aeb3-e82664f282af>
- **Local Playthrough Video:** [`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4) (1280×720, 24 fps, 80.7s, with 208 kbps AAC ambient cello & rain audio)

#### Platform Experience

1. Built via Google Project Genie (Experiment / Ultra) as `GOTHIC SPIRE CHAMBER`, featuring:
   - **Controls:** `WASD` movement + `Arrow keys` look;
   - **World Steering:** Top-right prompt dropdown to inject live atmospheric events (*Thunder rumbles outside*, *Candles flicker gently*, *Raven at window*, or custom text);
   - **Native Soundscape:** Built-in dark ambient cello and rain soundtrack.
2. Pure cloud real-time video stream — **no 3D mesh, splat, or offline HTML export** is available.

![Google Project Genie Web Interface (Gothic Spire Chamber with World Steering & Audio)](assets/platform/genie4_web_ui.jpg)

#### Frame-by-Frame Analysis of the 80.7s Playthrough Recording

Key frames extracted at native 1280×720 from [`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4) document the exact transition from stunning fidelity to complete spatial forgetting:

| `00:01` Spawn View: Near 1:1 Fidelity to Reference Image | `00:22` Walking to Window: Sharp Glass, Rain Streaks & Spire |
| :---: | :---: |
| ![Genie4 00:01 Overview](assets/captures/genie4_01_overview.jpg) | ![Genie4 00:22 Window Close-up](assets/captures/genie4_02_window_closeup.jpg) |
| **`00:46` Turning Right Toward Back Wall: Original Door & Desk Replaced** | **`01:12` Completing Turnaround: Bed & Window Gone, Infinite Gallery Loop** |
| ![Genie4 00:46 Turn Drift](assets/captures/genie4_03_turn_drift.jpg) | ![Genie4 01:12 Consistency Lost](assets/captures/genie4_04_consistency_lost.jpg) |

- **Visual Quality & Immersion (Outstanding Forward View):** For the first 26 seconds walking toward the stained-glass window, visual fidelity, rain streaks, stormy clouds, and live audio feel remarkably cinematic and alive.
- **Turnaround Spatial Consistency (Fatal Flaw):**
  - Between `00:28` and `00:46`, panning continuously right replaces the original desk and doorway with an unfamiliar wooden box and corner wall;
  - From `00:48` to `01:20`, after turning far enough to look back across the room, **the Gothic bed, foot chest, deep-red Persian rug, triple-lancet window, and iron chandelier have completely vanished**. Exceeding its temporal context window, the video model hallucinates an endless repeating loop of bright stone walls + framed portraits + sconces + brown cabinets, with noticeable brightness and color-temperature drift.

---

## 4. Side-by-Side Visual Comparison

### 4.1 Initial Overview & Reference Faithfulness

| World Labs Atlas Chisel | `ai-modeling` (Tripo) + Opus 5.5 | Tencent Hunyuan World 2.1 | Google Genie 4 (`00:01`) |
| :---: | :---: | :---: | :---: |
| ![Atlas Overview](assets/captures/atlas_01b_bed_window.jpg) | ![Tripo Overview](assets/captures/tripo_01_overview.jpg) | ![Hunyuan Overview](assets/captures/hunyuan_01_overview.jpg) | ![Genie4 Overview](assets/captures/genie4_01_overview.jpg) |
| Best photoreal textures & lighting; window creatively re-interpreted | Most accurate 3D layout & spire framing; game-engine shading | Good origin framing; chandelier already shows double-ring artifact | Near 1:1 living recreation of the original reference image |

### 4.2 Close-Up Detail Inspection

| World Labs Atlas Chisel | `ai-modeling` (Tripo) + Opus 5.5 | Tencent Hunyuan World 2.1 | Google Genie 4 (`00:22`) |
| :---: | :---: | :---: | :---: |
| ![Atlas Close-up](assets/captures/atlas_02_bed_closeup.jpg) | ![Tripo Close-up](assets/captures/tripo_02_bed_closeup.jpg) | ![Hunyuan Close-up](assets/captures/hunyuan_02_bed_closeup.jpg) | ![Genie4 Close-up](assets/captures/genie4_02_window_closeup.jpg) |
| Crisp wood carvings, textiles, and stone relief | Clean rigid mesh edges, zero splat artifacts, simpler wall shaders | Heavy smearing and melting artifacts across furniture & art | Razor-sharp stained glass, live rain streaks, and rich atmosphere |

### 4.3 180° / 360° Turnaround Consistency (The Decisive Test)

| World Labs Atlas Chisel | `ai-modeling` (Tripo) + Opus 5.5 | Tencent Hunyuan World 2.1 | Google Genie 4 (`01:12`) |
| :---: | :---: | :---: | :---: |
| ![Atlas Turnaround](assets/captures/atlas_04_turnaround.jpg) | ![Tripo Turnaround](assets/captures/tripo_04_turnaround.jpg) | ![Hunyuan Turnaround](assets/captures/hunyuan_04_turnaround.jpg) | ![Genie4 Turnaround](assets/captures/genie4_04_consistency_lost.jpg) |
| **Excellent:** Closed circular wall & double Gothic doors | **Excellent:** 100% closed rigid 3D tower & doorway | **Fair:** Fixed room + corridor, but foreground stretching artifact | **Failed:** Original bed & window forgotten; stuck in repeating corridor loop |

---

## 5. Key Conclusions & Practical Selection Guide

These four tests represent **three fundamentally different technical paradigms**:

1. **Best Photoreal Navigable Showcase — World Labs Atlas Chisel**
   - *Best for:* Photoreal architectural/film set previews, virtual location scouting, and rapid multi-lighting look-dev on a locked spatial layout.
   - *Trade-off:* Steep credit cost (10,000 → 443 credits here) and point-cloud output that cannot be rigged or edited like standard meshes.
2. **Best Production-Ready & Editable 3D Pipeline — `ai-modeling` (Tripo) + Opus 5.5**
   - *Best for:* Games, interactive dramas, character animation integration, and any project needing movable props, physics, dynamic lighting, and standard engine workflows.
   - *Trade-off:* Shading sits at solid real-time 3D game quality rather than baked photorealism, and requires agent + Blender pipeline orchestration (at much lower credit cost: 1,496 Tripo credits).
3. **Best Instant Dynamic Mood & Concept Exploration — Google Genie 4**
   - *Best for:* Early creative ideation and short forward-looking interactive mood demos with dynamic weather and native audio.
   - *Trade-off:* **Lacks persistent 360° turnaround spatial consistency** and offers **no 3D/offline export**, preventing direct production asset integration today.
4. **Richest Official Exports, Needs Quality & Stability Improvements — Tencent Hunyuan World 2.1**
   - *Best for:* Quick experiments when standard `.spz`/`.ply`/`Collider mesh` exports are needed directly from a single panorama.
   - *Trade-off:* 600 min estimated generation time, Step 2/2 timeout instability, and noticeably smeared close-up / stretched turnaround visuals in actual walkthroughs.

---

## 6. Directory Asset Index & Local Play Instructions

All links in this package use **relative paths** and include playable HTML builds, screenshots, video, and original models for self-contained zip sharing.

### How to Open the Playable 3D HTML Scenes

> Browsers block ES Modules and `.glb`/`.spz` loading when opening HTML directly via `file://`. Please start a local HTTP server:

- **macOS:** Double-click [`start.command`](start.command) (starts port `8796` and opens `http://127.0.0.1:8796/index.html`).
- **Windows:** Double-click [`start_windows.bat`](start_windows.bat).
- **CLI (Any OS):** Run `python3 -m http.server 8796 --bind 127.0.0.1` in this folder and visit `http://127.0.0.1:8796/index.html`.
- **Controls:** `WASD` Move · `Mouse` Look · `Shift` Sprint · `Space` High Jump (can jump onto the foot chest and bed) · `Esc` Exit pointer lock. Top-right button toggles **EN / 中文** on every HTML page.

### Asset & Relative Link Index

| Path | Description |
| --- | --- |
| [`World_Models_vs_Traditional_3D_Modeling.md`](World_Models_vs_Traditional_3D_Modeling.md) / [`World_Models_vs_Traditional_3D_Modeling.zh.md`](World_Models_vs_Traditional_3D_Modeling.zh.md) | Full Comparison Report (English / Chinese) |
| [`README.md`](README.md) / [`README.zh.md`](README.zh.md) | Package Overview (English / Chinese) |
| [`index.html`](index.html) / [`start.command`](start.command) / [`start_windows.bat`](start_windows.bat) | Bilingual Local Hub Page (EN default + EN/中文 toggle) & Launchers (port 8796) |
| [`reference/reference_image.jpg`](reference/reference_image.jpg) · [`reference/prompt.txt`](reference/prompt.txt) | Shared Initial Reference Image & Prompt |
| [`assets/platform/`](assets/platform/) | 5 Platform UI, Process & Export Screenshots |
| [`assets/captures/`](assets/captures/) | 17 Native 1280×720 Walkthrough Captures & Genie 4 Key Frames |
| [`1_Tripo/web/index.html`](1_Tripo/web/index.html) · [`1_Tripo/model/`](1_Tripo/model/) | Tripo + Opus 5.5 Playable HTML & Production Models (12 `.glb`, textures, `room.blend`) |
| [`2_Atlas_Chisel/web/index.html`](2_Atlas_Chisel/web/index.html) · [`2_Atlas_Chisel/model/`](2_Atlas_Chisel/model/) | Atlas Chisel Playable HTML & Original `.chisel` Archive |
| [`3_Hunyuan/web/index.html`](3_Hunyuan/web/index.html) · [`3_Hunyuan/model/`](3_Hunyuan/model/) | Tencent Hunyuan World 2.1 Playable HTML & Original `hunyuan_original.spz` |
| [`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4) · [`4_Google_Genie4/README.md`](4_Google_Genie4/README.md) / [`README.zh.md`](4_Google_Genie4/README.zh.md) | Google Genie 4 80.7s Playthrough Video & Bilingual Notes |
