<p align="center">
  <a href="README.md">English</a> | <a href="README.zh.md">中文</a> | <a href="README.es.md">Español</a> | <a href="README.fr.md">Français</a> | <a href="README.hi.md">हिन्दी</a> | <a href="README.it.md">Italiano</a> | <a href="README.pt-BR.md">Português (BR)</a>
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

**Portlight Horizons**は、*Uncharted Waters: New Horizons*にインスパイアされ、初期近代の**Salt Road**のテンペラ絵画のような美学で描かれた、大航海時代を舞台にした2.5Dの海洋交易、探検、および海戦RPGです。**Godot 4.7**でビルドされています。

6人の船長の中から1人を選び、リアルな貿易風と海流に合わせて帆を調整し、広大な24,576×18,432の海を航海しましょう。20の美しい港で18種類の商品を取引し、15の隠された発見を記録し、明かりの灯る酒場で専門の士官を雇い、風向きを考慮した側面からの砲撃戦で、ライバルの海賊と戦いましょう。

## クイック起動

### 要件
- **Godot Engine 4.7+**（標準の**GDScript**ビルド - Windows、Linux、または**macOS**）

### Windowsで実行
クローンされたリポジトリから**`play.cmd`**をダブルクリックするか（標準の**WinGet** **Godot** 4.7インストールを使用）、任意の**Godot** 4.7バイナリで直接起動します。

```powershell
godot --path .
```

### ヘッドレス検証を実行
```bash
GODOT_BIN=godot bash scripts/verify.sh
```

## 主な機能

- **6人のプレイ可能な船長:** **ロレンツォ・コンティ**（*ポルト・ノヴォ*、貿易ブリガンティン）、**マテオ・ヴァーレ**（*シルヴァ・ベイ*、高速カッター）、**ヘンリク・リンド**（*ストームウォール*、貿易ブリガンティン）、**タリク・アル＝マンスール**（*アル＝マナール*、商船ガレオン）、**バスコ・ドゥアルテ**（*パーム・コーブ*、沿岸スループ）、または**エルンスト・フェルメール**（*ジェイド・ポート*、高速カッター）としてゲームを開始します。それぞれ、異なる母港、初期の船、財産、キャリアの修正が設定されています。

- **広大な24,576×18,432の海:** 5つの海域（地中海、北大西洋、西アフリカ、東インド、南太平洋）、20の沿岸港（洪水シミュレーションで到達可能）、極地における風向きと速度の曲線、ハドレー帯とモンスーン帯、4つの海流、5つの移動するサイクロン、商船の航路、海賊、そして全画面表示のアトラスを備えた、霧に包まれた海。

- **変動する18品目の経済とギルド契約:** 売買裁定（アービトラージ）を排した単調な単位ごとの `quote_buy` / `quote_sell` 港湾価格設定、FIFO貨物ロット、期限付きの商人ギルド輸送契約、4種類の船体クラス（沿岸スループ、高速カッター、貿易ブリガンティン、商船ガレオン）と船倉・船室・砲門の造船所改装、そして交易・発見・海戦の3つの名声トラックを備えています。

- **未開拓の地の発見:** 望遠鏡を使って、未開拓の海岸線、火山地帯、サンゴ礁、遺跡などを探索し、15の新しい発見を記録し、その情報をギルドの地図製作者に売って、銀や後援を得ましょう。

- **20の絵画的な2.5D港と専門士官:** 遠近法が調整された石造りの埠頭、揺らめく水面、夕暮れや月明かりのライティングを備えた20種類の特注 **Salt Road** ウォーターフロント絵画に上陸し、**市場取引所**、**港の酒場**、**商人ギルドホール**、**造船所**を訪れることができます。

- **戦術的な2.5D海戦:** ライバルの海賊（**スカーレット・アナ**、**サージェント・クルーズ**、**タイフーン・メイ**、**オールド・コーラル**）に対して、風向きを考慮しながら機動し、舷側から砲撃し、敵船に乗り込み、賞金として銀や貨物を獲得しましょう。

- **アトミックな3スロットセーブ:** 3つの手動スロットと、自動的な港への停泊セーブ（`user://saves/`）があり、さらに、`.tmp`から`.bak`へのローテーションとDEFLATE圧縮された霧の状態によってバックアップされます。

## 操作方法

| モード | 操作方法 |
|------|----------|
| **World Sea** | **`WASD`** / 方向キー / 海をクリックして操舵 · マウスホイールでズーム · **`Space`** リーフ / 錨 · **`Q`** 双眼鏡 · **`R`** 半分の食糧 · **`Tab`** **`1x`** / **`2x`** / **`3x`** 速度 · **`E`** 港で錨を下ろす · **`M`** 全画面アトラス · **`F5`** クイックセーブ · **`Esc`** 航海ログとセーブ |
| **Harbour Quay** | **`A`** / **`D`** または岸壁/ドアをクリックして歩く · **`E`** 建物に入る/船に乗り込む · **`1`** 市場 · **`2`** 酒場 · **`3`** ギルド · **`4`** 造船所 · **`5`** セーブ · **`Esc`** 出航 |
| **Naval Battle** | **`A`** / **`D`** 舵 · **`W`** / **`S`** 全帆/半帆 · **`Space`** / クリックしてブロードサイド砲を撃つ · **`B`** 敵船に乗り込む（**`< 145 yds`**） · **`F`** / **`Esc`** 接触を断つ |

## プロジェクトレイアウト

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

## セキュリティとデータ範囲

**Portlight Horizons**は、スタンドアロンのシングルプレイヤーローカルデスクトップアプリケーションとして**100%オフライン**で実行されます。

- **アクセスされるデータ:** バンドルされたプロジェクトアセット（**`res://`**）を読み取り、ローカルのJSONセーブスロット（**`slot_1.json`**–**`slot_3.json`**、**`autosave.json`**、および**`.bak`**のバックアップ）を、**Godot**のユーザーごとのアプリケーションディレクトリ（**`user://saves/`**）内にのみ書き込みます。
- **テレメトリやネットワークへの送信はなし:** ネットワークリクエストは行わず、分析データを収集せず、認証情報、ウォレット、または外部の秘密情報を処理しません。
- 完全なレポートと範囲ポリシー: [SECURITY.md](SECURITY.md)。

## ライセンス

コードは[MITライセンス](LICENSE)（`Copyright (c) 2026 mcp-tool-shop`）でライセンスされています。オリジナルの**Salt Road**アートワークは`assets/art/`の下で**CC BY 4.0**（帰属表示：`mcp-tool-shop`）でライセンスされています。

---

<p align="center">
  Built by <a href="https://mcp-tool-shop.github.io/">MCP Tool Shop</a>
</p>
