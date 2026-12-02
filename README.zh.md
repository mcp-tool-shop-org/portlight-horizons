<p align="center">
  <a href="README.ja.md">日本語</a> | <a href="README.md">English</a> | <a href="README.es.md">Español</a> | <a href="README.fr.md">Français</a> | <a href="README.hi.md">हिन्दी</a> | <a href="README.it.md">Italiano</a> | <a href="README.pt-BR.md">Português (BR)</a>
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/mcp-tool-shop-org/brand/main/logos/portlight-horizons/readme.png" width="400" alt="Portlight Horizons">
</p>

<p align="center">
  <a href="https://github.com/mcp-tool-shop-org/portlight-horizons/actions/workflows/ci.yml"><img src="https://github.com/mcp-tool-shop-org/portlight-horizons/actions/workflows/ci.yml/badge.svg" alt="CI"></a>
  <a href="https://github.com/mcp-tool-shop-org/portlight-horizons/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue.svg" alt="MIT License"></a>
  <a href="https://mcp-tool-shop-org.github.io/portlight-horizons/"><img src="https://img.shields.io/badge/landing-page-blue" alt="Landing Page"></a>
  <a href="https://mcp-tool-shop-org.github.io/portlight-horizons/handbook/"><img src="https://img.shields.io/badge/docs-handbook-blue" alt="Handbook"></a>
</p>

**Portlight Horizons** 是一款以航海时代为背景的 2.5D 海洋贸易、探索和海军战斗 RPG 游戏，使用 **Godot 4.7** 引擎构建，灵感来源于《海霸王：新地平线》，并采用了早期现代 **Salt Road** 风格的淡彩画法。

从六位航海船长中选择一位，调整船帆以适应真实的季风和洋流，在 24,576 x 18,432 的广阔海域中航行，在二十个手绘的沿海港口进行十八种商品的贸易，探索十五处隐藏的地点，在灯光昏暗的酒馆中招募专业的船员，并与敌对的海盗进行风向感应的侧舷炮战。

## 快速启动

### 要求
- **Godot 引擎 4.7+**（标准 GDScript 版本——Windows、Linux 或 macOS）

### 在 Windows 上运行
双击从克隆的存储库中获得的 `play.cmd` 文件（使用标准的 WinGet Godot 4.7 安装），或者使用任何 Godot 4.7 二进制文件直接启动：

```powershell
godot --path .
```

### 运行无头模式验证
```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## 核心功能

- **六位可操控的船长：** 您可以选择扮演 **洛伦佐·孔蒂**（*波尔图诺沃*，贸易双桅纵帆船）、**马特奥·瓦莱**（*席尔瓦湾*，快速单桅帆船）、**亨里克·林德**（*风暴墙*，贸易双桅纵帆船）、**塔里克·阿尔-曼苏尔**（*阿尔-马纳尔*，商用大型帆船）、**瓦斯科·杜阿尔特**（*棕榈湾*，沿海单桅帆船）或 **埃尔恩斯特·维尔梅尔**（*翡翠港*，快速单桅帆船）——他们各自拥有独特的母港、起始船只、财富和职业加成。

- **广阔的 24,576 x 18,432 海域：** 五个海洋区域（地中海、北大西洋、西非、东印度群岛、南太平洋），二十个沿海港口，通过洪水填充算法验证可达性，极地风向速度曲线，哈德利和季风风带，四条洋流航道，五个移动的飓风风暴中心，商船航线，巡逻的海盗，以及带有全屏地图的羊皮纸式战争迷雾。

- **动态的 18 种商品经济与公会合同：** 单调的逐个单位 `quote_buy` 和 `quote_sell` 港口定价（零买卖套利），先进先出货物批次，限时商会交付合同，四种船体等级（沿海单桅帆船、快速单桅帆船、贸易双桅纵帆船、商用大型帆船），具有货物/船舱/火炮的船坞改装，以及贸易、探索和海军声望等级。

- **未知的世界发现：** 使用您的望远镜探索未知的海岸线、火山山脊、珊瑚礁和废墟，记录十五处世界发现，并将您的发现出售给公会制图师，以换取白银和赞助。

- **20 个绘制的 2.5D 港口和专业船员：** 登上二十个定制的 Salt Road 滨水全景，具有校准透视的石码头、动画水波效果以及黄昏/月光照明，参观 **市场交易所**、**港口酒馆**、**商会大厅**和 **主要船坞**。

- **战术 2.5D 海战：** 与敌对海盗（**绯红安娜**、**克鲁泽中士**、**梅风**、**老珊瑚**）进行风向机动战，发射左舷和右舷的侧舷炮，进行抓钩战和登船战，并夺取奖金白银和货物。

- **原子 3 个存档位：** 三个手动存档位，加上自动港口停靠存档（`user://saves/`），并由 `.tmp` 到 `.bak` 的轮换和 DEFLATE 压缩的战争迷雾状态进行备份。

## 控制

| 模式 | 控制 |
|------|----------|
| **World Sea** | `WASD` / 箭头 / 点击海洋以转向 · 鼠标滚轮以缩放 · `Space` 礁石 / 锚 · `Q` 望远镜 · `R` 半配给 · `Tab` `1x` / `2x` / `3x` 速度 · `E` 在港口放下锚 · `M` 全屏地图 · `F5` 快速存档 · `Esc` 航行日志和存档 |
| **Harbour Quay** | `A` / `D` 或点击码头 / 门以行走 · `E` 进入建筑物 / 登上船只 · `1` 市场 · `2` 酒馆 · `3` 公会 · `4` 造船厂 · `5` 存档 · `Esc` 扬帆起航 |
| **Naval Battle** | `A` / `D` 舵 · `W` / `S` 全帆 / 半帆 · `Space` / 点击发射舷侧炮 · `B` 靠舷和登船（`< 145 yds`） · `F` / `Esc` 撤离 |

## 项目布局

```text
portlight-horizons/
├── assets/
│   ├── art/            # 58 bespoke Salt Road paintings (ports, portraits, interiors, modules, quays)
│   └── audio/sfx/      # Maritime voyage, harbour, trade, and contract sound effects
├── data/
│   └── world_content.json  # 18 goods, 20 port markets, 4 ships, 43 routes, 24 contracts, 6 captains, 6 mates, 15 discoveries
├── docs/canon/         # Visual & world bible, regional architecture, character roster, art briefs
├── scenes/             # Main Godot 4.7 scene entrypoints
├── scripts/            # GDScript simulation, sea physics, fair economy, 2.5D harbour quays, naval duels, atomic saves
└── shaders/            # Custom water, parchment fog-of-war, and tactical battle sea shaders
```

## 安全与数据范围

**Portlight Horizons** 是一款完全离线运行的单人本地桌面应用程序：

- **访问的数据：**仅读取捆绑的项目资源（`res://`）并写入本地 JSON 存档槽位（`slot_1.json`–`slot_3.json`、`autosave.json` 和 `.bak` 备份），这些槽位位于 Godot 的每个用户的应用程序目录（`user://saves/`）中。
- **无遥测或网络外发：**不进行任何网络请求，不收集任何分析数据，也不处理任何凭据、钱包或外部密钥。
- 完整的报告和范围策略：[SECURITY.md](SECURITY.md)。

## 许可证

代码采用 [MIT 许可证](LICENSE)（`Copyright (c) 2026 mcp-tool-shop`）授权。原始 Salt Road 艺术作品采用 `assets/art/` 授权，并采用 **CC BY 4.0**（署名：`mcp-tool-shop`）授权。

---

<p align="center">
  Built by <a href="https://mcp-tool-shop.github.io/">MCP Tool Shop</a>
</p>
