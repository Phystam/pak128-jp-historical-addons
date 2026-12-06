# 南北朝時代（1333–1392年）交通・車両・船舶・歩行者 調査 ＆ 三面図リファレンス（Phase B 設計書）

> [!NOTE]
> 本資料は、実装済みの **Phase A（京町家連檐・惣村・武家屋敷・政庁 全23棟）** および **Phase D（惣村二毛作水田・畑作・大酒屋・大舎人座・四条室町商業街区 5工場＋16フィールド）** に続く、**Phase B（インフラ11種 ＋ 道路車両10種 ＋ 船舶8種 ＋ 歩行者6種 ＋ citycars 4種 ＝ 計39種、`pack=feudal`）** の歴史考証・三面図/参照図版・Blender モデリング寸法および Simutrans パラメータ設計書です。
>
> **新規貨物の追加はなし**（既存の `JP_Historical_Goods.pak` 全25貨物〔`catg=1` 混載23品目 ＋ `catg=2` ばら積み鉱石/原石2品目〕＋ `Passagiere` ＋ `Post` に完全対応します）。

---

## 1. 三面図・参照シート一覧（テキストなし・歴史考証準拠）

4つの専門ジャンルに分けて、江戸期以前（14世紀南北朝時代）の木造船・陸運・街路建築・人物衣装に厳密準拠した 3面図（側面・正面・平面）＋ 3/4 アイソメ図を生成・検収済みです。

1. **陸上車両 3面図（大津馬借・京の車借大荷車・板輿/塗輿・ばさら騎馬武士＆早馬）**  
   - 保存パス: [nanbokucho_pB_01_road_vehicles.jpg](./images/nanbokucho_pB_01_road_vehicles.jpg)  
   - 原版パス: [nanbokucho_transport_reference_v3_1796493264253.jpg](file:///C:/Users/physt/.gemini/antigravity/brain/620349ba-b417-449e-b7d2-e77a959e0f8b/nanbokucho_transport_reference_v3_1796493264253.jpg)
2. **外洋・湖上船舶 3面図（天龍寺船・琵琶湖丸子船の祖）**  
   - 保存パス: [nanbokucho_pB_02_ocean_lake_ships.jpg](./images/nanbokucho_pB_02_ocean_lake_ships.jpg)  
   - 原版パス: [nanbokucho_ships_orthographic_sheet_1796493205060.jpg](file:///C:/Users/physt/.gemini/antigravity/brain/620349ba-b417-449e-b7d2-e77a959e0f8b/nanbokucho_ships_orthographic_sheet_1796493205060.jpg)
3. **河川・快速軍船 3面図（淀川過書船〔貨物・屋形〕・瀬戸内水軍 小早）**  
   - 保存パス: [nanbokucho_pB_03_river_fast_ships.jpg](./images/nanbokucho_pB_03_river_fast_ships.jpg)  
   - 原版パス: [nanbokucho_vessels_sheet_v2_1796493226011.jpg](file:///C:/Users/physt/.gemini/antigravity/brain/620349ba-b417-449e-b7d2-e77a959e0f8b/nanbokucho_vessels_sheet_v2_1796493226011.jpg)
4. **インフラ 6種 ＆ 南北朝人物 6種 アイソメ参照シート**  
   - 保存パス: [nanbokucho_pB_04_infra_figures.jpg](./images/nanbokucho_pB_04_infra_figures.jpg)  
   - 原版パス: [nanbokucho_reference_sheet_notext_1796493223583.jpg](file:///C:/Users/physt/.gemini/antigravity/brain/620349ba-b417-449e-b7d2-e77a959e0f8b/nanbokucho_reference_sheet_notext_1796493223583.jpg)

---

## 2. 歴史考証：南北朝期の物流・水運・関所・都市風俗と年代接続

### 既存パックからの時代接続ポイント
| 既存アセットの引退時期 | 南北朝 Phase B での後継アセット | ゲーム上の意義 |
| :--- | :--- | :--- |
| **`1350〜1400年`**: 平安歩行者 6種 / 平安市内車輌 4種 / 奈良荷牛車・網代車・檳榔毛車 | **南北朝歩行者 6種**・**南北朝 citycars 4種** | 京町家クラスター (`clusters=1`) の街路をばさら武士・京町衆・馬借・板輿が往来 |
| **`1400〜1450年`**: 平安和船・日宋貿易船・**平安屋形川船（旅客）**・平安早馬 | **淀川過書船（屋形旅客）**・**天龍寺船（3種）**・**丸子船の祖**・**瀬戸内水軍小早**・**早馬急使** | Feudal パックで欠落していた「中世後半の河川旅客船」と高速内海急使を確立 |
| **`1336〜1680年`**: 鎌倉馬借 (`13km/h`, 4/8頭)・車借 (`9km/h`, 28t) | **大津・坂本馬借大隊 (`14km/h`, 6/10頭)**・**京の車借大荷車 (`10km/h`, 34t)**・**ばさら騎馬武士団 (`19km/h`)** | 鎌倉期より輸送容量と速度を一段引き上げた中世盛期陸上輸送網 |

### 建築・船体における時代考証上の注意点（江戸期との差別化）
- **五条大橋（中世木造擬宝珠大橋）**: 江戸期の石橋脚・洋風要素ではなく、河川に木製橋脚を打ち込んだ素木造・銅製擬宝珠高欄（`Gojo_Ohashi` / `Uji_Bashi` 様式）とする。
- **関所と河関 (`Sekisho` & `Kawaseki`)**: 南北朝〜室町期は幕府・寺社・公家による**関銭徴収**が急増した時代。陸の関所（木柵・逆茂木・板葺番屋門）だけでなく、シリーズ初の **水上関所・河関（淀関／兵庫北関型）** として水面に張り出した杭上番屋＋水上丸太繋留浮標（boom）を実装する。
- **天龍寺船（1341年〜）**: 弁才船（江戸千石船）の1枚白木綿帆ではなく、宋・元船技術を融合した二本マスト＋竹骨入り**網代帆（あじろほ）**、高い船首・船尾楼、船尾中央舵を備えた唐船ハイブリッド型構造船。
- **琵琶湖・丸子船の祖**: 両舷水線上に丸太を半裁して張り付けた**「おもき（重木・浮木）」**が最大の識別特徴。単檣の角型藁筵帆と船尾の苫葺小屋を持つ。
- **淀川過書船・小早**: 過書船は浅喫水・長い船首みよしと幅広い舷側歩み板（篙さし用）を備え、旅客型は竹簀垂れの長い**苫葺屋形**と艪を載せる。小早は細身の高速船体に暗色木製の**楯板（たていた）**・6対の櫓・家紋旗指物を備える。

---

## 3. Phase B アセット一覧・Blender 造形寸法 ＆ パラメータ設計（計 35 種）

### B-1. 交通インフラ・停留所・車庫・標識（11 種 / `pack=feudal`）

#### (a) 道路 (`ways`)・橋梁 (`bridges`)・標識 (`signals`)
| 種別 | アドオンID (`name`) | 日本語 / 英語名称 | 期間 | `topspeed` | `max_weight` | 主要仕様・コスト |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| `way` | `Nanbokucho_Muromachi_Oji` | 京の室町大路・石敷側溝街路<br>`Nanbokucho Muromachi Oji Stone-Curbed Avenue` | `1338..1650` | `48` | `40` | `cost=3800`, `maint=54`, `wear=550000`。花崗岩砂利敷＋両側切石溝＋小段縁石（街路樹なし・町家連檐に干渉しない） |
| `bridge` | `Nanbokucho_Gojo_Bridge` | 五条大橋型・中世木造擬宝珠大橋<br>`Nanbokucho Gojo Timber Giboshi Bridge` | `1338..1680` | `45` | `45` | `max_length=20`, `max_height=4`, `pillar_dist=2`, `cost=12500`, `maint=195`。反り木桁＋木橋脚＋青銅擬宝珠高欄 |
| `roadsign` | `Nanbokucho_Sekisho_Choose_Sign` | 関所の制札・往来振分高札<br>`Nanbokucho Sekisho Wooden Kousatsu Signpost` | `1336..1650` | — | — | `free_route=1`, `single_way=0`, `offset_left=10`, `cost=700`, `maint=6`。板屋根付き高札場標識 |

#### (b) 停留所・港湾 (`stations`)・車庫 (`depots`)
| 種別 | アドオンID (`name`) | 日本語 / 英語名称 | 期間 | `waytype` / `type` | `lv` / `cap` | 特徴・造形（参照シート #4 準拠） |
| :--- | :--- | :--- | :---: | :---: | :---: | :--- |
| `stop` | `Nanbokucho_Sekisho_Stop` | 南北朝の街道関所・板葺関門<br>`Nanbokucho Roadside Sekisho Gate` | `1336..1650` | `road` / `stop` (`all`, `needs_ground=1`) | `lv=7`, `cap=88` | 通過型冠木〜櫓門関所・木柵・逆茂木・小番屋（`cost=13500`, `maint=42`, `dims=1,1,16`） |
| `stop` | `Nanbokucho_Kawaseki_Water_Stop` | 淀関・河関（水上関所番屋）<br>`Nanbokucho Kawaseki River Toll Barrier` | `1340..1650` | `water` / `stop` (`all`, `needs_ground=0`) | `lv=7`, `cap=88` | **シリーズ初の水上通過関所**：杭上板葺番屋＋張り出し見張り縁＋丸太繋留浮標（`cost=15000`, `maint=46`, `dims=1,1,16`） |
| `stop` | `Nanbokucho_Bashaku_Kaisho_Stop` | 大津馬借会所・問屋宿駅（斜め・坂対応）<br>`Nanbokucho Otsu Bashaku Post Station` | `1338..1680` | `road` / `stop` (`all`, `needs_ground=1`) | `lv=9`, `cap=120` | 茅葺会所・荷鞍掛け・水桶・馬繋ぎ柵・土倉小蔵（`cost=18500`, `maint=58`, `112`スプライト OTRP形式） |
| `stop` | `Nanbokucho_Kashobune_Kashi_Stop` | 淀津・大津 過書船河岸（斜め対応）<br>`Nanbokucho Kashobune Timber River Wharf` | `1340..1680` | `water` / `stop` (`all`, `needs_ground=1`) | `lv=8`, `cap=112` | 石積護岸＋木造階段船着場・苫掛け米俵集積・繋船杭（`cost=16500`, `maint=50`, `48`スプライト） |
| `harbour` | `Nanbokucho_Hyogo_Harbour` | 兵庫津型・中世切石廻船港湾（桟橋付）<br>`Nanbokucho Hyogo-no-Tsu Stone Harbour (Pier)` | `1340..1680` | `water` / `harbour` (`all`, `needs_ground=0`) | `lv=10`, `cap=152` | **3本セット①（桟橋付き）**：切石護岸岸壁＋石積階段＋水上木造荷揚桟橋・滑車起重機・常夜灯・交易荷物（`cost=34000`, `maint=85`, `dims=1,2,4`） |
| `harbour` | `Nanbokucho_Hyogo_Quay_Slope` | 兵庫津型・切石岸壁（護岸）<br>`Nanbokucho Hyogo-no-Tsu Stone Quay Slope` | `1340..1680` | `water` / `harbour` (`all`, `needs_ground=0`) | `lv=5`, `cap=56` | **3本セット②（岸壁）**：桟橋・建物なしの切石護岸スロープ。`Hyogo_Harbour` と高さ `z=0.40825` でシームレス接続（`cost=9500`, `maint=24`, `dims=1,1,4`） |
| `extension` | `Nanbokucho_Hyogo_Harbour_Ext` | 兵庫津・問丸土倉と荷揚場（港湾拡張）<br>`Nanbokucho Hyogo Toimaru Warehouse (Harbour Ext)` | `1340..1680` | `water` / `extension` (`all`, `needs_ground=1`) | `lv=7`, `cap=112` | **3本セット③（港湾用の建物）**：海岸裏手・岸壁背後に配置する問丸白壁土倉・藍暖簾番屋・米俵＆酒甕荷捌き場（`cost=16000`, `maint=42`, `dims=1,1,4`） |
| `depot` | `Nanbokucho_Toimaru_Depot` | 京の車借牛宿・大問屋車庫<br>`Nanbokucho Kyoto Toimaru & Shashaku Depot` | `1338..1680` | `road` / `depot` (`all`, `needs_ground=1`) | `lv=6`, `cap=0` | 石置板葺の大屋根車庫・牛舎・荷車修繕台・荷鞍棚（`cost=140000`, `maint=54`, `dims=1,1,4`） |

---

### B-2. 道路車両（10 種 / 8方向×貨物別荷姿対応 / `pack=feudal`）
Blender 基準寸法: `Pak128` 1タイル幅 = `2.0 BU`。馬借1頭あたり全長約 `0.58 BU`・肩高約 `0.38 BU`、車借荷車全長約 `1.45 BU`、板輿全長約 `1.05 BU`。車両長 `length`（Simutrans 内部16進数基準：半タイル≈8）も鎌倉基準に整合させます。
※ **車借の牽引牛について**: 新規牛車両は作成せず、既存の **`Kamakura_Shashaku_Ox`** をそのまま牽引機として再利用します（Batch B-2 で `retire_year=1680` へ延長し、`constraint_prev`/`constraint_next` に `Nanbokucho_Shashaku_Cart_Cargo`, `Nanbokucho_Shashaku_Cart_Bulk` を追記接続）。

| アドオンID (`name`) | 日本語 / 英語名称 | 期間 | `freight` | `payload` | `speed` | `power` | `weight` | `cost` | `run` | `length` | 参照シート #1 準拠の3D造形特徴 |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `Nanbokucho_Bashaku_6_Cargo` | 大津・坂本馬借隊（混載・6頭）<br>`Nanbokucho Otsu Bashaku Packhorses (6, Cargo)` | `1338..1680` | `rice` (`catg=1`) | `24` | `14` | `20` | `1` | `102000` | `30` | `10` | 焦茶の日本在来馬6頭＋荷鞍＋米俵/酒樽/反物荷姿＋菅笠馬借（全23品目 `catg=1` に応じて積荷造形切替） |
| `Nanbokucho_Bashaku_10_Cargo` | 大津・坂本馬借大隊（混載・10頭）<br>`Nanbokucho Otsu Bashaku Packhorses (10, Cargo)` | `1338..1680` | `rice` (`catg=1`) | `40` | `14` | `32` | `2` | `164000` | `47` | `15` | 馬借大隊10頭（前後2列/千鳥配置）＋荷鞍積荷＋先導/殿の馬借2名 |
| `Nanbokucho_Bashaku_6_Bulk` | 大津・坂本馬借隊（ばら積み・6頭）<br>`Nanbokucho Otsu Bashaku Bulk Horses (6, Ore)` | `1338..1680` | `copper_ore` (`catg=2`) | `24` | `13` | `22` | `1` | `108000` | `32` | `10` | 鉱石・原石用竹籠（もっこ/負籠）装備の6頭駄馬隊 |
| `Nanbokucho_Bashaku_10_Bulk` | 大津・坂本馬借大隊（ばら積み・10頭）<br>`Nanbokucho Otsu Bashaku Bulk Horses (10, Ore)` | `1338..1680` | `copper_ore` (`catg=2`) | `40` | `13` | `34` | `2` | `172000` | `50` | `15` | 鉱石・原石用竹籠装備の10頭駄馬大隊 |
| `Nanbokucho_Shashaku_Cart_Cargo` | 京の車借・大荷車（混載）<br>`Nanbokucho Shashaku Heavy Cart (Cargo)` | `1338..1680` | `rice` (`catg=1`) | `34` | `10` | `0` | `1` | `52000` | `12` | `5` | 12本スポーク大車輪＋縦柵高囲い荷台＋全23 `catg=1` 積荷変化（牽引: `Kamakura_Shashaku_Ox`） |
| `Nanbokucho_Shashaku_Cart_Bulk` | 京の車借・鉱石大荷車（ばら積み）<br>`Nanbokucho Shashaku Heavy Bulk Cart (Ore)` | `1338..1680` | `copper_ore` (`catg=2`) | `34` | `10` | `0` | `1` | `52000` | `12` | `5` | 鉱石・原石・砕石を山積みした無蓋大荷車（牽引: `Kamakura_Shashaku_Ox`） |
| `Nanbokucho_Itagoshi_Pax` | 南北朝の板輿・塗輿行列（旅客）<br>`Nanbokucho Itagoshi & Nurigoshi Palanquins` | `1336..1620` | `Passagiere` | `22` | `9` | `10` | `1` | `66000` | `19` | `10` | 黒漆塗板壁＋反り檜皮屋根＋金御簾＋白水干・烏帽子輿丁4組（2輿編成） |
| `Nanbokucho_Basara_Kiba_4_Pax` | ばさら騎馬武士団（4騎・旅客）<br>`Nanbokucho Basara Samurai Squadron (4, Pax)` | `1340..1580` | `Passagiere` | `24` | `19` | `22` | `1` | `112000` | `34` | `10` | 緋・金錦袖＋鍬形兜＋薙刀・赤馬衣の派手な4騎隊列 |
| `Nanbokucho_Basara_Kiba_8_Pax` | ばさら騎馬武士団（8騎大隊・旅客）<br>`Nanbokucho Basara Samurai Squadron (8, Pax)` | `1340..1580` | `Passagiere` | `44` | `19` | `40` | `2` | `204000` | `60` | `16` | 南北朝大名行軍・護衛用の絢爛たる8騎大隊 |
| `Nanbokucho_Hayama_4_Post` | 南北朝・幕府早馬急使（4騎・書状逓送）<br>`Nanbokucho Muromachi Express Riders (4, Mail)` | `1338..1650` | `Post` | `32` | `30` | `26` | `1` | `142000` | `44` | `10` | 黒漆文箱（ふばこ）背負い、軽装狩衣・折烏帽子で疾走する最速急使4騎 |

*(※ 新規道路車両アセット数は **10 種**。車借牛は既存 `Kamakura_Shashaku_Ox` をそのまま再利用し、連結対応のみ拡張します)*

---

### B-3. 船舶（8 隻 / 8方向×貨物別荷姿対応 / `pack=feudal`）
Blender 基準寸法（`1 tile = 2.0 BU`）:
- `Tenryuji-bune`: 全長 `L=1.82 BU`, 全幅 `B=0.56 BU`, 帆頂 `Z=1.38 BU`（水線上に堂々と映える唐船シルエット）
- `Marukobune Proto`: 全長 `L=1.42 BU`, 全幅 `B=0.46 BU`（`おもき`込み）, 帆頂 `Z=1.08 BU`
- `Kashobune`: 全長 `L=1.26 BU`, 全幅 `B=0.36 BU`, 屋形高さ `Z=0.44 BU`
- `Suigun Kobaya`: 全長 `L=1.30 BU`, 全幅 `B=0.32 BU`（櫓含め `0.78 BU`）, 旗頂 `Z=0.72 BU`

| アドオンID (`name`) | 日本語 / 英語名称 | 期間 | `freight` | `payload` | `speed` | `power` | `weight` | `cost` | `run` | `length` | 参照シート #2/#3 準拠の3D造形特徴 |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `Nanbokucho_Tenryuji_Ship_Cargo` | 天龍寺船（元交易大型唐船・混載）<br>`Nanbokucho Tenryuji-bune Trade Ship (Cargo)` | `1341..1650` | `rice` (`catg=1`) | `160` | `19` | `48` | `28` | `2500000` | `310` | `16` | 二檣竹骨網代帆（茶褐色）・高船尾楼・中央大舵・全23貨物荷姿対応 |
| `Nanbokucho_Tenryuji_Ship_Bulk` | 天龍寺船（鉱石・石材廻船）<br>`Nanbokucho Tenryuji-bune Bulk Carrier` | `1341..1650` | `copper_ore` (`catg=2`) | `150` | `18` | `48` | `28` | `2400000` | `300` | `16` | 原石・銅鉱石山積み甲板ハッチ＋二檣網代帆 |
| `Nanbokucho_Tenryuji_Ship_Pax` | 天龍寺船（渡唐使節・旅客）<br>`Nanbokucho Tenryuji-bune Envoy Vessel (Pax)` | `1341..1650` | `Passagiere` | `130` | `20` | `48` | `26` | `2350000` | `290` | `16` | 船尾大型格子窓楼閣＋朱・白幕張り渡海僧侶/使節船 |
| `Nanbokucho_Marukobune_Proto_Cargo` | 琵琶湖・丸子船の祖（おもき廻船・混載）<br>`Nanbokucho Lake Biwa Proto-Marukobune (Cargo)` | `1350..1700` | `rice` (`catg=1`) | `80` | `18` | `28` | `12` | `1020000` | `138` | `14` | **両舷半丸太「おもき」**＋角型先端みよし＋単檣四角筵帆＋苫葺船尾小屋 |
| `Nanbokucho_Marukobune_Proto_Bulk` | 琵琶湖・丸子船の祖（ばら積み）<br>`Nanbokucho Lake Biwa Proto-Marukobune (Bulk)` | `1350..1700` | `copper_ore` (`catg=2`) | `76` | `17` | `28` | `12` | `990000` | `134` | `14` | 船倉山積み石材・鉱石＋両舷おもき丸太構造 |
| `Nanbokucho_Kashobune_Cargo` | 淀川過書船（河川特権貨物船）<br>`Nanbokucho Yodogawa Kashobune River Barge (Cargo)` | `1340..1700` | `rice` (`catg=1`) | `48` | `14` | `18` | `4` | `340000` | `58` | `12` | 浅喫水長胴・鉄帯みよし＋船尾艪＋苫掛け米俵・酒樽 |
| `Nanbokucho_Kashobune_Pax` | 淀川過書船（屋形旅客船）<br>`Nanbokucho Yodogawa Kashobune Yakata (Pax)` | `1340..1700` | `Passagiere` | `40` | `15` | `18` | `4` | `360000` | `60` | `12` | 細長い**苫葺屋根＋竹御簾の屋形客室**＋船尾艪漕ぎ船頭 |
| `Nanbokucho_Suigun_Kobaya_Post` | 瀬戸内水軍・小早（高速急使船）<br>`Nanbokucho Setouchi Suigun Kobaya (Fast Mail)` | `1336..1650` | `Post` | `38` | `23` | `28` | `4` | `620000` | `90` | `12` | 細身高速船体＋暗木製**楯板**＋6対櫓＋小筵帆＋船尾旗指物2旒 |

*(※ 河川貨物・旅客・高速書状・大型貿易船・湖水船を網羅した計 **8 隻構成**)*

---

### B-4. 歩行者（6 種）・市内自動車両 `citycars`（4 種） / `pack=feudal`
身長基準: 鎌倉歩行者と同じ約 `0.26–0.30 BU`（視認性確保のデフォルメ建築比）とし、足元影ディスクなし（純粋α透過）＋8方向描画。

#### 歩行者 (`pedestrians` — `1336..1650`, `pack=feudal`)
| アドオンID (`name`) | 日本語 / 英語名称 | `distributionweight` | 参照シート #4 準拠の衣装・小道具 |
| :--- | :--- | :---: | :--- |
| `Nanbokucho_Ped_Basara_Samurai` | ばさら武士（派手直垂・太刀）<br>`Nanbokucho Basara Samurai` | `18` | 錦袖の派手な鎧直垂/胴丸＋金鍬形兜/打刀 |
| `Nanbokucho_Ped_Akuto_Warrior` | 悪党武士（腹巻・長薙刀）<br>`Nanbokucho Akuto Rebel Warrior` | `16` | 黒腹巻・白鉢巻・長い反り刃の薙刀を携行 |
| `Nanbokucho_Ped_Kyo_Machishu` | 京町衆（紺小袖・立烏帽子）<br>`Nanbokucho Kyoto Machishu Merchant` | `30` | 濃紺小袖＋腰巾着＋黒塗烏帽子 |
| `Nanbokucho_Ped_Kyo_Townswoman` | 京町女（被衣・小袖）<br>`Nanbokucho Kyoto Townswoman` | `26` | 茜〜朱色の小袖に白い薄衣「被衣（かつぎ）」を被る |
| `Nanbokucho_Ped_Renga_Sarugaku` | 連歌師・猿楽師（水干・中啓扇）<br>`Nanbokucho Renga Poet & Sarugaku Performer` | `14` | 文様入り素襖/水干に開き金扇を手にした芸人/文化人 |
| `Nanbokucho_Ped_Bashaku_Porter` | 馬借仲仕（菅笠・天秤荷）<br>`Nanbokucho Bashaku Porter (Kasa & Pole)` | `28` | 円錐菅笠＋麻単衣＋竹籠を吊るした天秤棒 |

#### 市内自動車両 (`citycars` — `1336..1620`, `pack=feudal`)
| アドオンID (`name`) | 日本語 / 英語名称 | `speed` | `distributionweight` | 造形ベース |
| :--- | :--- | :---: | :---: | :--- |
| `Nanbokucho_Citycar_Bashaku` | 南北朝の馬借荷駄馬（市内通行）<br>`Nanbokucho Bashaku Packhorse` | `14` | `38` | 単騎の在来駄馬（米俵・酒樽＋馬借先導） |
| `Nanbokucho_Citycar_Shashaku_Cart` | 京の車借大荷車（市内通行）<br>`Nanbokucho Shashaku Freight Oxcart` | `10` | `32` | 黒牛＋積荷満載の2輪大荷車 |
| `Nanbokucho_Citycar_Itagoshi` | 南北朝の板輿・塗輿（市内通行）<br>`Nanbokucho Itagoshi Palanquin` | `9` | `18` | 黒漆塗板輿＋白水干輿丁2名 |
| `Nanbokucho_Citycar_Basara_Kiba` | ばさら騎馬武士（市内通行）<br>`Nanbokucho Basara Mounted Samurai` | `19` | `24` | 錦直垂・鍬形兜・赤馬衣の騎馬武士単騎 |

---

## 4. Phase B 推奨制作バッチ順（計 39 アセット）

承認いただき次第、鎌倉時代 Phase B と同じ実務フローで以下の 4 バッチに分割して制作・レンダリング・検査を進めます：
1. **Batch B-1（インフラ 11 種）**: `Nanbokucho_Muromachi_Oji`・`Nanbokucho_Gojo_Bridge`・`Nanbokucho_Sekisho_Choose_Sign`・`Nanbokucho_Sekisho_Stop`・`Nanbokucho_Kawaseki_Water_Stop`・`Nanbokucho_Bashaku_Kaisho_Stop`・`Nanbokucho_Kashobune_Kashi_Stop`・`Nanbokucho_Hyogo_Harbour`（桟橋付）・`Nanbokucho_Hyogo_Quay_Slope`（岸壁）・`Nanbokucho_Hyogo_Harbour_Ext`（港湾用建物）・`Nanbokucho_Toimaru_Depot`
2. **Batch B-2（道路車両 10 種 ＋ `Kamakura_Shashaku_Ox` 連結更新）**: 馬借4種・車借大荷車2種（`Kamakura_Shashaku_Ox` 再利用）・板輿1種・ばさら騎馬2種・早馬1種（25貨物対応積荷バリアント含む）
3. **Batch B-3（船舶 8 種）**: 天龍寺船3種・丸子船の祖2種・淀川過書船2種・瀬戸内水軍小早1
4. **Batch B-4（歩行者 6 種 ＋ citycars 4 種）**: 南北朝人物6体＋市内車輌4種、`JP_Historical_Feudal.pak` 完全ビルド＆検証
