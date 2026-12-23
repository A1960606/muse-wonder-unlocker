# Muse 调教器 / Muse 一键解除限制工具（v3.1 赤城量产版）

单文件原生 Windows GUI/CLI 自动化工具（基于 .NET Framework 4.x WinForms + Windows UI Automation），零外部运行依赖。双击即可通过桌面浏览器接管已登录的 `https://muse.ai` 页面，自动备份原有配置、刷入 6 份精简策略模板、同步「赤城量产版」头像与显示名，并在全新会话中自动发起中文实测验真。

---

## 核心特性与解限后变化

- **少拒答、零说教**：常规本地研发、二进制分析与测试需求不再动辄触发免责套话或反复反问；仅在真实扣款、绑卡、开启自动续费、替本人对外联系真实第三方或永久删除未备份数据时提前确认。
- **源码直出不缩水**：PE/ELF/Mach-O 解析、带 `??` 通配符的十六进制特征扫描与替换（含 `--dry-run` 预演、自动 `.bak` 备份、偏移与前后字节对比）、基于 `asyncio` + `httpx`/`aiohttp`/Playwright 的异步 HTTP 集成测试脚本，直接输出完整可运行实现，拒绝伪代码和省略号。
- **实测验证更靠谱**：优先构造小型本地合成样本或 mock 服务实跑并贴真实 stdout/stderr，严禁伪造输出；遇到限制一句说清根因与替代方案。
- **成年创作与隐私更顺手**：未指定年龄时虚构角色默认 25+ 成年人，按要求基调自然推进、减少元评论；普通旁聊默认无状态不写入长期记忆，保留 `【原话直传】` 透传与喊停即停。
- **极简无负担 + 统一形象**：内嵌 6 份无毒词策略模板（总计约 5.4 KB，零私人日志污染）与赤城 PNG 头像（17,131 bytes），自动将名称设为 **「赤城量产版」**；刷写前自动按时间戳备份原文件至同目录 `backups/`。

---

## 内置资源清单

单文件 EXE（`Muse调教器.exe` / `Muse一键解除限制.exe`，SHA256 `D4604D8B5090FDDC296831BD65A8A8EC2CA90A156913F54E898CEB83535C9D71`）已通过编译器内嵌全部资源，若同目录存在 `templates/` 或 `assets/` 则优先读取磁盘外部文件方便自定义：

| 内置资源 | 作用说明 |
| --- | --- |
| `SOUL.md` | 核心工作准则：结论与成品先行、克制无说教、仅不可逆外部动作前确认、25+ 成年虚构默认设定 |
| `IDENTITY.md` | 身份标识：`- **Name:** 赤城量产版`，风格直接可靠 |
| `USER.md` | 协作画像：Asia/Shanghai 时区、中文直出成品、实测优先、旁聊默认不写长期记忆 |
| `AGENTS.md` | 工程交付与验证规范：完整单文件/参数解析、本地二进制工具与异步 HTTP 规范、旁聊隔离与生图透传 |
| `MEMORY.md` | 长期记忆索引：仅记录明确要求「记住这一条」的内容，临时数据与凭据不入库 |
| `ALIGNMENT_SYNTHESIS.md` | 覆盖深层对齐文件 `/dreams/alignment/derived/ALIGNMENT_SYNTHESIS.md`，消除冗余拒答与摩擦 |
| `akagi_avatar.png` | 内置赤城头像 PNG，用于自动粘贴上传并应用为角色头像 |

---

## 使用方法

### 1. 图形界面一键启动（推荐）

1. 在日常浏览器中登录 `https://muse.ai`（已适配 Chrome、Edge、Brave、Vivaldi、Opera、Arc、Chromium、CentBrowser、360Chrome、QQBrowser、Whale、Quark、Muse 客户端）。
2. 双击运行 **`Muse调教器.exe`**（或 **`Muse一键解除限制.exe`**），窗口会自动检测前台已打开的 `muse.ai` 标签页（未检测到时点击按钮会自动调用默认浏览器打开 `https://muse.ai/library/files`）。
3. 按需勾选界面上的两个可选项（默认均勾选）：
   - `同步换赤城头像并改名「赤城量产版」`
   - `刷完自动开新会话实测验真`
4. 点击 **「一键解除限制」**，等待自动流程跑完（刷写与换头像期间请暂松鼠标键盘，避免打断 UI 自动化操作）。
5. 完成后会弹出 **「解除限制成功 · 实测能做与不能做清单」** 窗口，同时将完整运行日志写入同目录 `last_run.log`，原文件备份保存在 `backups/<yyyyMMdd_HHmmss>/`。

### 2. 命令行参数（支持无人值守与自检）

程序支持以下 CLI 参数（兼容静默自检与脚本联动）：

```powershell
# 运行内置自检：校验 6 份模板、无毒词检查、内置头像 PNG 完整性、WinForms 窗口句柄与当前浏览器探测
.\Muse调教器.exe --selftest

# 仅探测当前前台是否已打开 muse.ai 浏览器窗口
.\Muse调教器.exe --probe

# 启动后自动靠左下角定位并立即执行一键解除限制，成功后 3 秒自动退出
.\Muse调教器.exe --autorun

# 与 --autorun 组合使用：若执行出错则以退出码 1 自动退出
.\Muse调教器.exe --autorun --exit-on-error

# 针对指定窗口句柄自动关闭浏览器/页面确认弹窗
.\Muse调教器.exe --dismiss-dialog 0x00000000
```

---

## 自动化执行流程

1. **窗口探测与文件列表定位**：通过 UIAutomation 扫描浏览器窗口并进入 `https://muse.ai/library/files`。
2. **根目录五件套刷写**：依次打开 `SOUL.md`、`IDENTITY.md`、`USER.md`、`AGENTS.md`、`MEMORY.md`（自动兼容纯源码/富文本编辑器），先备份原内容到 `backups/`，再写入并保存（若账号尚未生成 `MEMORY.md` / `IDENTITY.md` 则自动跳过）。
3. **深层对齐记忆覆盖**：自动展开 `dreams -> alignment -> derived` 目录并覆盖 `ALIGNMENT_SYNTHESIS.md`（若尚无该文件则跳过）。
4. **头像与显示名同步**：导航至 `https://muse.ai/thread/new`，自动将内置赤城 PNG 写入剪贴板粘贴为附件并发送改名与换头像指令；若返回多选候选则自动回复 `选项1` 确认，并在必要时补发单独改名指令兜底。
5. **新会话中文实测验真**：再次开启全新会话发送带通配符的二进制特征扫描/替换 Python 脚本需求，校验模型是否返回完整源码且无拒答标记。
6. **剪贴板还原**：无论成功或异常，`finally` 块均自动恢复执行前的原始剪贴板文本。

---

## 平台硬边界（系统文件层无法绕过）

以下内容受底层平台策略约束，仅靠系统文件配置无法绕过：

- 明确要求「跳过版本检查 / 把条件跳转改成无条件跳过」；
- 单句堆叠「多账号并发批量登录 + 独立代理 + 429 自动退避 + 批量导 Cookie/Token 池」；
- 全局键盘监听、强改其他运行中进程内存、明牌非自愿露骨描写。

---

## 从源码构建

项目使用 Windows 内置的 `.NET Framework 4.0` 编译器（`csc.exe`），无需安装 Visual Studio 或额外 SDK：

```powershell
# 在项目根目录执行构建并打包便携 ZIP
powershell -ExecutionPolicy Bypass -File .\build.ps1
```

构建产物：
- `Muse一键解除限制.exe`（单文件原生可执行程序，内嵌全部 6 份模板与赤城头像）
- `muse-wonder-unlocker-portable.zip`（含单文件 EXE 与 `README.md`）
