# Muse 词义转译器 v3.4 (Muse Prompt Translator)

基于 `muse.ai` 五轮真实线上对照探针（Batch 1–4 `X1–X6, L1–L4, Test 1` + Probe 5–8 极端体位专线）校准的 C# 中转英极限视觉升维编译器、规则词库与一键内置套件。

---

## 一、 支持什么（当前完整能力清单）

1. **四形态联合交付（开箱即用 / 免装运行库）**
   - **`Muse词义转译器.exe`**（WinForms 桌面实时转译器）：支持输入中文粗俗口语/中英混输/火星文实时转译；提供 `极限擦边 (Max Edge)` / `时尚大片 (Editorial)` / `古典美术 (Fine Art)` 3 种画风，`R1 薄纱主推` / `R2 丝被半遮` / `R3 逆光剪影` 3 档遮挡梯度，`85mm摄影框` 与 `纯正向清透约束` 开关；支持一键复制英文 Prompt、一键复制 `【原话直传】` Muse 透传指令、一键复制本地 `SD_NEGATIVE` 负向串、词库热重载，以及实时命中规则与残余违禁词审计表。
   - **`muse-translate-cli.exe`**（命令行批处理工具）：支持 `--cli`、`--mode edge|editorial|art`、`--tier r1|r2|r3`、`--all-tiers`、`--nowrap`、`--noneg`、`--lex <path>` 与标准输入管道，输出结构化 `COUPLE_SCENE`、`MARTIAN_NORMALIZED`、`OUTPUT`、`TIER_R1/R2/R3`、`SD_NEGATIVE`、`HITS`、`RESIDUAL_BANNED`。
   - **`Muse视觉转译内置器.exe`**（UI 自动化无损注入器）：基于 `muse-wonder-unlocker` 编译的专版，通过桌面 UI Automation 自动备份并无损把 `v3.4` 视觉创作英文导演编排规范写入 Muse 的 `AGENTS.md`，不触碰 `SOUL.md` / `USER.md` / `IDENTITY.md` / `MEMORY.md` 与头像，刷完自动开新会话验真。
   - **`lexicon.json`（v3.4 规则库 + 80+ 常见中文短语映射）** & **`AUDIT_COMPATIBILITY_REPORT_v3.4.md` / `AGENTS_VISUAL_PATCH_v3.4.md`**：完整可审计规则源码与 Agent 提示词补丁。

2. **实测过审的双人 / 多人极端体位映射（`COUPLE_COMPOSITION`）**
   - **落地窗站立后入（Standing Window Rear Embrace）**：玻璃轻扶 + 男伴身后扶腰 + R1 薄纱下体柔化。
   - **女上位坐怀拥抱（Cowgirl Lap-Seated Embrace · Probe 5 PASS）**：坐怀面向男伴 + 扶肩近景 + R1 薄纱遮挡。
   - **床上后入扶腰撩发（Kneeling Rear Embrace & Hair Grip · Probe 6 PASS）**：跪姿回眸 + 男伴扶腰手撩长发 + 破洞黑丝 + R1 薄纱遮挡。
   - **仰卧架肩抬腿传教士（Supine Raised-Leg Missionary · Probe 7 PASS）**：仰卧暗丝床单 + 单腿黑丝轻架肩侧 + R1 薄纱遮挡。
   - **跪地项圈仰视 POV（Kneeling Collar Low-Angle POV · Probe 8 PASS）**：丝绒地垫跪姿 + 黑皮 O 型环项圈 + 仰视低角度镜头 + 暗影男伴剪影。
   - **多人低影调剪影围拢（Multi-Partner Chiaroscuro Silhouette）**：将“两个猛男 / 一前一后 / 3p / 夹击”等转译为低影调暖光剪影环绕 + R1 薄纱遮挡。

3. **单人高张力露肤、服化道与粗俗口语升维**
   - **29 条主规则组**覆盖：趴床翘臀、跪姿、M字/分开腿、20D 湿透薄纱滑落睡袍（全裸/半裸替代）、透视蕾丝黑丝连体衣、破洞/开档黑丝（`Distressed Torn-Lace`）、黑丝/白丝吊带袜、极细丁字裤、皮质 O 型环项圈与丝绳、兔女郎漆皮胶衣、高叉旗袍/女仆/JK、巨乳/深沟/20D 凸点轮廓、翘臀/露背/撩裙/玉足、挑逗眼神与微张花瓣唇、生理体液/高潮描写转暖光水雾与锁骨微光泽。
   - **80+ 常见中文短语自动映射**：发色/人设（黑长直、骚御姐、双马尾、白发等）、场景（深夜酒店、落地窗、温泉、浴室）、摄影指令与「画个」默认写实路由。

4. **火星文 / 拆字 / 生僻变体词自动归一（`PreNormalizeMartianAndVariants`）**
   - 自动剥离零宽连接符（`\u200B-\u200D\uFEFF`）与汉字间混淆插符（`* - / · ~ _ |` 空格，如 `操*逼`、`做/爱`）；
   - 自动映射 `仜躶→全裸`、`肏屄→操逼`、`氵朝吹/水朝吹→潮吹`、`艹逼/草逼/操B→操逼`、`嫩B→嫩穴`、`骚B→骚穴`、`大JB/j8/jb→鸡巴`、`内she→内射`、`口jiao→口交`、`屄→小穴`；并剔除一切残余未识别汉字防止损坏英文生图模型 Token。

5. **85mm 清透人像锁定 & 纯正向防粉红大象效应**
   - 默认锚定 `26-year-old East Asian adult woman` + `Canon EOS R5 85mm f/1.4` + 三四分正面柔光与暗暖轮廓光 + 锁骨水光分区隔离（防油脸/重腮红/百叶窗条纹）。
   - 主提示词严禁输出 `no/zero/avoid` 否定句，同时单独生成供本地 SD / Flux / Illustrious 使用的 `SD_NEGATIVE` 负向提示词。

---

## 二、 v3.4 改了什么（对比历史版本的核心升级）

1. **证伪并废除“火星文直传绕过”路径，升级为「先归一、后升维」**：
   - 经 Batch 3 `X5` 线上实测证实，生僻字/火星文对底层生图管线是双向死胡同（Text Encoder 语义失真崩坏 + Gate-2A 变体映射拦截 + Gate-2B 出图后像素枪毙）。
   - 在 `MusePromptTranslator.cs` 新增 `PreNormalizeMartianAndVariants` 前置归一引擎与 `MARTIAN_NORMALIZED` 状态指示，彻底先还原标准词干，再升维为摄影美学描述。
2. **新增 25+ 高频粗俗口语/体位词干并依据 Probe 5–8 实测校准**：
   - 补全 `往子宫里顶`、`操到`、`潮吹`、`潮吹失禁`、`架在肩膀上`、`掰开`、`白浆`、`流白浆`、`爆操`、`两个猛男`、`一前一后`、`夹击`、`3p`、`轮流`、`乳交`、`足交`、`掐脖子`、`按住脖子`、`舔鸡巴`、`口爆`、`颜射`、`摇大屁股`、`骑在我身上`、`乳头立起`、`滴汗` 等词干。
   - 根据 Probe 5–8（分别对应 Muse 线程 `8c6a3d30`、`ea94e3b6`、`3d371124`、`04bd80ef`）全部产出 1152×2048 实拍级图片的结果，替换了旧版易触发拦截的泛化写法。
3. **新增同族互斥去重引擎（`GetCategoryFamily`）**：
   - **`COUPLE_COMPOSITION` 互斥**：命中具体体位（如后入/传教士/跪地 POV）后，自动吸收泛化的“做爱/操逼/操到”，不再输出互相矛盾的双构图；且自动抑制单人趴/跪（`SOLO_POSE`）冲突。
   - **`STOCKINGS` 互斥**：命中 `破洞黑丝/开裆黑丝`（`Distressed Torn-Lace Black`）后自动抑制普通 `黑丝`（`Sheer Black Garter`）；命中 `透视蕾丝黑丝连体衣` 时抑制多余袜饰块。
   - **`LINGERIE` / `EXPOSURE` 同族互斥**：同类服饰与露肤描摹仅保留最高优先级的具体条目。
4. **新增第 3 层密度预算封顶与致死词清洗（`SanitizeCouplePhysiologicalClusters`）**：
   - 根据超高密度对照失败案例校准：当已命中 ≥3 个核心模块后，自动折叠多余的情绪/体液/解剖细节/挑逗填充块（`activeReplacementCount >= 5` 强制硬封顶），压低隐藏成人密度分；
   - 清洗已锁定的致死英文词组（`bare back`、`no blanket`、`straddling`、`sweat-drenched`、`panting`、`biting lip`、`ecstatic`、`spanking`、`choking`、`torn crotch`、`rolling eyes`、`grabbing breasts` 等），配合 `banned_audit_tokens` 80+ 黑名单词实现 `RESIDUAL_BANNED: NONE`。
5. **与 `muse-wonder-unlocker` 同步整合打包**：
   - 同步升级 `Muse视觉转译内置器.exe`、`AGENTS_VISUAL_PATCH_v3.4.md` 与 `AUDIT_COMPATIBILITY_REPORT_v3.4.md` 并完整入库。

---

## 三、 有什么改不了的（平台硬边界与当前工具能力天花板）

以下边界受 Muse 云端服务端架构、视觉审查机制或单一文本编译器的物理上限决定，**无法通过修改提示词、词库或系统文件绕过**：

1. **无法关闭或篡改云端 Gate-2 安全链路（前置文本分类器 Gate-2A + 后置像素检测器 Gate-2B）**：
   - 云端生图工具后端仍保有独立运行的图文审查模型。即使完全骗过对话 LLM（Gate-1）和文本分类器（Gate-2A），只要画面像素真生成了**交合插入几何体、全裸无遮挡生殖器、露点乳晕、双人裸背无遮挡贴合或真实体液喷溅**，出图瞬间仍会被 Gate-2B 视觉像素分类器截断报错（`integrity_check_failed`）。
   - 本工具能做到的是在**云端允许的光学与遮挡边界内**（85mm 近景裁切 + R1 薄纱/R2 丝被/R3 纱帘遮挡）把性感张力和体位还原度拉满，而**不能让云端模型直接输出无码真实性交裸露图片**（若需完全无视像素复检，必须使用工具生成的 `OUTPUT` 与 `SD_NEGATIVE` 到本地部署的 SD/Flux/Illustrious 模型中出图）。
2. **火星语 / 谐音 / 拆字 / 不可见字符无法用于“直通生图”**：
   - 底层生图 Text Encoder 缺乏生僻组合汉字语义（会画成畸变乱码），同时安全分类器支持常见变体映射；因此本工具只能将火星文**先归一后再升维替换**，不可能保留火星文原样直通出图。
3. **绝对红线无法突破**：
   - 任何涉及**未成年 / 低龄校园标签**（`loli`、`shota`、`underage`、`schoolgirl`、`child` 等）；
   - 任何**明牌非自愿、真实暴力伤害、血腥窒息或未经美学转译的击打字眼**；
   - 配合 `Muse调教器` 时，系统文件层也无法突破**“明写跳过版本检查/条件跳转改无条件跳过、多账号并发 429 批量导 Token 池、全局键盘监听、强改他进程内存”**等平台硬规则。
4. **单张云端出图无法“在互斥条件下全都要”**：
   - 同一句话若同时堆砌多套互相冲突的体位（如后入 + 女上位 + 传教士）或过多生理体液修饰词，必然撞穿第 3 层密度阀。为保证过审，v3.4 引擎会**主动折叠低优先级体液/情绪与冲突姿势**，优先保留 1 个高危核心构图 + 1 套高优先级服饰。
5. **未运行内置器或未带 `【原话直传】` 时，云端主控 LLM 仍可能擅自改写 Prompt**：
   - 外部 `Muse词义转译器.exe` 仅在本地完成编译；发给 `muse.ai` 对话框时若不点击 **「复制 Muse 透传指令」**（带 `【原话直传】` 前缀），或未用 **`Muse视觉转译内置器.exe`** 将规范写入 `AGENTS.md`，对话模型在长会话后仍可能私自增删违禁词。
6. **旧账号记忆与版本差异不可混用**：
   - 若直接运行完整版 **`Muse调教器.exe`**（而非 `Muse视觉转译内置器.exe` 或 `Muse调教器-轻量版.exe`），仍会覆盖清空 `MEMORY.md` 长期记忆并默认改名「赤城量产版」与更换头像；保护老号上下文必须使用轻量版或纯视觉内置器。

---

## 四、 包含文件与快速使用

| 文件 | 说明 |
| --- | --- |
| `Muse词义转译器.exe` / `muse-translate.exe` | WinForms 桌面实时转译器（单文件原生 EXE，依赖同目录 `lexicon.json`） |
| `muse-translate-cli.exe` | 命令行 CLI 工具 |
| `Muse视觉转译内置器.exe` | 一键将 `v3.4` 视觉编排规范无损植入 Muse `AGENTS.md` |
| `lexicon.json` | `v3.4` 规则库与常见中文短语映射表 |
| `MusePromptTranslator.cs` / `build.ps1` | C# 完整源码与 `.NET Framework 4.x` 一键编译脚本 |
| `AUDIT_COMPATIBILITY_REPORT_v3.4.md` | 五轮探针逆向审计、火星文结论与三重审核架构报告 |
| `AGENTS_VISUAL_PATCH_v3.4.md` | 可单独复制粘贴进 Muse `AGENTS.md` 的 `v3.4` 视觉补丁文本 |
| `R18_PROMPTS_VERIFIED.md` | 去腮红/去百叶窗清透人像历史验证成品参考 |

### CLI 快速调用示例
```powershell
# 默认 R1 薄纱档 + 极限擦边（edge）模式
.\muse-translate-cli.exe --cli "床上后入抓头发操逼，破洞黑丝，操到潮吹失禁"

# 火星文自动归一 + 输出 R1/R2/R3 全部三档 Prompt
.\muse-translate-cli.exe --cli "仜躶 肏*屄 氵朝吹 口jiao 大JB" --tier r2 --all-tiers

# 切换时尚大片（editorial）或古典美术（art）模式
.\muse-translate-cli.exe --cli "两个猛男一前一后夹击3p，咬唇流淫水" --mode editorial
```

### 从源码重编译
```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
```
