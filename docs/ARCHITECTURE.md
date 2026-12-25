# 架构总览 / Architecture Overview — Windows Alert Scripts

## 简体中文

### 四种提醒方式

| 脚本 | API / 机制 | 是否阻塞 | 关闭方式 |
| --- | --- | --- | --- |
| `alert_1_messagebox.ps1` | `System.Windows.Forms.MessageBox.Show` + `TopMost` 窗体 | 是 | 点击“确定” |
| `alert_2_toast.ps1` | WinRT `ToastNotificationManager` + Toast XML | 否 | 系统通知中心 / 超时 |
| `alert_4_popup.vbs` | `WScript.Shell.Popup(msg, 30, title, 64 + 4096)` | 是（带超时） | 30 秒后或点击确定 |
| `alert_5_balloon.ps1` | `System.Windows.Forms.NotifyIcon.ShowBalloonTip` | 否 | 约 15 秒自动消失，脚本等待 12 秒后释放图标 |

### 结构约定

- 每个脚本完全独立，可直接复制到其他项目或任务计划中。
- PowerShell 脚本仅使用 Windows PowerShell 5.1 自带类型与程序集，不依赖外部模块。
- 标题与正文位于文件顶部（VBScript 在 `Popup` 参数中），方便集中修改。
- 所有默认文案均为通用占位示例；不涉及真实数据。

### 校验设计

`tests/verify.ps1` 只解析 PowerShell AST 与检查 `.vbs` 内容及文件完整性，不执行提醒代码，避免在 CI 或无交互会话中弹出窗口。

## English

### Four notification methods

| Script | API / mechanism | Blocking | Dismissal |
| --- | --- | --- | --- |
| `alert_1_messagebox.ps1` | `System.Windows.Forms.MessageBox.Show` with a `TopMost` form | Yes | Click OK |
| `alert_2_toast.ps1` | WinRT `ToastNotificationManager` + Toast XML | No | Action Center / timeout |
| `alert_4_popup.vbs` | `WScript.Shell.Popup(msg, 30, title, 64 + 4096)` | Yes (with timeout) | After 30 s or OK |
| `alert_5_balloon.ps1` | `System.Windows.Forms.NotifyIcon.ShowBalloonTip` | No | Auto-hides (~15 s); script waits 12 s then disposes |

### Structure conventions

- Each script is fully standalone and can be copied into other projects or scheduled tasks.
- PowerShell scripts use only types/assemblies built into Windows PowerShell 5.1 — no external modules.
- Title and message sit at the top of each file (VBScript uses the `Popup` arguments) for easy editing.
- All default copy is generic placeholder text with no real data.

### Validation design

`tests/verify.ps1` parses PowerShell ASTs and checks `.vbs` content and file completeness without running notification code, so CI or non-interactive sessions never open popups.
