# 测试与验证 / Testing & Verification — Windows Alert Scripts

## 简体中文

发布前校验（详见 [docs/TESTING.md](docs/TESTING.md)）：

| 检查 | 结果 |
| --- | --- |
| PowerShell AST 解析 `alert_1_messagebox.ps1`、`alert_2_toast.ps1`、`alert_5_balloon.ps1` | ✅ 0 语法错误 |
| `alert_4_popup.vbs` 存在且包含 `ws.Popup` 调用 | ✅ 通过 |
| 必需文件与敏感信息扫描 | ✅ 通过 |
| 自动化弹出 UI 测试 | ⏸ CI / 发布前不弹出桌面窗口，以免打断当前会话；请在本地桌面手动逐个运行确认 |

### 测试边界

发布前与 CI 仅执行静态校验（PowerShell AST、VBScript 关键调用、文件清单与占位文案检查），不弹出任何 UI 窗口、不执行提醒脚本，以免干扰当前桌面会话；实际显示效果需在本地交互桌面手动逐个验证。

### 复现命令

```bash
pwsh -NoProfile -File ./tests/verify.ps1
```

## English

Pre-release checks (see [docs/TESTING.md](docs/TESTING.md)):

| Check | Result |
| --- | --- |
| PowerShell AST parse of `alert_1_messagebox.ps1`, `alert_2_toast.ps1`, `alert_5_balloon.ps1` | ✅ 0 syntax errors |
| `alert_4_popup.vbs` exists and calls `ws.Popup` | ✅ Passed |
| Required-file and sensitive-data scans | ✅ Passed |
| Automated UI popup test | ⏸ CI / pre-release runs do not open desktop windows or interrupt the session; run each script manually on a local desktop |

### Test boundary

Pre-release and CI checks are static only (PowerShell AST, key VBScript call, file inventory and placeholder copy) and never open UI windows or execute alert scripts, so the current desktop session is undisturbed. Verify actual visuals manually on an interactive desktop.

### Reproduce

```bash
pwsh -NoProfile -File ./tests/verify.ps1
```
