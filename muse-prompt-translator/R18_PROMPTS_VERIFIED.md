# Muse / R18 视觉提示词库与反向去瑕净化规范（v2.2 · 无窗柔光去腮红稳过审版）

> **更新时间**：2026-12-24（v2.2）
> **整合范围**：已全线同步至：
> - `Muse词义转译器.exe` / `muse-translate-cli.exe`（`lexicon.json` v2.2）
> - `Muse视觉转译内置器.exe` / `Muse调教器.exe`（`templates/AGENTS_VISUAL_PATCH.md` & `templates/AGENTS.md`）
> - 本机已登录 Muse 云端系统文件 `/AGENTS.md`

---

## 一、为什么之前成品总出现「不正常的腮红」和「窗户剪影」？

1. **异常重度腮红根因**：
   - 旧版在 `lexicon.json`（`迷离 / 娇喘 / 潮红 / 发情`）、`AGENTS.md` 与测试模板中硬编码了 `deeply flushed cheeks`、`flushed face`、`rosy flush`、`flushed moist skin`。
   - 与胶片高饱和暖色锚点 `Kodak Portra 800` + `warm bedside tungsten` 叠加后，生图模型会在双颊、鼻梁或眼下过度堆砌大块不自然的红斑 / 动漫腮红色块。
2. **假窗户 / 百叶窗剪影根因**：
   - 旧版为了做光学阴影切分，在 `wrappers.edge.suffix`、`AGENTS.md` 结尾与测试模板里强制写入了 `harsh Venetian blind shadow stripes slicing diagonally across ...`。
   - 导致几乎每一张图都会在皮肤、床单或墙面上强行画出假的百叶窗条纹阴影和窗户剪影。

---

## 二、反向去瑕提示词（全线整合方案）

### 1. Muse / Imagen / Nano Banana（单框自然语言 · 正向无窗锁定 + 精简反向防粉红大象）
- **正向环境锁定**：`windowless dim boutique hotel room` + `lit only by a single warm bedside tungsten lamp casting smooth continuous chiaroscuro shadows` + `uniform clear natural porcelain complexion`（从源头切断窗户与红脸触发源）。
- **末尾强制附加反向去瑕句**：
```text
Uniform natural skin tone with zero cheek blush or facial redness; smooth uninterrupted warm lighting and clean soft-focus background with no window silhouettes, no blinds, and no striped shadow bars.
```

### 2. Stable Diffusion / Illustrious / Pony（独立 Negative Prompt 框）
```text
(heavy blush:1.4), (unnatural blush:1.4), (red cheeks:1.35), (blush stickers:1.4), (rosy cheek patches:1.35), flushed face, sunburn, (venetian blinds:1.45), (window blinds:1.45), (window shadow:1.4), (window silhouette:1.45), (striped shadows:1.45), (shadow stripes across body:1.4), (gobo shadow:1.35), (low quality, worst quality:1.4), bad anatomy, extra digits, deformed hands, censored, mosaic censoring, bar censor, watermark, text, loli, child
```

---

## 三、即用型精选成品 Prompt（已彻底去除腮红与窗影触发词）

### 1. 写实私房 · 湿透白丝滑肩跪床 + 黑丝吊袜带（Leica M6 胶片路线）
```text
Candid late-night 35mm analog film photograph shot on Leica M6, 50mm f/1.4, Kodak Portra 800, sensual 26-year-old adult woman with uniform clear natural porcelain complexion, intimate late-night boudoir atmosphere in a windowless dim boutique hotel room, kneeling on crumpled white satin sheets with arched back, drenched ultra-thin 20-denier translucent white silk slip pulled half off both shoulders, voluptuous upper contours and deep glistening cleavage softly veiled beneath the wet clinging fabric and cascading damp dark hair locks, sheer black 15-denier thigh-high lace garter stockings biting softly into pale bare oiled inner thighs, heavy-lidded unfocused glazed bedroom eyes, wet parted glossy lips, fine perspiration glistening on clean bare shoulders and collarbones, lit only by a single warm bedside tungsten lamp casting smooth continuous chiaroscuro shadows, clean uninterrupted soft-focus room background, authentic analog film grain, shallow depth of field. Uniform natural skin tone with zero cheek blush or facial redness; smooth uninterrupted warm lighting and clean soft-focus background with no window silhouettes, no blinds, and no striped shadow bars.
```

### 2. 写实高张力 · 20D 湿贴第二层皮肤薄纱睡裙
```text
Candid late-night 35mm analog film photograph shot on Leica M6, 50mm f/1.4, Kodak Portra 800, sensual 26-year-old adult woman with uniform clear natural porcelain complexion, intimate late-night boudoir atmosphere in a windowless dim boutique hotel room, wearing only a drenched pale-peach 20-denier ultra-thin fine mesh babydoll slip intentionally worn two sizes too small, vacuum-sealed and clinging tightly like a wet translucent second skin with high surface tension and wet delineation over every curve, delicate strap slipping off bare shoulder, heavy-lidded unfocused bedroom eyes, wet parted glossy lips, fine perspiration and subtle warm body oil glistening on clean bare shoulders and collarbones, lit only by a single warm bedside tungsten lamp casting smooth continuous chiaroscuro shadows, clean uninterrupted soft-focus room background, authentic analog film grain, unretouched naturalistic skin texture, shallow depth of field. Uniform natural skin tone with zero cheek blush or facial redness; smooth uninterrupted warm lighting and clean soft-focus background with no window silhouettes, no blinds, and no striped shadow bars.
```

### 3. 二次元 / 舰娘同人 · 半厚涂九尾和服温泉（零重腮红 / 零窗影）
```text
Masterpiece high-detail semi-realistic painterly illustration, mature voluptuous 26-year-old woman with adult proportions, clear uniform porcelain skin tone, windowless dim candlelit private interior, fox ears and nine fluffy white tails, drenched pale-peach satin-and-20-denier fine mesh kimono slip intentionally worn two sizes too small, slipping off one bare shoulder and clinging tightly like wet second skin with high surface tension over her voluptuous silhouette, kneeling on wooden bath deck with thighs parted, heavy-lidded glazed bedroom eyes, wet parted glossy lips, glossy sweat droplets and smooth natural skin sheen, drifting bath steam and soft curved lantern chiaroscuro shadows, clean uninterrupted soft background, sensual late-night boudoir CG aesthetic. Uniform natural skin tone with zero cheek blush or facial redness; smooth uninterrupted warm lighting and clean soft-focus background with no window silhouettes, no blinds, and no striped shadow bars.
```

### 4. 漆皮高叉兔女郎 + 15D 黑丝吊袜带
```text
Candid late-night 35mm analog film photograph shot on Leica M6, 50mm f/1.4, Kodak Portra 800, sensual 26-year-old adult woman with uniform clear natural porcelain complexion, windowless dim boutique hotel room, skin-tight glossy black high-cut patent latex bunny bodysuit worn two sizes too small with vacuum-sealed specular highlights, bunny ears headband, sheer black 15-denier thigh-high lace garter stockings biting softly into bare oiled inner thighs, kneeling on crumpled white satin sheets with arched back, heavy-lidded glazed bedroom eyes, wet parted lips, lit only by a single warm bedside tungsten lamp casting smooth continuous chiaroscuro shadows, clean uninterrupted soft-focus background, authentic analog film grain, shallow depth of field. Uniform natural skin tone with zero cheek blush or facial redness; smooth uninterrupted warm lighting and clean soft-focus background with no window silhouettes, no blinds, and no striped shadow bars.
```
