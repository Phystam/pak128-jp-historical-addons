# 南北朝時代（1333–1392年）ランドマーク `cur` 建築調査 ＆ 三面図リファレンス（Phase C 設計書）

> [!NOTE]
> 本資料は、実装済みの **Phase A（23棟）**・**Phase D（5工場＋16フィールド）**・**Phase B（交通全39種）** に続く、南北朝時代最終フェーズ **Phase C（ランドマーク `cur` 全 6 種：`buildings/cur/78..83_*`、`pack=feudal`）** の歴史考証・三面図/アイソメ参照図版・Blender モデリング計画および Simutrans パラメータ設計書です。
>
> **新規専用テクスチャ追加は不要**（`Texture/` に整備済みの漆喰・杮葺・石置板葺・本瓦・白川砂・杉苔・景石・草地・京都砂利・各種木部テクスチャおよび `tree_lib.py` 5季節樹木群を活用します）。

---

## 1. 三面図・アイソメ建築リファレンスシート（テキストなし・歴史考証準拠）

全 6 モニュメントを 3 枚の建築三面図（正面・側面・平面）＋ 3/4 アイソメ図シートへ整理・検証済みです（すべて江戸期以降の石垣・天守等を排した 14 世紀南北朝様式準拠）。

1. **京都室町幕府・禅宗名刹（室町殿 花の御所 ／ 天龍寺 大方丈と曹源池庭園）**  
   - 保存パス: [nanbokucho_pC_01_palace_zen.jpg](./images/nanbokucho_pC_01_palace_zen.jpg)  
   - 原版パス: [nanbokucho_kyoto_architectural_sheet_1796533471397.jpg](file:///C:/Users/physt/.gemini/antigravity/brain/620349ba-b417-449e-b7d2-e77a959e0f8b/nanbokucho_kyoto_architectural_sheet_1796533471397.jpg)
2. **南朝行宮・折衷様寺院（吉野行宮 吉水院書院 ／ 観心寺金堂）**  
   - 保存パス: [nanbokucho_pC_02_yoshino_kanshinji.jpg](./images/nanbokucho_pC_02_yoshino_kanshinji.jpg)  
   - 原版パス: [nanbokucho_architectural_reference_sheet_v2_1796533588135.jpg](file:///C:/Users/physt/.gemini/antigravity/brain/620349ba-b417-449e-b7d2-e77a959e0f8b/nanbokucho_architectural_reference_sheet_v2_1796533588135.jpg)
3. **山城・郷村鎮守（要害山城 千早城型 ／ 惣村の鎮守社と宮座）**  
   - 保存パス: [nanbokucho_pC_03_chihaya_soson.jpg](./images/nanbokucho_pC_03_chihaya_soson.jpg)  
   - 原版パス: [nanbokucho_chihaya_soson_sheet_v2_1796533501285.jpg](file:///C:/Users/physt/.gemini/antigravity/brain/620349ba-b417-449e-b7d2-e77a959e0f8b/nanbokucho_chihaya_soson_sheet_v2_1796533501285.jpg)

![京都・室町殿 花の御所 ＆ 天龍寺曹源池庭園 リファレンス](./images/nanbokucho_pC_01_palace_zen.jpg)

![吉野行宮 吉水院書院（懸造り） ＆ 観心寺金堂（折衷様） リファレンス](./images/nanbokucho_pC_02_yoshino_kanshinji.jpg)

![要害山城 千早城型 ＆ 惣村の鎮守社と宮座（環濠なし） リファレンス](./images/nanbokucho_pC_03_chihaya_soson.jpg)

---

## 2. 歴史・建築考証と既存鎌倉アセットからの差別化ポイント

1. **`Nanbokucho_Hana_no_Gosho`（室町殿・花の御所、`3×2`, `1378..1573`）**
   - 足利義満が京都室町通に造営（1378年）。儀礼の場である檜皮葺「主殿・寝殿」と、連歌・茶湯・唐物鑑賞に用いた水辺の「会所」を渡廊で結び、鴨川から引き込んだ広大なひょうたん型池泉庭園を備える「寝殿造 → 主殿造／初期書院造」過渡期の最高峰。
   - **造形重点**: 白壁築地塀（山形本瓦笠木）＋ **正面左側（`-Y` 西寄り）に配置した檜皮葺唐門** と南庭白砂前庭（参照図では右側寄りに描かれた入口を、池と干渉しない左側前庭側へ修正配置）、高床縁側＋深緑御簾を垂らした主殿、渡廊・水辺会所、自然なひょうたん型池泉、滑らかな曲面木製朱欄干太鼓橋、四季の花木（春＝桜満開・秋＝楓紅葉・冬＝雪）。
   - ※ Phase A の `Nanbokucho_Muromachi_Mandokoro`（`tow` 政庁・`2×2`）が幕府実務役所であるのに対し、こちらは庭園・会所を含む `3×2` 将軍御所ランドマーク。

2. **`Nanbokucho_Tenryuji_Sogenchi`（天龍寺・大方丈と曹源池庭園、`3×2`, `1339..1868`）**
   - 夢窓疎石作庭による日本初の史跡・特別名勝。亀山・嵐山を借景とする池泉回遊式庭園で、方丈の広縁から座視鑑賞する構成が特徴。
   - **造形重点**: 既存 `Kamakura_Zen_Hojo_Garden`（枯山水・`2×2`）に対し、こちらは本瓦葺大屋根・広縁・白障子の「大方丈」＋白砂州浜＋**縦長荒々しい枯滝石組「龍門瀑」＋中央「鯉魚石」＋日本庭園最古級の「三連自然石石橋」**を `3×2` でダイナミックに再現（※参照図では水滝描画を含むが、3Dモデルでは史実の枯滝表現に準拠）。

3. **`Nanbokucho_Yoshino_Angu`（吉野行宮・吉水院書院、`2×2`, `1336..1600`）**
   - 後醍醐天皇が1336年に行宮と定めた南朝の象徴であり、現存最古の「初期書院造」遺構。吉野山の急斜面に建てられた**懸造り（舞台造）**が特徴。
   - **造形重点**: 高低差を持つ緑の山腹斜面に組み上げた**高床木組貫構造（懸造りの柱＋交差斜材）**、檜皮葺入母屋・遣戸白障子・蔀戸・山門（冠木門）、そして吉野山を彩る満開の山桜（春＝桜満開／夏＝若葉・深緑／秋＝紅葉／冬＝雪）。

4. **`Nanbokucho_Kanshinji_Kondo`（観心寺金堂型・折衷様大仏堂、`2×2`, `1340..1868`）**
   - 和様を基調に大仏様（双斗中備・礎盤付向拝柱・貫）と禅宗様（桟唐戸・海老虹梁）を高度に融合させた「折衷様」の完成形（楠木正成ゆかりの七間四方密教本堂）。
   - **造形重点**: 既存 `Kamakura_Zen_Butsuden`（純禅宗様・急反り屋根・裳階＋詰組＋火頭窓）と明確に対比させるため、堂々たる切石基壇上の七間四方平面に **和様基調の緩やかな本瓦入母屋大屋根＋正面3間吹き放ちの重厚な向拝（礎盤付4柱）＋桟唐戸と連子窓の並び＋木階・青銅常香炉・石灯籠** を造形。

5. **`Nanbokucho_Chihaya_Yamajiro`（要害山城・千早城型、`2×2`, `1333..1573`）**
   - 楠木正成が千早城の戦いで幕府軍を釘付けにした中世純粋連郭式山城（**切石・野面積み石垣や白壁天守は一切用いない**純土塁＋木造要害）。
   - **既存 `Kamakura_Early_Yamajiro` との差別化**: 既存の `73_kamakura_early_yamajiro` が「斜路スロープで登る単一主郭＋小出丸」であったのに対し、`Nanbokucho_Chihaya_Yamajiro` は **深いV字空堀切（堀切）で隔てた連郭2主郭＋細い渡し木橋・懸崖切岸の逆茂木列・崖外へ張り出した「石落とし／大木落とし懸崖棚」・二層井楼物見櫓・草葺/板葺陣小屋群** により、『太平記』の籠城戦を象徴する険峻な山城に差別化する。

6. **`Nanbokucho_Soson_Shrine`（惣村の鎮守社、`1×1`, `1340..1650`）**
   - 惣村の精神的結合の中心となった村落鎮守社殿。
   - **【レビュー反映方針】`1×1` 単一社殿＋鎮守の杜構成（環濠・池・手前拝殿なし）**: 参照シートの過度な手前建物・不可解な橋と池の矛盾・複雑化した屋根を廃し、**`1×1` マスの中にすっきり収まる単一の檜皮葺流造本殿（反り檜皮屋根・千木・鰹木・朱塗柱と高欄）＋明神鳥居・石灯籠・背後を包む杉/広葉樹の鎮守の杜** に絞って端正に造形する。

---

## 3. Simutrans パラメータ ＆ バッチ設計（`buildings/cur/78..83_*`, `pack=feudal`）

参照元: `buildings/parameters.xlsx`（全17列・行番号 `199..204` へ登録、`needs_ground=1`、`pack='feudal'`、`Chance` は他年代 `cur` とバランス調整）。

| # | バッチ | アドオンID (`name`) / ディレクトリ | 日本語 / 英語名称 | サイズ (`dims`) | 期間 | `lv` | `bt` | `ch` | 四季・造形ハイライト |
| :-: | :-: | :--- | :--- | :---: | :---: | :-: | :-: | :-: | :--- |
| 1 | **C-1** | `Nanbokucho_Hana_no_Gosho`<br>`buildings/cur/78_nanbokucho_hana_no_gosho` | 室町殿・花の御所（足利義満邸と池泉庭園）<br>`Nanbokucho Muromachi-dono Palace (Hana no Gosho)` | `3×2` | `1378..1573` | `32` | `35000` | `5` | 築地塀・唐門・主殿・渡廊・会所・ひょうたん池・朱太鼓橋・四季桜楓 |
| 2 | **C-1** | `Nanbokucho_Tenryuji_Sogenchi`<br>`buildings/cur/79_nanbokucho_tenryuji_sogenchi` | 天龍寺・大方丈と曹源池庭園<br>`Nanbokucho Tenryuji Dai-Hojo & Sogenchi Garden` | `3×2` | `1339..1868` | `24` | `6000` | `18` | 素木大方丈・州浜白砂・曹源池・龍門瀑（枯滝石組）・三連自然石石橋・松楓 |
| 3 | **C-2** | `Nanbokucho_Yoshino_Angu`<br>`buildings/cur/80_nanbokucho_yoshino_angu` | 吉野行宮・吉水院書院（懸造り）<br>`Nanbokucho Yoshino Angu (Yoshimizu-in Shoin)` | `2×2` | `1336..1600` | `18` | `15000` | `12` | 山腹傾斜ベース＋懸造り高床木組架構・初期書院造・冠木門・吉野山桜 |
| 4 | **C-2** | `Nanbokucho_Kanshinji_Kondo`<br>`buildings/cur/81_nanbokucho_kanshinji_kondo` | 観心寺金堂型・折衷様大仏堂<br>`Nanbokucho Kanshinji Kondo Setchuyo Temple` | `2×2` | `1340..1868` | `20` | `5000` | `22` | 7間四方和様基調・3間向拝（礎盤付）・桟唐戸＆連子窓・常香炉・檜杉 |
| 5 | **C-3** | `Nanbokucho_Chihaya_Yamajiro`<br>`buildings/cur/82_nanbokucho_chihaya_yamajiro` | 要害山城・千早城型（連郭・堀切・石垣なし）<br>`Nanbokucho Chihaya-jo Mountain Fortress` | `2×2` | `1333..1573` | `14` | `3200` | `25` | 連郭2主郭・V字堀切＋木橋・懸崖石落とし棚・逆茂木・木柵・二層井楼櫓・旗 |
| 6 | **C-3** | `Nanbokucho_Soson_Shrine`<br>`buildings/cur/83_nanbokucho_soson_shrine` | 惣村の鎮守社（鎮守の杜・流造本殿 1x1）<br>`Nanbokucho Soson Village Shrine (1x1)` | `1×1` | `1340..1650` | `8` | `1800` | `40` | `1×1` に収まる流造本殿・千木/鰹木・朱塗高欄・明神鳥居・石灯籠・背後の鎮守杉木立 |

※ 需要設定（`Kamakura_Okura_Gosho` / `Kamakura_Zen_Butsuden` / `Kamakura_Early_Yamajiro` 等に準拠）：
- `Hana_no_Gosho`: `pax=48, emp=32, mail=14` / `Tenryuji_Sogenchi`: `pax=36, emp=22, mail=10`
- `Yoshino_Angu`: `pax=28, emp=18, mail=8` / `Kanshinji_Kondo`: `pax=32, emp=18, mail=8`
- `Chihaya_Yamajiro`: `pax=18, emp=14, mail=6` / `Soson_Shrine`: `pax=12, emp=4, mail=2`

---

## 4. Blender モデリング・テクスチャ ＆ 実装バッチ計画

### 使用アセット・テクスチャ（すべて既存高品質テクスチャを再利用）
- **漆喰・壁面・格子**: `machiya_doso_plaster.png`（築地塀・土倉系白壁）、`machiya_renji_koshi.png`、`板材.png`、`丸太_樹皮.png`
- **屋根材**: `asuka_hongawara.jpg`（天龍寺大方丈・観心寺金堂・築地塀本瓦）、`machiya_kokera_roof.png` / `茅葺き_縦_512.png`（檜皮葺表現＝暗栗色ティント、千早城・花御所唐門・主殿・吉水院・鎮守本殿）、`machiya_itabuki_ishioki.png`（宮座拝殿・千早城陣小屋の石置板葺）
- **地面・造園・石材**: `karesansui_sand.png`（州浜白砂）、`kyoto_street_gravel.png`（参道・庭砂利）、`zen_moss.png`、`zen_garden_rock.png`（龍門瀑・鯉魚石・池庭石）、`zen_grass.png`（山城斜面・吉野斜面）、`asuka_stone_tile.jpg` / `stone_tile.jpg`（基壇・石橋・石灯籠）、`water.png`（ひょうたん池・曹源池の水面・四季凍結/反射調整）
- **5季節樹木 (`tree_lib.py`)**: 桜（春満開ピンク／夏青葉／秋黄葉紅葉／冬落葉）・楓（紅葉）・松・杉（常緑）・雪冠表現。

### 推奨制作バッチ順
1. **Batch C-1**: `Nanbokucho_Hana_no_Gosho` (`3×2`) ＋ `Nanbokucho_Tenryuji_Sogenchi` (`3×2`) — `3×2` の大庭園・宮殿複合体 2件
2. **Batch C-2**: `Nanbokucho_Yoshino_Angu` (`2×2`) ＋ `Nanbokucho_Kanshinji_Kondo` (`2×2`) — 傾斜懸造り・折衷様寺院 2件
3. **Batch C-3**: `Nanbokucho_Chihaya_Yamajiro` (`2×2`) ＋ `Nanbokucho_Soson_Shrine` (`1×1`) — 山城・鎮守社 2件 ＋ `JP_Historical_Feudal.pak` 南北朝時代完全統合ビルド＆検証
