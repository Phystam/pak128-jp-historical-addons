# 鎌倉時代（1185–1333年）総鎮守・大仏・禅宗伽藍・武家館・初期山城調査 ＆ Simutrans「Phase C」実装結果

> [!NOTE]
> 本資料は、平安時代 Phase C（[heian_cur_phaseC_research.md](./heian_cur_phaseC_research.md)）に続く **鎌倉時代 Phase C** の調査・設計・最終実装仕様です。実機レビュー・テクスチャ見直しを反映し、**ランドマーク `cur` 16種（`buildings/cur/62..77_*`）＋ 道路通過型神社門・鳥居 `stop` 2種（`stations/kamakura_hachimangu_{torii,chumon}_stop`）＋ 関連道路インフラ `Asuka_Stone_Road_Stair`（`ancient`）** を実装・ビルド検証済みです。

---

## 1. 開発ルール・モジュール設計方針

- **※ 今後のテクスチャ先行開発ルール**: 自然物・石材・砂紋・苔・漆喰壁・舗装面など質感の再現性が重要なアセットを制作する際は、**先行して専用シームレステクスチャ（`Texture/*.png`）および建築コンセプト図版を生成・確認したうえで**モデリングを行う。
- **鶴岡八幡宮のモジュール構成**: 単一過密案（`62_kamakura_tsurugaoka_hachimangu` 案）を廃し、地形上の高台に建てる `Jogu`（`3×2`, `Chance=5`）＋ 下境内配置モジュール 4種（`Maiden`, `Wakamiya`, `Daito`［2階方形・宝形屋根］, `Oicho`［5季節ビルボード銀杏］, `Chance=0`）＋ 道路上を通過できる `stop` 2種（`Torii_Stop`, `Chumon_Stop`）へ分割。傾斜地形の参道用に `Asuka_Stone_Road_Stair`（階段対応、`ancient` `595..2999`）も同時追加。
- **鎌倉大仏の露天／屋内両立**: 史実（1252年造営・1498年明応地震で大仏殿倒壊）を踏まえ、**1252〜1498年は露天大仏（`2999`まで）・屋内大仏殿（`1498`引退）の両方を選択可能**とし、造形は Voxel Remesh (`0.009`) ＋ Subsurf (`1..2`) ＋ AO／法線連動の緑青シェーダを採用。
- **枯山水カスタム庭園の連結仕様**: `Kamakura_Zen_Hojo_Garden`（`2×2`）の前庭白川砂面と、`1×1` カスタム庭園モジュール 4種（`Chance=0`）の基準高さ（`z=0.010`）・砂紋周期（`karesansui_sand.png` `scale=0.50`＝タイルあたり8条）・油土塀位置（端から `0.06 BU`＝`±0.94`）を厳密一致させ、回転組合せでの自由配置に対応。

---

## 2. 専用シームレステクスチャ一覧（`Texture/`, 512×512）

| ファイル名 | 用途 | 仕様・質感設計 |
| :--- | :--- | :--- |
| [karesansui_sand.png](../Texture/karesansui_sand.png) | 枯山水・平行砂紋 | 8条の手描き風白川砂波紋＋花崗岩粒。白飛び防止のため中明度（sRGB 105〜202）＋法線バンプ併用。 |
| [karesansui_sand_ring.png](../Texture/karesansui_sand_ring.png) | 枯山水・苔島周囲同心円砂紋 | 外周アルファフェード（`RingUV` 適用）で平行砂紋タイル上へ角シームなく重ねられる円形波紋。 |
| [zen_moss.png](../Texture/zen_moss.png) | 杉苔・苔島 | 杉苔の群落高低差・濃淡・陰影を備えた周期シームレス苔テクスチャ（5季節ティント連動）。 |
| [zen_garden_rock.png](../Texture/zen_garden_rock.png) | 景石・三尊石組 | 鞍馬石風の節理・割れ目・地衣類斑点を含む暗い花崗岩景石テクスチャ。 |
| [zen_grass.png](../Texture/zen_grass.png) | 初期山城・庭園草地 | 株立ち・枯草交じりの自然な野草・斜面草地テクスチャ（5季節変化対応）。 |
| [zen_oil_plaster.png](../Texture/zen_oil_plaster.png) | 枯山水・油土塀（`Aburadobei`） | 龍安寺型の菜種油を練り込んだ黄土クリーム色の経年油土塀（雨だれ縦筋・鉱物斑点、白飛び抑制）。 |

---

## 3. コンセプト図版 ＆ 実装アセット一覧

![鎌倉の総鎮守（鶴岡八幡宮）と鎌倉大仏（露天・屋内）・禅宗様三門コンセプト図版](./images/kamakura_pC_01_monuments.jpg)

![鎌倉幕府・大倉御所（武家棟門・侍所・寝殿・馬場・土倉）コンセプト図版](./images/kamakura_pC_02_okura_gosho.jpg)

![禅宗様大寺院 3棟（三門・仏殿・方丈枯山水）コンセプト図版](./images/kamakura_pC_03_zen_gozan.jpg)

![鎌倉〜南北朝 初期山城（千早城型・土塁・空堀・木橋・逆茂木・木柵・物見櫓／石垣なし）コンセプト図版](./images/kamakura_pC_04_early_yamajiro.jpg)

![枯山水カスタム庭園 1x1 モジュール 4パターンコンセプト図版](./images/kamakura_pC_05_karesansui_modules.jpg)

### ① バッチ C-1＋改修：鶴岡八幡宮（モジュール＋`stop`）・鎌倉大仏（両仕様）・大倉御所

| ID | 種別 | ディレクトリ | サイズ | 期間 | `lv` / `bt` / `ch` 等 | 建築仕様・特徴 |
| :--- | :---: | :--- | :---: | :---: | :---: | :--- |
| `Kamakura_Hachimangu_Jogu` | `cur` | `buildings/cur/62_kamakura_hachimangu_jogu` | `3×2` | `1185..1868` | `28` / `30000` / `5` | 鶴岡八幡宮・上宮。切石基壇＋楼門・朱塗回廊・幣殿・流造本宮（千木・鰹木・金色金具）＋石段接続端。 |
| `Kamakura_Daibutsu_Kotokuin` | `cur` | `buildings/cur/63_kamakura_daibutsu_kotokuin` | `2×2` | `1252..2999` | `22` / `18000` / `6` | 高徳院・鎌倉大仏（露天）。Voxel+Subsurf 彫刻像、二段蓮弁台座、AO/Normal 緑青青銅シェーダ、中門・香炉・松杉。 |
| `Kamakura_Daibutsu_Den` | `cur` | `buildings/cur/64_kamakura_daibutsu_den` | `2×2` | `1252..1498` | `24` / `22000` / `6` | 高徳院・大仏殿（屋内）。大仏様／禅宗様折衷の重層本瓦堂。開扉・観相窓奥に大仏尊顔と光背を配置。 |
| `Kamakura_Okura_Gosho` | `cur` | `buildings/cur/65_kamakura_okura_gosho` | `3×2` | `1185..1450` | `26` / `28000` / `5` | 鎌倉幕府・大倉御所。水堀・土塁・板塀・櫓門の内に寝殿・侍所・厩・土倉・射的馬場を構成。 |
| `Kamakura_Hachimangu_Maiden` | `cur` | `buildings/cur/66_kamakura_hachimangu_maiden` | `1×1` | `1185..1868` | `8` / `30000` / `0` | 鶴岡八幡宮・舞殿（下拝殿）。開放朱塗柱列と黒漆舞殿床・檜皮葺入母屋。 |
| `Kamakura_Hachimangu_Wakamiya` | `cur` | `buildings/cur/67_kamakura_hachimangu_wakamiya` | `2×1` | `1185..1868` | `10` / `30000` / `0` | 鶴岡八幡宮・若宮（下宮）。手前の拝殿と奥の流造本殿を配した下境内社殿。 |
| `Kamakura_Hachimangu_Daito` | `cur` | `buildings/cur/68_kamakura_hachimangu_daito` | `1×1` | `1185..1868` | `12` / `30000` / `0` | 鶴岡八幡宮・大塔。方形1階・裳階＋**方形2階高欄**・四角錘檜皮葺屋根・金相輪を備えた二層大塔。 |
| `Kamakura_Hachimangu_Oicho` | `cur` | `buildings/cur/69_kamakura_hachimangu_oicho` | `1×1` | `1185..1868` | `4` / `30000` / `0` | 鶴岡八幡宮・大銀杏。`tree_lib.py` (`kind="ginkgo"`) の 5季節ビルボード大銀杏（秋は黄金色に黄葉）＋玉垣。 |
| `Kamakura_Hachimangu_Torii_Stop` | `stop` (`road`) | `stations/kamakura_hachimangu_torii_stop` | `1×1` (`16方位`) | `1185..1868` | `lv=4`, `cap=32`, `cost=4500`, `pax` | 道路通過型・朱塗明神鳥居。2パス Holdout・車道透過・亀腹台座・扁額・石灯籠。 |
| `Kamakura_Hachimangu_Chumon_Stop` | `stop` (`road`) | `stations/kamakura_hachimangu_chumon_stop` | `1×1` (`16方位`) | `1185..1868` | `lv=6`, `cap=48`, `cost=7500`, `pax` | 道路通過型・朱塗中門（赤門）。2パス Holdout・車道透過・檜皮葺切妻＋左右玉垣・石灯籠。 |
| `Asuka_Stone_Road_Stair` | `way` (`ancient`) | `ways/asuka_stone_road_stair` | `56スプライト` | `595..2999` | `top_speed=30`, `cost=900` | `Asuka_Stone_Road_Diag` 互換で傾斜タイル（`slope` 6段／`slope2` 10段）を石段化。紫アイコンに `Stair` 表示。 |

### ② バッチ C-2：禅宗様大寺院（3棟）＋ 初期山城（1棟）

| ID | ディレクトリ | サイズ | 期間 | `lv` / `bt` / `ch` | 建築仕様・特徴 |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `Kamakura_Zen_Sanmon` | `buildings/cur/70_kamakura_zen_sanmon` | `2×1` | `1253..1868` | `14` / `3500` / `30` | 禅宗様・三門（建長寺・東福寺型）。素木円柱＋礎盤・詰組・火頭窓・2階縁高欄・急反り本瓦重層屋根＋踏固め土境内と石畳。 |
| `Kamakura_Zen_Butsuden` | `buildings/cur/71_kamakura_zen_butsuden` | `2×2` | `1253..1868` | `18` / `4500` / `25` | 禅宗様・仏殿（円覚寺舎利殿型）。切石壇・唐破風向拝・桟唐戸・火頭窓・裳階・高窓＋詰組・踏固め土境内＋香炉。 |
| `Kamakura_Zen_Hojo_Garden` | `buildings/cur/72_kamakura_zen_hojo_garden` | `2×2` | `1253..1868` | `14` / `3000` / `30` | 禅宗・方丈と枯山水前庭。素木方丈＋広縁、前面開放白川砂紋庭（同心円砂紋＋杉苔島＋三尊石組）に `1×1` タイルを連結可能。 |
| `Kamakura_Early_Yamajiro` | `buildings/cur/73_kamakura_early_yamajiro` | `2×2` | `1185..1550` | `12` / `2500` / `35` | 鎌倉〜南北朝・初期山城（千早城型）。**石垣なし**の段状曲輪・土塁・空堀・木橋・斜路スロープ・逆茂木・木柵・掘立柱物見櫓・主殿・旗。 |

### ③ バッチ C-3：枯山水カスタム庭園 `1×1` モジュール（4種：`Chance=0`・4方位回転）

| ID | ディレクトリ | サイズ | 期間 | `lv` / `bt` / `ch` | モジュール仕様 |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `Kamakura_Karesansui_Sand` | `buildings/cur/74_kamakura_karesansui_sand` | `1×1` | `1253..2999` | `2` / `30000` / `0` | 枯山水・白砂紋ベースタイル（8条砂紋、`z=0.010`）。回転して波紋の流れを自由に連続配置可能。 |
| `Kamakura_Karesansui_Rock` | `buildings/cur/75_kamakura_karesansui_rock` | `1×1` | `1253..2999` | `3` / `30000` / `0` | 枯山水・三尊石組と苔島。同心円砂紋カラー（アルファブレンド）＋杉苔島＋鞍馬石風三尊石組。 |
| `Kamakura_Karesansui_Wall_Straight` | `buildings/cur/76_kamakura_karesansui_wall_straight` | `1×1` | `1253..2999` | `2` / `30000` / `0` | 枯山水・油土塀（直線）。`zen_oil_plaster.png` 油土塀（`+0.94`）＋瓦笠木＋苔縁石＋松＆広葉樹（秋黄葉/紅葉）。 |
| `Kamakura_Karesansui_Wall_Corner` | `buildings/cur/77_kamakura_karesansui_wall_corner` | `1×1` | `1253..2999` | `2` / `30000` / `0` | 枯山水・油土塀（L字隅角）。直交する油土塀隅角・織部石灯籠・つくばい手水鉢・広葉樹。 |

---

## 4. ビルド・検証結果

`ruby scripts/make.rb --pack=feudal clean makedat makeobj merge tab` および `verify_kamakura_phaseC3.rb`（および `Asuka_Stone_Road_Stair` 含む `ancient` 検証）を実行し、すべて **0 ERRORS** で完了した。

- **[JP_Historical_Feudal.pak](../build/JP_Historical_Feudal.pak)**: `27,761,869 bytes`（ステージング `build_staging/feudal/`: **69 paks**、Phase 0・A・D・B・C すべて収録）
  - 翻訳ファイル: `build/text/ja.historical_feudal.tab`（`7,246 bytes`）、`build/text/en.historical_feudal.tab`（`6,627 bytes`）
- **[JP_Historical_Ancient.pak](../build/JP_Historical_Ancient.pak)**: `120,993,156 bytes`（ステージング `build_staging/ancient/`: **284 paks**、`Asuka_Stone_Road_Stair` 追加済）
  - 翻訳ファイル: `build/text/ja.historical_ancient.tab`（`8,175 bytes`）、`build/text/en.historical_ancient.tab`（`8,171 bytes`）
- 全 `cur` 16種・`stop` 2種・`Asuka_Stone_Road_Stair` の `reserved={}`・`makeobj LIST`・日英翻訳収録・5季節×4方位および16方位 Holdout 出力を確認済み。
