# Codex Start - Messi walks along with Lion King

`assets/intro.mp4` is the launch animation. `assets/loop.mp4` is the translucent loop. `config/config.recommended.json` is the recommended configuration.

把自制的 Messi×lion **开屏 + 循环**接到 [ai-boot-animations](https://github.com/wynneceles/ai-boot-animations) 的 **GPT / Codex 开机助手**上：

1. 打开 **ChatGPT 桌面端**（Windows 上和 **Codex** 是同一类桌面应用；进程名常见为 `ChatGPT.exe` / `Codex.exe`）时，先播约 15s 开屏（含西语背景音）。
2. 开屏后淡入真实界面，并留下一层**半透明循环**（大力神杯光门 + 字幕定格画面）。
3. 循环层 **点击穿透**，不挡工作区打字 / 选择。
4. **透明度可随时手动调**：托盘 🌙 →「背景不透明度」滑条（0%–80%），拖动立即生效。

> 非官方同人包，与 OpenAI / Codex / Adidas / AFA 无关。不要当官方素材传播。

---

## 它实际支持哪个 Codex？

准确范围（与上游工具一致）：

| 表面 | 是否支持 |
|---|---|
| **ChatGPT 桌面端**（Windows / Mac，包名常与 Codex 桌面同源） | ✅ 主目标 |
| **Codex 桌面窗口**（进程名 `Codex.exe` 时也会匹配） | ✅ |
| VS Code / Cursor 里的 Codex 面板、网页 chatgpt.com | ❌ 不是这个工具的覆盖对象 |

本包**重点给 Windows**（你的主力机）。Mac 也可：装上游 `codex/` 后替换 `assets/intro.mp4`、`loop.mp4` 并改 `config.json`（见文末）。

---

## Windows 安装（推荐顺序）

解压本 zip 后，在 PowerShell 里进入解压目录。从本 Git 仓库使用时，文件已在仓库根目录，直接运行 `windows\` 下的脚本即可。若下载 `Codex-Start-Messi-walks-along-with-Lion-King.zip`，解压后进入 `messi-lion-codex-boot/`。

### 方式 A — 已装过「GPT 开机动画」时（最快）

```powershell
powershell -ExecutionPolicy Bypass -File .\windows\apply-messi-skin.ps1
```

会备份原 `assets` 到 `assets\backup-before-messi\`，换上 Messi×lion 视频，并写入推荐配置。

### 方式 B — 一键：先装上游预编译包，再套皮肤（需联网 ~49MB）

```powershell
powershell -ExecutionPolicy Bypass -File .\windows\install-via-upstream-then-skin.ps1
```

自定义目录示例：

```powershell
$env:GBA_DIR = 'D:\AIBootAnimations'
powershell -ExecutionPolicy Bypass -File .\windows\install-via-upstream-then-skin.ps1
```

### 方式 C — 本机编译 GPL 分支（不依赖上游 zip 里的龙娘素材）

```powershell
powershell -ExecutionPolicy Bypass -File .\windows\install-messi.ps1
```

用系统自带 .NET 4.x 编译器生成 `GPTBootAnimation.exe`，素材直接用本包的 Messi×lion 视频。

装好后托盘出现 🌙，并弹出设置窗。

---

## 打开后如何调透明度（必读）

| 操作 | 说明 |
|---|---|
| **托盘 🌙 →「背景不透明度」** | 主控制。**拖动立刻生效**。范围约 **0%–80%** |
| **设置窗口…** 里的同一滑条 | 同上 |
| 配置文件 | `%APPDATA%\GPTBootAnimation\config.json` 里的 `residualAlpha`（0.0–约 0.8） |

**默认建议：18%（0.18）** — 能看见氛围，工作区文字仍可读。嫌挡字就拖到 **10%–15%**；想更有存在感可到 **25%**。  
本包已把默认写成 18%；若你以前装过上游，apply 脚本也会按推荐值写入（可保留你原来的音量等项）。

其它常用菜单：

- **播放开屏动画 / 保留循环背景**：两个开关自由组合  
- **背景停在开屏最后一帧**：省电（定格，不解码循环）  
- **开屏音量**：只影响开屏；循环本身静音（本包循环无 VO）  
- **关掉动画 / 背景**：去掉浮层  
- **卸载…**：清掉助手（ChatGPT 本体从未被修改）

---

## 本包对开屏衔接的默认参数

| 键 | 值 | 含义 |
|---|---|---|
| `fadeStartSeconds` | **12.8** | 大约从大力神杯开口 / 字幕淡入附近开始透出 UI |
| `fadeDurationSeconds` | **1.8** | 从不透明过渡到半透明 |
| `residualAlpha` | **0.18** | 循环层默认不透明度 |
| `showSubtitles` | **false** | 关闭工具自带字幕（字已烧在视频里） |

改完 `config.json` 后，下次播放或重开助手生效；滑条改的透明度是即时的。

---

## 卸载 / 恢复

- **卸助手**：托盘 🌙 →「卸载…」，或运行安装目录里的 `uninstall.ps1`  
- **只恢复上游龙娘动画**（若用过 apply）：`.\windows\restore-upstream-skin.ps1`  
- ChatGPT / Codex 应用文件始终未被修改。

---

## 目录结构

仓库根目录即本包内容。完整压缩包：`Codex-Start-Messi-walks-along-with-Lion-King.zip`（解压后目录名为 `messi-lion-codex-boot/`）。

```
README.md
NOTICE.md
Codex-Start-Messi-walks-along-with-Lion-King.zip
assets/intro.mp4                 # launch animation（开屏，有 VO）
assets/loop.mp4                  # translucent loop（半透明循环，无 VO，含片尾字幕）
assets/LICENSE.md
config/config.recommended.json   # recommended configuration
windows/                         # GPL 助手源码 + 安装脚本（不含上游动画成片）
    apply-messi-skin.ps1
    install-via-upstream-then-skin.ps1
    install-messi.ps1
    restore-upstream-skin.ps1
    …
```

---

## 限制（请知晓）

- 只盖在 **ChatGPT / Codex 桌面主窗口**上，跟窗移动；不是全屏壁纸，也不进 VS Code。  
- 循环层为点击穿透；极端多显示器 / 置顶工具窗口偶发遮挡判定以上游工具为准。  
- 开屏有采访原声片段，环境嘈杂属正常；循环无旁白。  
- 上游动画素材是 CC BY-NC-ND：**本包不附带、不二次分发那些成片**；我们只复用 **GPL 代码思路/源码** 与可自由使用的字体。

---

## macOS（简要）

```bash
# 安装上游 GPT 开机动画后：
cp assets/intro.mp4 assets/loop.mp4 ~/路径/GPTBootAnimation.app/.../assets/   # 按实际上游安装位置替换
# 编辑 ~/Library/Application Support/GPTBootAnimation/config.json
# 使用本包 config/config.recommended.json 中的字段
```

菜单栏 🌙 同样有「背景不透明度」滑条。

---

## 致谢

- 开机助手框架：[wynneceles/ai-boot-animations](https://github.com/wynneceles/ai-boot-animations)（GPL-3.0）  
- 动画与混音：Messi×lion 非官方自制（v11）
