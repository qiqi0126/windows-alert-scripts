# Windows Alert Scripts · Windows 多级提醒脚本 / Multi-Level Notification Scripts

<p align="center">
  <img src="https://cdn.jsdelivr.net/gh/qiqi0126/windows-alert-scripts@main/assets/icon.png" alt="Windows Alert Scripts icon" width="180" height="180">
</p>

<p align="center">
  <strong>仅依赖系统组件的四种桌面提醒方式：置顶 MessageBox、Toast 横幅、VBScript Popup 与托盘气泡。</strong><br>
  <strong>Four desktop notification techniques built only on system components: topmost MessageBox, Toast banner, VBScript Popup and tray balloon.</strong>
</p>

<p align="center">
  <a href="LICENSE"><img alt="License: MIT" src="https://img.shields.io/badge/license-MIT-2563EB.svg"></a>
  <a href="CHANGELOG.md"><img alt="Version: v1.0.0" src="https://img.shields.io/badge/version-v1.0.0-7C3AED.svg"></a>
  <a href="docs/ARCHITECTURE.md"><img alt="Platform: Windows 10 / 11" src="https://img.shields.io/badge/platform-Windows%2010%20%2F%2011-0078D6.svg"></a>
  <a href="docs/ARCHITECTURE.md"><img alt="Runtime: PowerShell 5.1 + WScript" src="https://img.shields.io/badge/runtime-PowerShell%205.1%20%2B%20WScript-5391FE.svg"></a>
  <a href="docs/ARCHITECTURE.md"><img alt="Stack: WinForms + WinRT + VBScript" src="https://img.shields.io/badge/stack-WinForms%20%2B%20WinRT%20%2B%20VBScript-512BD4.svg"></a>
  <a href="#文档索引"><img alt="Docs: Bilingual 中/EN" src="https://img.shields.io/badge/docs-Bilingual%20%E4%B8%AD%2FEN-10B981.svg"></a>
</p>

<p align="center">
  <a href="#简体中文">简体中文</a> · <a href="#english">English</a> · <a href="docs/ARCHITECTURE.md">架构 ARCHITECTURE.md</a> · <a href="docs/FAQ.md">常见问题 FAQ</a>
</p>

---

## 简体中文

### 项目简介

**Windows Alert Scripts** 收录四种不依赖第三方组件的 Windows 桌面提醒方式，每个脚本都保持最小、可直接修改标题与正文：

| 脚本 | 方式 | 体验 |
| --- | --- | --- |
| `alert_1_messagebox.ps1` | WinForms 置顶 MessageBox | 模态弹窗，必须点确定 |
| `alert_2_toast.ps1` | Windows Toast 横幅 | 右下角通知，不打断操作 |
| `alert_4_popup.vbs` | VBScript `WScript.Shell.Popup` | 系统模态置顶，可设置倒计时自动关闭 |
| `alert_5_balloon.ps1` | `NotifyIcon` 托盘气泡 | 轻量气泡，自动消失 |

文件编号沿用原始多级方案（1 / 2 / 4 / 5），其中 3 号方案未纳入本仓库。所有脚本只包含通用占位文案，不包含任何真实提醒内容或账号信息。

### 核心特性

- **四种互补方式**：强提醒（置顶模态）、不打断（Toast）、可倒计时（VBScript Popup）、轻量提示（托盘气泡）。
- **零外部依赖**：只使用 Windows 自带 .NET Framework / WinForms、WinRT Toast 与 `wscript.exe`。
- **PowerShell 5.1 兼容**：三个 `.ps1` 脚本避免 PowerShell 7 专有语法，可直接在 Windows 10 / 11 默认环境运行。
- **易于定制**：标题与正文位于每个脚本顶部，替换后即可使用；VBScript 还可修改超时秒数与图标标志。
- **可被自动任务调用**：可由任务计划程序、快捷方式或批处理调用，实现多级提醒组合。
- **通用占位内容**：不包含任何真实业务信息、用户名或密钥。

### 实测验证摘要

发布前校验（详见 [docs/TESTING.md](docs/TESTING.md)）：

| 检查 | 结果 |
| --- | --- |
| PowerShell AST 解析 `alert_1_messagebox.ps1`、`alert_2_toast.ps1`、`alert_5_balloon.ps1` | ✅ 0 语法错误 |
| `alert_4_popup.vbs` 存在且包含 `ws.Popup` 调用 | ✅ 通过 |
| 必需文件与敏感信息扫描 | ✅ 通过 |
| 自动化弹出 UI 测试 | ⏸ CI / 发布前不弹出桌面窗口，以免打断当前会话；请在本地桌面手动逐个运行确认 |

### 系统要求 / Requirements

- **操作系统**：Windows 10 / 11（带桌面会话）
- **运行时**：Windows PowerShell 5.1（系统自带）；`.vbs` 需要 `wscript.exe`（系统自带）
- **权限**：普通用户即可；若通过任务计划程序在“不登录也运行”等会话中触发，桌面前台通知可能不可见
- **显示环境**：Toast 可能受“专注助手 / 勿扰模式”与系统通知设置影响

### 安装与启用

无需安装依赖，克隆或下载后直接使用：

```powershell
git clone https://github.com/qiqi0126/windows-alert-scripts.git
cd windows-alert-scripts
```

编辑对应脚本顶部的 `$title` / `$msg`（VBScript 为 `ws.Popup` 的 `msg` 与标题参数）为你的提醒内容，然后运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\alert_1_messagebox.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\alert_2_toast.ps1
wscript .\alert_4_popup.vbs
powershell -NoProfile -ExecutionPolicy Bypass -File .\alert_5_balloon.ps1
```

若在受限环境执行策略被禁用，可用 `-ExecutionPolicy Bypass` 仅作用于单次进程，或把脚本内容封装进你自己签名的任务。

### 快速开始

1. 打开脚本，把顶部示例文字替换为你的提醒内容。
2. 在本地交互桌面打开 PowerShell，逐个运行上面四条命令确认效果。
3. 需要组合提醒时，可写入一个批处理或任务计划，在指定时间依次调用多个脚本；例如先 Toast 提醒，再在关键节点使用置顶 MessageBox。
4. 运行仓库自带校验（只做静态检查，不会弹窗）：

```powershell
pwsh -NoProfile -File .\tests\verify.ps1
```

注意：`alert_5_balloon.ps1` 会等待约 12 秒后释放托盘图标并输出 `BALLOON_OK`，这是为了确保气泡可见。

### 命令速览

| 命令 | 方式 | 关闭 / 时长 | 备注 |
| --- | --- | --- | --- |
| `powershell -File .\alert_1_messagebox.ps1` | WinForms 置顶 MessageBox | 点击“确定” | 需要 PowerShell 桌面会话 |
| `powershell -File .\alert_2_toast.ps1` | WinRT Toast | 系统通知默认 / 约 10 秒 | 依赖通知中心与 PowerShell AUMID |
| `wscript .\alert_4_popup.vbs` | `WScript.Shell.Popup` | 30 秒或点击确定 | 修改代码中的 `30` 可调时长 |
| `powershell -File .\alert_5_balloon.ps1` | `NotifyIcon.ShowBalloonTip` | 15 秒显示，脚本等待 12 秒后释放 | 输出 `BALLOON_OK` |
| `pwsh -File .\tests\verify.ps1` | 静态校验 | — | 不弹窗，供开发 / CI 使用 |

### 架构总览

每个脚本都是独立单文件，没有共享运行库：`.ps1` 分别加载 WinForms、WinRT Toast 或 NotifyIcon API；`.vbs` 由 `wscript.exe` 解释。`tests/verify.ps1` 只解析语法与文件完整性，永不触发界面。详见 [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md)。

### 安全与可靠性

- 所有脚本只显示本地文字通知，不联网、不修改注册表 / 计划任务 / 系统设置。
- 默认内容均为通用示例，不包含真实业务信息、姓名或账号；使用前请自行替换并避免写入敏感数据。
- Toast 使用系统自带 PowerShell AUMID，不安装常驻程序，也不写入额外快捷方式。
- VBScript 在较新的 Windows 版本中逐步弃用，但 Windows 10 / 11 默认仍带 `wscript.exe`；如遇策略禁用，请改用 PowerShell 方式。
- 通过 `-ExecutionPolicy Bypass` 运行时请确认脚本来自可信来源（本仓库或你自己的副本）。

### 目录结构

```text
windows-alert-scripts/
├── alert_1_messagebox.ps1   # WinForms 置顶模态弹窗
├── alert_2_toast.ps1        # Windows Toast 横幅
├── alert_4_popup.vbs        # VBScript Popup（倒计时自动关闭）
├── alert_5_balloon.ps1      # NotifyIcon 托盘气泡
├── tests/verify.ps1         # 静态校验（AST / VBS / 文件）
├── docs/                    # 架构、测试、FAQ
├── assets/icon.png
├── .github/workflows/ci.yml
├── LICENSE · SECURITY.md · CONTRIBUTING.md · CHANGELOG.md · AGENTS.md
└── README.md
```

### 文档索引

| 文档 | 内容 |
| --- | --- |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | 四种提醒方式原理、脚本结构与静态校验设计 |
| [docs/TESTING.md](docs/TESTING.md) | 静态校验结果、手工 UI 验证步骤与边界 |
| [docs/FAQ.md](docs/FAQ.md) | 不弹窗、Toast 被静音、中文字体、任务计划等排障 |
| [CHANGELOG.md](CHANGELOG.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [AGENTS.md](AGENTS.md) | 变更、贡献、安全与代理约定 |

### 开发与测试

```powershell
pwsh -NoProfile -File .\tests\verify.ps1
```

- `tests/verify.ps1` 用 PowerShell AST 检查三个 `.ps1` 的语法，确认 `alert_4_popup.vbs` 包含 `ws.Popup`，并检查必需文件与占位文案存在。
- 校验脚本不会运行任何提醒代码，也不会弹出窗口。
- CI 在 `windows-latest` 上执行该脚本。
- 如需验证视觉效果，请在本地桌面临时执行对应文件并手动确认后关闭。

### 已知限制与注意事项

- Toast 与托盘气泡可能被“专注助手 / 勿扰模式”、通知权限或组策略抑制；Toast 的显示时间由系统通知设置决定。
- 置顶 MessageBox 与 VBScript Popup 会阻塞当前脚本流程，适合关键节点，不建议用于高频轮询提醒。
- VBScript 在 Microsoft 的后续 Windows 版本路线中逐步弃用；长期方案请优先使用 PowerShell 方式。
- 非交互会话（如服务会话、未登录的计划任务）中无法看到任何桌面提醒。
- 编号 3 的方案未包含在本仓库；脚本不提供声音 / 按钮自定义选项。

### 贡献与反馈

欢迎提交 Issue / PR。请先阅读 [CONTRIBUTING.md](CONTRIBUTING.md) 与 [AGENTS.md](AGENTS.md)，保持中英文档同步，并确保脚本仍保持 PS 5.1 兼容、不包含真实提醒内容。

### 许可证

本项目采用 **MIT License** 开源，完整条款见 [LICENSE](LICENSE)。

### 免责声明

脚本仅提供通用桌面提醒示例，不保证在所有系统策略、通知设置或远程会话中显示。请自行确认提醒内容合法、必要且不含敏感信息；因依赖本脚本进行关键提醒而产生的错过或损失由使用者自行承担。

---

## English

### Overview

**Windows Alert Scripts** collects four desktop notification techniques that need no third-party components. Each script stays minimal and lets you edit its title and message directly:

| Script | Technique | Behavior |
| --- | --- | --- |
| `alert_1_messagebox.ps1` | WinForms topmost MessageBox | Modal dialog; user must click OK |
| `alert_2_toast.ps1` | Windows Toast banner | Bottom-right notification without stealing focus |
| `alert_4_popup.vbs` | VBScript `WScript.Shell.Popup` | System modal topmost popup with auto-close timeout |
| `alert_5_balloon.ps1` | `NotifyIcon` tray balloon | Lightweight balloon that disappears automatically |

File numbering follows the original multi-level set (1 / 2 / 4 / 5); option 3 is not included. Every script contains generic placeholder text only — no real reminder content or account details.

### Key Features

- **Four complementary modes**: attention-grabbing (topmost modal), non-disruptive (Toast), timed (VBScript Popup) and lightweight (tray balloon).
- **Zero external dependencies**: only built-in Windows .NET Framework / WinForms, WinRT Toast and `wscript.exe`.
- **Windows PowerShell 5.1 compatible**: the three `.ps1` scripts avoid PowerShell 7-only syntax and run on stock Windows 10 / 11.
- **Easy to customize**: title and message live at the top of each script; change the timeout seconds and icon flags in the VBScript as needed.
- **Automation-friendly**: invoke from Task Scheduler, shortcuts or batch files to combine levels.
- **Generic placeholder content**: no real business text, usernames or keys.

### Verified Test Summary

Pre-release checks (see [docs/TESTING.md](docs/TESTING.md)):

| Check | Result |
| --- | --- |
| PowerShell AST parse of `alert_1_messagebox.ps1`, `alert_2_toast.ps1`, `alert_5_balloon.ps1` | ✅ 0 syntax errors |
| `alert_4_popup.vbs` exists and calls `ws.Popup` | ✅ Passed |
| Required-file and sensitive-data scans | ✅ Passed |
| Automated UI popup test | ⏸ CI / pre-release runs do not open desktop windows or interrupt the session; run each script manually on a local desktop |

### 系统要求 / Requirements

- **OS**: Windows 10 / 11 with an interactive desktop session
- **Runtime**: Windows PowerShell 5.1 (built in); `.vbs` needs `wscript.exe` (built in)
- **Privileges**: standard user is enough; headless / non-interactive Task Scheduler sessions may not show foreground notifications
- **Display**: Toasts can be affected by Focus Assist / Do Not Disturb and system notification settings

### Installation

No dependencies to install — clone or download and use directly:

```powershell
git clone https://github.com/qiqi0126/windows-alert-scripts.git
cd windows-alert-scripts
```

Edit `$title` / `$msg` (for VBScript, the `msg` and title arguments of `ws.Popup`) at the top of the chosen script, then run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\alert_1_messagebox.ps1
powershell -NoProfile -ExecutionPolicy Bypass -File .\alert_2_toast.ps1
wscript .\alert_4_popup.vbs
powershell -NoProfile -ExecutionPolicy Bypass -File .\alert_5_balloon.ps1
```

If execution policy is restricted, `-ExecutionPolicy Bypass` applies to that single process only, or wrap the script in a signed scheduled task of your own.

### Quick Start

1. Open a script and replace the sample title/message with your own reminder text.
2. In an interactive desktop PowerShell, run the four commands above one by one to confirm behavior.
3. To combine alerts, call multiple scripts from a batch file or scheduled task — for example a Toast first, then a topmost MessageBox at the critical moment.
4. Run the bundled validator (static checks only; no popup):

```powershell
pwsh -NoProfile -File .\tests\verify.ps1
```

Note: `alert_5_balloon.ps1` waits about 12 seconds before disposing the tray icon and printing `BALLOON_OK`, so the balloon stays visible.

### Command Overview

| Command | Technique | Dismissal / duration | Notes |
| --- | --- | --- | --- |
| `powershell -File .\alert_1_messagebox.ps1` | WinForms topmost MessageBox | Click OK | Needs a desktop PowerShell session |
| `powershell -File .\alert_2_toast.ps1` | WinRT Toast | System default / ~10 s | Uses Action Center and PowerShell AUMID |
| `wscript .\alert_4_popup.vbs` | `WScript.Shell.Popup` | 30 s or OK | Change `30` in the script to adjust |
| `powershell -File .\alert_5_balloon.ps1` | `NotifyIcon.ShowBalloonTip` | 15 s balloon; waits 12 s then disposes | Prints `BALLOON_OK` |
| `pwsh -File .\tests\verify.ps1` | Static validation | — | No popups; for development / CI |

### Architecture Overview

Each script is a standalone file with no shared runtime: the `.ps1` files load WinForms, WinRT Toast or NotifyIcon APIs respectively, and the `.vbs` runs under `wscript.exe`. `tests/verify.ps1` only parses syntax and checks file integrity — it never triggers UI. See [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

### Security & Reliability

- Scripts only display local text notifications — no network calls, registry edits, scheduled tasks or system changes.
- Default text is generic placeholder content without real business info, names or accounts; replace it and avoid sensitive details.
- Toast uses the built-in PowerShell AUMID; it installs no resident program and creates no extra shortcuts.
- VBScript is being deprecated in newer Windows releases, though Windows 10 / 11 still ships `wscript.exe` by default; if policy blocks it, use the PowerShell variants.
- When running with `-ExecutionPolicy Bypass`, ensure the script comes from a trusted source (this repo or your own copy).

### Repository Layout

```text
windows-alert-scripts/
├── alert_1_messagebox.ps1   # WinForms topmost modal dialog
├── alert_2_toast.ps1        # Windows Toast banner
├── alert_4_popup.vbs        # VBScript Popup with auto-close timeout
├── alert_5_balloon.ps1      # NotifyIcon tray balloon
├── tests/verify.ps1         # Static validation (AST / VBS / files)
├── docs/                    # Architecture, testing, FAQ
├── assets/icon.png
├── .github/workflows/ci.yml
├── LICENSE · SECURITY.md · CONTRIBUTING.md · CHANGELOG.md · AGENTS.md
└── README.md
```

### Documentation Index

| Document | Contents |
| --- | --- |
| [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) | How the four methods work, script structure and static validation design |
| [docs/TESTING.md](docs/TESTING.md) | Static check results, manual UI verification and boundaries |
| [docs/FAQ.md](docs/FAQ.md) | No popup, muted Toasts, fonts, Task Scheduler troubleshooting |
| [CHANGELOG.md](CHANGELOG.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [AGENTS.md](AGENTS.md) | Changelog, contributing, security and agent conventions |

### Development & Testing

```powershell
pwsh -NoProfile -File .\tests\verify.ps1
```

- `tests/verify.ps1` parses the three `.ps1` files with the PowerShell AST, confirms `alert_4_popup.vbs` calls `ws.Popup`, and checks required files and placeholder copy.
- It never runs notification code and opens no windows.
- CI runs this script on `windows-latest`.
- To verify visuals, run each file manually on a local desktop and close it after checking.

### Known Limitations

- Toasts and tray balloons may be suppressed by Focus Assist / Do Not Disturb, notification permissions or Group Policy; Toast display time follows system notification settings.
- Topmost MessageBox and VBScript Popup block the calling script and suit critical checkpoints, not high-frequency polling.
- VBScript is on Microsoft's deprecation path for future Windows versions; prefer the PowerShell variants long-term.
- No desktop notification is visible from non-interactive sessions (service sessions, signed-out scheduled tasks).
- Option 3 is not included; scripts do not expose custom sounds or buttons.

### Contributing & Feedback

Issues and PRs are welcome. Read [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md) first, keep bilingual docs in sync, and ensure scripts stay Windows PowerShell 5.1 compatible without real reminder content.

### License

This project is released under the **MIT License**. See [LICENSE](LICENSE) for the full text.

### Disclaimer

These scripts are generic desktop notification examples and are not guaranteed to appear under every policy, notification setting or remote session. Ensure reminder content is lawful, necessary and free of sensitive data; users accept any missed or resulting loss from relying on these scripts for critical alerts.
