**语言 / Language：** [English](World_Models_vs_Traditional_3D_Modeling.md) | **中文**

# 世界模型三方实测和传统建模对比：哥特塔顶卧室

> **评测日期**：2026-11-26  
> **评测场景**：哥特塔顶圆形卧室（同一初始参考图 + 同一英文提示词）  
> **评测对象**：三家世界模型（World Labs Atlas Chisel · 腾讯混元 3D·世界模型 World 2.1 · Google Project Genie / Genie 4）+ 传统 3D 建模路线（`ai-modeling` Tripo Studio + Opus 5.5 拆件与 Blender 拼装）  
> **对比形式**：3 个本地可自由游走的第一人称 HTML 场景 + 1 段 80.7 秒 Genie 4 实时游玩录屏（附网页分享链接）

---

## 目录

1. [评测基准：统一参考图与提示词](#1-评测基准统一参考图与提示词)
2. [综合对比总表](#2-综合对比总表)
3. [各方案创建过程、平台体验与实机拆解](#3-各方案创建过程平台体验与实机拆解)
   - [3.1 World Labs Atlas Chisel](#31-world-labs-atlas-chisel)
   - [3.2 ai-modeling（Tripo Studio）+ Opus 5.5 自主建模](#32-ai-modelingtripo-studio-opus-55-自主建模)
   - [3.3 腾讯混元 3D·世界模型（World 2.1）](#33-腾讯混元-3d世界模型world-21)
   - [3.4 Google Project Genie（Genie 4）](#34-google-project-geniegenie-4)
4. [同维度横向视觉对比](#4-同维度横向视觉对比)
5. [核心结论与落地选型建议](#5-核心结论与落地选型建议)
6. [本目录资产索引与本地试玩方式](#6-本目录资产索引与本地试玩方式)

---

## 1. 评测基准：统一参考图与提示词

本次对比涵盖三款世界模型与一套 AI 辅助传统 3D 建模方案，均以同一张 16:9 室内参考图与同一段英文场景描述作为起点，力求在相同复杂度（圆形塔墙、尖拱肋拱穹顶、雕花哥特大床、深红波斯地毯、三联彩绘玻璃窗、窗外暴风雨尖塔、烛光暖调与窗外冷蓝光对比）下检验各路线的真实上限与短板。

### 初始参考图

文件位置：[`reference/reference_image.jpg`](reference/reference_image.jpg)

![初始统一参考图：哥特塔顶卧室](reference/reference_image.jpg)

### 初始提示词

文件位置：[`reference/prompt.txt`](reference/prompt.txt)

```text
A circular Gothic bedchamber at the top of a dark charcoal-stone tower, seen at standing eye height. Stone ribbed vaulted ceiling with tall pointed arches; curved walls of dark grey-brown cut stone hung with gilt-framed oil paintings and a crimson tapestry; iron wall sconces with three lit candles and a black iron ring chandelier of candles. Dark polished flagstone floor with a large deep-red Persian rug. A huge near-black carved wooden bed with a tall Gothic spired headboard, amber-gold brocade coverlet, crimson and gold pillows and a brown fur throw, a carved wooden chest at its foot, a bedside table with a crystal goblet and a silver lidded jar, a small writing desk and chair. Behind the bed a giant triple-lancet stained-glass window in deep reds, blues and golds, stormy blue dusk and a distant spire outside, a stone balustrade under the window. Warm amber candlelight against cool blue-teal window light, light haze. The room is empty of people. Photoreal.
```

> **核心验收要素**：圆形石墙结构、高耸尖拱肋拱顶、三联彩绘玻璃窗及窗外哥特尖塔、大型雕花哥特床与床尾箱、红底波斯地毯、金框油画与深红挂毯、铁环蜡烛吊灯与三头壁灯、冷暖双色光影，以及**自由走动与 360° 转身回头时的空间闭合一致性**。

---

## 2. 综合对比总表

| 对比维度 | World Labs Atlas Chisel | `ai-modeling`（Tripo）+ Opus 5.5 | 腾讯混元 3D·世界模型（World 2.1） | Google Project Genie（Genie 4） |
| --- | --- | --- | --- | --- |
| **技术路线** | 白模布局（Chisel）+ 多视角引导生成 + Refined 3D 高斯泼溅（3DGS） | AI 拆件单品图（GPT Image 2.5）+ Tripo 3D 网格 + Blender 程序化拼装 | 全景图驱动世界生成 + 3D 高斯泼溅（3DGS） | 端到端实时交互视频世界模型（无显式持久 3D 几何） |
| **本次对比载体** | 本地可交互 HTML（Spark 3DGS，[`2_Atlas_Chisel/web/index.html`](2_Atlas_Chisel/web/index.html)） | 本地可交互 HTML（Three.js PBR，[`1_Tripo/web/index.html`](1_Tripo/web/index.html)） | 本地可交互 HTML（Spark 3DGS，[`3_Hunyuan/web/index.html`](3_Hunyuan/web/index.html)） | 80.7s 本地游玩录屏（[`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4)）+ [在线游玩链接](https://labs.google/fx/projectgenie/tools/projectgenie/e?experienceId=ebc70cf0-90a5-469b-aeb3-e82664f282af) |
| **创建流程与耗时** | 网页 Chisel 建立，中间 Agent 需人工确认 2 次生成贴图和光影；支持自动生多套氛围渲染 | AI 代理自动抠出 12 件单品图 + 5 张贴图、调 Tripo 建模并脚本拼装，耗时约 1 小时左右 | **流程最波折**：界面提示耗时 **600 分钟**；前 2 次在 `Step2/2` 超时，第 3 次改拿超时产出的全景图走「全景图生」才成功 | 网页端直接生成并进入实时试玩，开箱即用，支持 World Steering 实时氛围词引导 |
| **实测成本 / 积分** | 初始 **10,000** Studio credits → 完成后剩余 **443**（累计消耗约 **9,557** 积分，含多轮迭代探索；界面单次生视频还需 1,568 积分） | Tripo Studio 账号合计消耗 **1,496 积分**（17 张单品/贴图 + 12 个模型）+ AI 编排调用费 | 平台按任务额度/耗时排队（界面右上角余额显示，主要痛点在于超时重试与 600 min 等待） | 需 Google Labs Ultra 权限（网页按体验次数/订阅使用） |
| **导出格式与资产能力** | 导出 `.chisel`（66.3 MB，zip 内含 221 白模节点、16 视角图、31.5 MB refined SPZ） | 完整标准工业资产：12 件独立 `.glb` + 17 张参考/贴图 + `room.blend` + 62 MB 整屋 `room.glb` | **官方导出格式最全**：`Splats (.spz)` / `Splats (.ply)` / `Collider mesh` / `360° panorama`（本次选 14 MB `.spz`，约 85 万点） | **不支持导出 3D 模型、点云或离线 HTML**，仅支持在线分享链接与录屏 |
| **初看画面精细度** | ★★★★★ 照片级石墙、织物、雕花与暖烛光质感极强 | ★★★★☆ 整体构图还原高，观感偏高质量 3D 游戏实时渲染 | ★★★☆☆ 原点远看构图与氛围尚可，网页小窗预览感觉还行 | ★★★★★ 第 1 秒几乎 1:1 复刻参考图，自带雨滴动态与大提琴雨声配乐 |
| **近距离走近细节** | ★★★★★ 凑近床头、锦缎、石砖、书桌依然锐利扎实，仅极少数高光边缘有轻微点云感 | ★★★★☆ 家具几何轮廓硬朗、无拉伸糊化，但柱面/墙砖/油画画芯偏素 | ★★☆☆☆ **明显偏粗糙**：85 万点云近看呈油画涂抹/融化状，吊灯双影，挂毯与桌椅糊成一团 | ★★★★★ 走近三联彩窗时菱格玻璃、雨丝与窗外尖塔依然非常细腻 |
| **360° 回头空间一致性** | ★★★★★ **完全闭合一致**：转身可见完整双开尖拱木门、圆墙与挂毯，任意走动不漂移 | ★★★★★ **100% 物理刚体一致**：完整闭合圆塔 + 尖拱门 + 肋拱顶，任何角度无漂移 | ★★★☆☆ 空间拓扑基本固定、不会“失忆”，但背后门框附近有明显竖向拉伸浮空伪影，走廊越远越糊 | ★☆☆☆☆ **致命短板**：持续右转约半圈后彻底遗忘大床、地毯与彩窗，陷入“石墙+油画+矮柜”的无限幻觉循环 |
| **交互与碰撞体验** | WASD + 鼠标 + Shift 跑 + 空格跳；按白模圆墙与 6 组家具包围盒做碰撞 | WASD + 鼠标 + Shift 跑 + 空格跳；实时动态烛火摇曳、点光源投影与精确家具碰撞 | WASD + 鼠标 + Shift 跑 + 空格跳；基于点云自身计算约 **35.5 m²** 可走区（含外延走廊） | WASD + 方向键转头 + 实时动态事件（打雷、烛火闪烁、乌鸦等）+ 原生环境音效 |
| **本地网页加载体积** | `web/` 69 MB（核心 `bedroom_refined.spz` 31.5 MB） | `web/` 85 MB（核心 `room.glb` 62 MB） | `web/` 53 MB（核心 `hunyuan.spz` 14 MB） | 无离线包（本地录屏 `Genie4_vido.mp4` 11 MB） |

---

## 3. 各方案创建过程、平台体验与实机拆解

### 3.1 World Labs Atlas Chisel

- **平台地址**：<https://atlas.worldlabs.ai/>
- **本地实机网页**：[`2_Atlas_Chisel/web/index.html`](2_Atlas_Chisel/web/index.html)
- **附带原始模型**：[`2_Atlas_Chisel/model/`](2_Atlas_Chisel/model/)（原件 `.chisel`，约 66.3 MB）

#### 一手创建过程与平台能力

1. 直接在 Atlas Studio 的 **Chisel** 工具中创建圆形哥特塔顶卧室；整个过程由内置 Agent 引导，期间需要**人工额外确认两次**以定稿并生成对应的贴图与光影。
2. 极具特色的一点是 **多版氛围再渲染**：Agent 会自动围绕当前同一套白模空间生成多套风格化渲染提示词（如下方两套额外渲染提示词，实际界面右侧列出了 `3 Cold misty pre-dawn`、`2 Midnight thunderstorm`、`1 Stormy blue-teal dusk` 三个迭代槽位）：

<details>
<summary>展开查看 Atlas Agent 自动生成的两套额外渲染提示词原文</summary>

**额外渲染方案 A（午夜雷暴银蓝闪电）**：
```text
Midnight thunderstorm with silver-blue lightning outside: a photoreal circular Gothic bedchamber of dark charcoal-brown cut stone with a ribbed vaulted ceiling and tall pointed arches. A giant triple-lancet stained-glass window in deep reds, blues and golds frames a distant Gothic spire against storm clouds, over a stone balustrade. A huge near-black carved wooden Gothic bed with a tall spired headboard holds an amber-gold brocade coverlet, crimson and gold pillows, and a brown fur throw, with a carved chest at its foot on a deep-red Persian rug over dark flagstones. Gilt-framed oil paintings, crimson tapestries, three-candle iron sconces, a black iron ring chandelier, bedside silver jar and crystal goblet, and a writing desk and chair glow in warm amber candlelight.
```

**额外渲染方案 B（暴风蓝青黄昏）**：
```text
Stormy blue-teal dusk outside: a photoreal circular Gothic bedchamber of dark charcoal-brown cut stone with a ribbed vaulted ceiling and tall pointed arches. A giant triple-lancet stained-glass window in deep reds, blues and golds frames a distant Gothic spire in stormy dusk clouds, over a stone balustrade. A huge near-black carved wooden Gothic bed with a tall spired headboard holds an amber-gold brocade coverlet, crimson and gold pillows, and a brown fur throw, with a carved chest at its foot on a deep-red Persian rug over dark flagstones. Gilt-framed oil paintings, crimson tapestries, three-candle iron sconces, a black iron ring chandelier, bedside silver jar and crystal goblet, and a writing desk and chair glow in warm amber candlelight.
```

</details>

3. **积分成本**：账户初始 **10,000** Studio credits，经过本次 Chisel 建立与多轮渲染探索后，左下角显示仅剩 **443 Studio credits**（累计消耗约 **9,557 积分**；在右侧输出面板中，基于当前版本额外点击“创建视频”还需 1,568 积分 / 约 2 分钟）。成本在四方中明显偏高。
4. **导出机制**：支持勾选“渲染图片”“漫游视频”并选择全部迭代导出为 `.chisel` 文件（实测约 66.3 MB）。解压后包含 221 个白模布局节点（`scene.json`）、16 张多视角渲染图，以及两版 SPZ（本次网页采用 31.5 MB 的 `bedroom_refined.spz`）。

| Atlas Chisel 网页最终效果与右侧三组迭代（左下可见 443 credits） | Atlas `.chisel` 导出配置弹窗（约 66.3 MB） |
| :---: | :---: |
| ![Atlas Chisel 网页界面](assets/platform/atlas_chisel_web.png) | ![Atlas 导出弹窗](assets/platform/atlas_export_dialog.png) |

#### 本地 HTML 实机游走观察

使用 Playwright 对本机运行的 Spark 3DGS 网页做 4 视角实机核验（全程 0 报错）：

| 房间全景（床、红挂毯、三联窗与书桌） | 凑近雕花床头、锦缎被面与石墙特写 |
| :---: | :---: |
| ![Atlas 卧室全景](assets/captures/atlas_01b_bed_window.jpg) | ![Atlas 床头近景特写](assets/captures/atlas_02_bed_closeup.jpg) |
| **三联窗石棂、窗边椅与右侧书桌油画** | **转身 180° 回看：双开尖拱木门与完整圆墙** |
| ![Atlas 窗与书桌](assets/captures/atlas_03_window_desk.jpg) | ![Atlas 转身背后视角](assets/captures/atlas_04_turnaround.jpg) |

- **突出亮点**：在三款可自由走动的 HTML 网页中，Atlas Chisel 的**表面材质真实感断层领先**——石砖凹凸和灰缝反光、黑色雕花床头的镂空木纹、金色锦缎与棕色毛皮毯的织物层次、红毯纹理几乎达到照片级；并且因为底层有 221 个白模节点锚定空间，**转身 180° 回看时背后是一整面严丝合缝的圆弧石墙、双开尖拱木门与铁环门把**，没有任何“失忆”或空间撕裂。
- **不足之处**：① 彩绘窗部分被 Chisel 再创作为了偏冷蓝的菱格铅条玻璃与雕花石裙，不如参考图那样直接呈现红蓝金彩绘玻璃 + 窗外清晰哥特尖塔；② 积分消耗极快，且 `.chisel` 属于专属打包格式，需自行解包取 SPZ 并配置 Spark 渲染器与碰撞盒。

---

### 3.2 `ai-modeling`（Tripo Studio）+ Opus 5.5 自主建模

- **工具项目**：<https://github.com/seekskyworld/ai-modeling>
- **本地实机网页**：[`1_Tripo/web/index.html`](1_Tripo/web/index.html)
- **附带原始模型**：[`1_Tripo/model/`](1_Tripo/model/)（12 件 Tripo 原件 `.glb`、17 张单品图与贴图、压缩版 `room.blend`；62 MB 整屋 `room.glb` 位于 [`1_Tripo/web/`](1_Tripo/web/)）

#### 创建过程与资产管线

1. 由 **Opus 5.5** 调用 `ai-modeling` 技能与 Tripo Studio 账号，先以初始参考图为依据用 GPT Image 2.5 拆解生成 **12 件家具/道具单品图 + 5 张建筑贴图**（墙砖、地板、地毯、挂毯、彩窗）。
2. 将 12 张单品图批量提交 Tripo `Nexus-v2.0`（`face_limit` 10k–40k、`detailed` 贴图）生成独立 3D 网格模型；全套生图 + 建模合计消耗 **1,496 Tripo 积分**。
3. 由 Blender 4.5 脚本程序化搭建圆形塔墙、尖拱肋拱穹顶、壁柱、盲拱、彩窗与地毯，再按参考图构图比例精确摆放 12 件 Tripo 模型，导出 62 MB 整屋 `room.glb` 与可继续编辑的 `room.blend`。
4. 在 Three.js 网页端加入实时点光源（烛火动态摇曳、吊灯投射实时阴影）、彩窗面光（`RectAreaLight`）、轻微雾效与 `UnrealBloomPass` 泛光，以及按家具包围盒计算的精确碰撞。

![ai-modeling 拆件生成的 12 件哥特家具单品总览](assets/platform/tripo_parts_sheet.jpg)

#### 本地 HTML 实机游走观察

| 参考图同视角全景（高还原整体构图与窗外尖塔） | 走近床尾箱、雕花床头、烛台与龙纹挂毯 |
| :---: | :---: |
| ![Tripo 卧室全景](assets/captures/tripo_01_overview.jpg) | ![Tripo 床头近景](assets/captures/tripo_02_bed_closeup.jpg) |
| **三联彩绘窗、石栏杆与右侧书桌椅** | **转身 180° 回看：完整尖拱木门与圆形石墙** |
| ![Tripo 窗与书桌](assets/captures/tripo_03_window_desk.jpg) | ![Tripo 转身背后视角](assets/captures/tripo_04_turnaround.jpg) |

- **突出亮点**：
  1. **唯一真正的标准多边形 Mesh 工业管线**：每件家具都是独立可移动、可替换、可加交互逻辑的真 3D 模型（含 `.blend` 工程），可直接无缝导入 Unity / Unreal / Three.js 接入人物、门开关动画或剧情互动。
  2. **100% 物理闭合与构图还原**：从参考图同视角看，三联红蓝金彩窗、窗外哥特尖塔、床+床尾箱+红地毯+书桌位置还原非常准确；走近任何角度都棱角清晰，**零高斯点云漂浮/拉丝伪影**；转身回看是结构完整的尖拱木门与圆塔墙。
  3. **真实动态光照**：烛火会实时轻微摇曳，吊灯与彩窗面光可实时交互改变氛围。
- **不足之处**：实时 WebGL 渲染的建筑主体（圆柱壁柱较素、石墙砖缝凹凸不如 Atlas 照片级真实、油画框内画芯偏暗）整体呈现“中高质量 3D 游戏引擎”观感，离照片级光影烘培还有一段差距；且前期依赖 AI Agent 编排与 Blender 脚本构建，操作门槛高于纯网页一键生成。

---

### 3.3 腾讯混元 3D·世界模型（World 2.1）

- **本地实机网页**：[`3_Hunyuan/web/index.html`](3_Hunyuan/web/index.html)
- **附带原始模型**：[`3_Hunyuan/model/`](3_Hunyuan/model/)（原件 `hunyuan_original.spz`，14 MB）

#### 一手创建过程与痛点记录

1. **漫长耗时与链路超时**：界面明确提示完整生成需要 **600 分钟**；实际前两次任务都在执行到 **`Step2/2` 时触发“任务处理超时，请重试”**（下方平台截图右侧「创作资产」栏清晰可见两条超时失败记录），推测完整图生/文生世界链路过长导致容易超时中断。
2. **折中绕行才成功**：第三次直接复用前面超时流程中已经生成的 **360° 全景图**，在底部切换为**「全景图生」+ `World2.1模型`**，才顺利生成出三维世界。
3. **导出格式友好**：生成后支持官方一键下载 4 种标准格式——`Splats (.spz)`、`Splats (.ply)`、`Collider mesh`、`360° panorama`。本次选用 `.spz`（14 MB，约 85 万个高斯点），经 Z-up 转 Y-up 后封装为 Spark HTML，并由点云本身自动算出约 **35.5 m²** 可走区域（覆盖卧室及门外自然延伸的一段走廊）。

![腾讯混元 3D·世界模型网页界面（底部为全景图生+World2.1，右侧可见前两次 Step2/2 超时）](assets/platform/hunyuan_platform.png)

#### 本地 HTML 实机游走观察

| 原点初始视角（远看构图与氛围接近参考图） | 走近床头、油画与挂毯（明显糊化/涂抹感） |
| :---: | :---: |
| ![混元原点全景](assets/captures/hunyuan_01_overview.jpg) | ![混元床头近景](assets/captures/hunyuan_02_bed_closeup.jpg) |
| **走向三联窗与右侧书桌（挂毯与吊灯畸变糊化）** | **转身回看入口与外延走廊（前景门框明显拉伸伪影）** |
| ![混元窗与书桌](assets/captures/hunyuan_03_window_desk.jpg) | ![混元转身背后视角](assets/captures/hunyuan_04_turnaround.jpg) |

- **精准印证您的实测感受——“网页上看还行，导出来自己逛一遍比较粗糙”**：
  - 在原点初始机位（左上），由于紧贴输入全景图的生成中心，三联彩窗、远处尖塔、床与红毯的整体构图还原得其实挺像；
  - 但只要向前迈出几步或凑近看家具（右上、左下），**85 万点云密度偏低 + 单全景图外推几何的缺陷瞬间暴露**：床头雕花、枕头、油画和挂毯表面呈大片涂抹/融化状，头顶铁环吊灯变成两个扭曲的悬浮光环，右侧挂毯纹饰完全糊成色块；
  - 转身回看入口方向（右下）时，虽然模型自己补出了尖拱门洞和外延走廊，但**镜头前景出现大片蓝灰竖向拉伸伪影**（悬浮点云残片），且往走廊深处走时几何拉伸和模糊感会进一步加重。

---

### 3.4 Google Project Genie（Genie 4）

- **平台地址**：<https://labs.google/fx/projectgenie>
- **在线游玩分享链接**：<https://labs.google/fx/projectgenie/tools/projectgenie/e?experienceId=ebc70cf0-90a5-469b-aeb3-e82664f282af>
- **本地游玩录屏**：[`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4)（1280×720，24 fps，80.7 秒，含 208 kbps AAC 大提琴与雨声环境音轨）

#### 一手创建与界面体验

1. 在 Google Project Genie（Experiment / Ultra）中通过体验构建器生成 `GOTHIC SPIRE CHAMBER`；界面直接给出清晰的探索说明：
   - **移动与视角**：`WASD` 行走 + `方向键` 转头；
   - **World Steering（动态世界引导）**：右上角提示词下拉框可实时触发氛围事件（如 *Thunder rumbles outside*、*Candles flicker gently*、*Raven at window* 或自定义输入）；
   - **原生声景**：自动配好了暗黑氛围大提琴与雨声背景音。
2. 缺点是纯云端实时视频流体验，**不提供任何 3D 模型、点云或本地网页导出**。

![Google Project Genie 网页生成界面（Gothic Spire Chamber，含 World Steering 与声景说明）](assets/platform/genie4_web_ui.jpg)

#### 80.7 秒实机游玩录屏逐段抽帧分析

从 [`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4) 按关键时间点抽取 1280×720 原分辨率帧，清晰还原了从“开场惊艳”到“转身失忆”的全过程：

| `00:01` 起点全景：几乎 1:1 复刻初始参考图 | `00:22` 走近彩窗：玻璃菱格、雨丝与窗外尖塔极精细 |
| :---: | :---: |
| ![Genie4 00:01 起点全景](assets/captures/genie4_01_overview.jpg) | ![Genie4 00:22 走近彩窗](assets/captures/genie4_02_window_closeup.jpg) |
| **`00:46` 持续右转至后墙：原门廊与书桌消失，出现陌生木箱** | **`01:12` 转身后回头：原大床与彩窗彻底消失，陷入石墙+油画+矮柜循环** |
| ![Genie4 00:46 转身开始偏离](assets/captures/genie4_03_turn_drift.jpg) | ![Genie4 01:12 一致性彻底丢失](assets/captures/genie4_04_consistency_lost.jpg) |

- **精细度与氛围（极强）**：前 26 秒从门口一路走到三联彩绘窗前，画面精细度、材质光影、窗外细密雨丝和暴风云层令人惊艳，配合大提琴雨声沉浸感拉满，单论“向前看”的画面观感与 Atlas Chisel 难分伯仲，甚至因为有动态雨丝与声景而更有“活的世界”的感觉。
- **回头空间一致性（核心硬伤）**：
  - `00:28–00:46` 站在窗前开始持续顺时针向右转身时，原本右侧的书桌和入口木门并未准确再现，墙角变成了一个陌生的小木箱与落地烛台；
  - `00:48–01:20` 继续旋转超过半圈甚至接近一圈后，**原本占据整个房间视觉中心的哥特大床、床尾箱、深红波斯地毯、高耸三联彩窗和铁环吊灯全部彻底消失**！模型超出了上下文空间记忆，退化成了一个不断自我重复生成的直角转角画廊（重复出现相似的石砖墙 + 金框女性肖像油画 + 壁灯 + 棕色矮柜），并且整体石墙曝光与色温也从暗调哥特风明显漂移为偏亮灰白色。
  - 这正印证了您的直观体验：**“转一圈感觉精细程度还行，但对回头的这种一致性确实不行。”**

---

## 4. 同维度横向视觉对比

### 4.1 初始全景：参考图还原度与第一眼观感

| World Labs Atlas Chisel | `ai-modeling`（Tripo）+ Opus 5.5 | 腾讯混元 World 2.1 | Google Genie 4（`00:01`） |
| :---: | :---: | :---: | :---: |
| ![Atlas全景](assets/captures/atlas_01b_bed_window.jpg) | ![Tripo全景](assets/captures/tripo_01_overview.jpg) | ![混元全景](assets/captures/hunyuan_01_overview.jpg) | ![Genie4全景](assets/captures/genie4_01_overview.jpg) |
| 材质光影最逼真，但彩窗与窗外景有明显再创作 | 构图与所有关键元素位置还原最准，偏游戏引擎质感 | 远看构图还原不错，但吊灯已出现双影畸变 | 起手几乎 1:1 复刻参考图，观感最接近原画动起来 |

### 4.2 近距离局部细节：走近床头 / 窗边时的真实质量

| World Labs Atlas Chisel | `ai-modeling`（Tripo）+ Opus 5.5 | 腾讯混元 World 2.1 | Google Genie 4（`00:22`） |
| :---: | :---: | :---: | :---: |
| ![Atlas近景](assets/captures/atlas_02_bed_closeup.jpg) | ![Tripo近景](assets/captures/tripo_02_bed_closeup.jpg) | ![混元近景](assets/captures/hunyuan_02_bed_closeup.jpg) | ![Genie4近景](assets/captures/genie4_02_window_closeup.jpg) |
| 雕花、织物、石墙颗粒近看仍非常锐利 | 几何体边缘干净利落、无涂抹糊化，贴图略偏素 | 明显涂抹糊化、枕头与墙画融化，粗糙感最重 | 彩窗玻璃、石栏与窗外雨丝锐利细腻，动态氛围极佳 |

### 4.3 转身回头（180° / 360°）：空间闭合与一致性终极考验

| World Labs Atlas Chisel | `ai-modeling`（Tripo）+ Opus 5.5 | 腾讯混元 World 2.1 | Google Genie 4（`01:12`） |
| :---: | :---: | :---: | :---: |
| ![Atlas转身](assets/captures/atlas_04_turnaround.jpg) | ![Tripo转身](assets/captures/tripo_04_turnaround.jpg) | ![混元转身](assets/captures/hunyuan_04_turnaround.jpg) | ![Genie4转身](assets/captures/genie4_04_consistency_lost.jpg) |
| **优秀**：完整闭合圆墙、双开尖拱门与挂毯，质感不降级 | **优秀**：真三维刚体闭合圆塔与尖拱门，100% 一致 | **一般**：能回到门口并延伸出走廊，但前景有明显拉伸伪影 | **失效**：遗忘大床与彩窗，陷入重复石墙+油画+矮柜幻觉循环 |

---

## 5. 核心结论与落地选型建议

四家看似都在做“从参考图生成可逛的三维世界”，实际代表了当前 **三种截然不同的底层范式**，优劣泾渭分明：

1. **最佳照片级可自由游走空间 —— World Labs Atlas Chisel**
   - **定位**：白模先定骨架 + 多视角精细化 3DGS。
   - **适合**：高拟真场景漫游、影视/短剧定景勘景、需要多套天气/光影氛围快速切版的高规格样板间。
   - **代价**：积分消耗最贵（本次 10,000 → 443），且产物为点云（`.spz`/`.chisel`），不支持直接像传统 Mesh 那样做复杂部件拆改或骨骼交互。

2. **最佳可工程化、可二次编辑的真 3D 场景 —— `ai-modeling`（Tripo）+ Opus 5.5 建模拼装**
   - **定位**：AI 拆件单品 Mesh + Blender 程序化场景搭建。
   - **适合**：游戏关卡、互动短剧可交互空间（开门、拿道具、放角色动画、改灯光/材质）、需要长期维护和进标准 3D 引擎的项目。
   - **代价**：画面质感目前偏向游戏实时渲染而非照片级烘培，需要一定的 AI 编排与 Blender 脚本构建链路；但成本远低于 Atlas（1,496 Tripo 积分）。

3. **最强开箱概念演示与实时动态氛围 —— Google Genie 4**
   - **定位**：端到端实时交互视频生成。
   - **适合**：创意前期探索、带动态天气/音效的短时单向漫游演示（“往前走、看氛围”）。
   - **硬伤**：**无法保证 360° 回头空间一致性**，且**不能导出 3D/离线资产**，现阶段无法直接用于需要固定空间布局的游戏或交互场景制作。

4. **导出格式最齐全但现阶段成品质感与稳定性待提升 —— 腾讯混元 3D·世界模型（World 2.1）**
   - **定位**：全景图驱动轻量级 3DGS + 多格式官方导出。
   - **优势**：官方直接给 `.spz` / `.ply` / `Collider mesh` / `360° panorama`，工程取用最省心。
   - **硬伤**：完整流程耗时极长（提示 600 min）且本轮前两次在 `Step2/2` 超时；即使走全景图生跑通，85 万点云在导出实机漫游时**近看涂抹感与拉伸伪影明显**，距离实用级精细漫游仍有明显差距。

---

## 6. 本目录资产索引与本地试玩方式

本目录所有资源均采用**相对路径**组织，已同时附带可运行的 HTML 网页、截图、视频与各家对应模型文件，可直接整体打包压缩分发。

### 如何打开本地可游玩 HTML 网页

> 浏览器会拦截直接双击 `index.html` 加载本地 `.glb` / `.spz` 模型，请通过本地 HTTP 服务打开：

- **macOS 一键启动**：双击根目录的 [`start.command`](start.command)，自动在本机 `8796` 端口启动服务并打开总入口 [`index.html`](index.html)。
- **通用命令行**：在本目录运行：
  ```bash
  python3 -m http.server 8796 --bind 127.0.0.1
  ```
  然后浏览器访问 `http://127.0.0.1:8796/index.html`。
- **统一操作**：`WASD` 走动 · `鼠标` 转头 · `Shift` 奔跑 · `空格` 高跳（可跳上床尾箱和床面站立走动） · `Esc` 退出指针锁定。

### 完整文件与相对路径清单

| 路径 | 说明 |
| --- | --- |
| [`World_Models_vs_Traditional_3D_Modeling.md`](World_Models_vs_Traditional_3D_Modeling.md) / [`World_Models_vs_Traditional_3D_Modeling.zh.md`](World_Models_vs_Traditional_3D_Modeling.zh.md) | 本对比报告：世界模型三方实测和传统建模对比（英文默认 / 中文版） |
| [`README.md`](README.md) / [`README.zh.md`](README.zh.md) | 目录与打包打开说明（英文 / 中文） |
| [`index.html`](index.html) / [`start.command`](start.command) / [`start_windows.bat`](start_windows.bat) | 本地对比总导航页（默认英文，右上角可切换中英文）与 macOS / Windows 一键启动脚本（端口 8796） |
| [`reference/reference_image.jpg`](reference/reference_image.jpg) | 初始统一参考图 |
| [`reference/prompt.txt`](reference/prompt.txt) | 初始统一英文提示词 |
| [`assets/platform/`](assets/platform/) | 各平台界面与过程截图（混元、Atlas 效果与导出、Genie 4 界面、Tripo 12 件拆件总览） |
| [`assets/captures/`](assets/captures/) | 四方 1280×720 实机游走截图与 Genie 4 视频关键帧（共 17 张） |
| [`1_Tripo/web/index.html`](1_Tripo/web/index.html) · [`1_Tripo/model/`](1_Tripo/model/) | Tripo + Opus 5.5 实机网页与全部 12 件原件/贴图/`room.blend` |
| [`2_Atlas_Chisel/web/index.html`](2_Atlas_Chisel/web/index.html) · [`2_Atlas_Chisel/model/`](2_Atlas_Chisel/model/) | Atlas Chisel 实机网页与 `.chisel` 导出原件 |
| [`3_Hunyuan/web/index.html`](3_Hunyuan/web/index.html) · [`3_Hunyuan/model/`](3_Hunyuan/model/) | 腾讯混元 World 2.1 实机网页与 `hunyuan_original.spz` 原件 |
| [`4_Google_Genie4/Genie4_vido.mp4`](4_Google_Genie4/Genie4_vido.mp4) · [`4_Google_Genie4/README.md`](4_Google_Genie4/README.md) / [`README.zh.md`](4_Google_Genie4/README.zh.md) | Google Genie 4 80.7s 本地录屏与中英文游玩链接说明 |
