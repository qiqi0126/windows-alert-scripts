# 常见问题 / FAQ — Windows Alert Scripts

## 简体中文

### Q：运行脚本后没有任何窗口？

请确认在已登录的交互桌面运行 PowerShell，而不是服务 / 无桌面的计划任务会话；Toast 还需要系统通知未被关闭、未开启专注助手。

### Q：Toast 不显示怎么办？

检查“设置 → 系统 → 通知”中 PowerShell 的通知是否开启、专注助手是否拦截，以及组策略是否禁用通知；可先测试 `alert_1_messagebox.ps1` 确认脚本可运行。

### Q：如何修改提醒文字和倒计时？

编辑对应脚本顶部的 `$title` / `$msg`；VBScript 修改 `ws.Popup msg, 30, "标题", 64 + 4096` 中的 `msg`、`30` 与标题。

### Q：`alert_5_balloon.ps1` 为什么要等 12 秒？

托盘气泡显示需要消息循环存活；脚本等待约 12 秒后释放 `NotifyIcon` 并输出 `BALLOON_OK`，可自行调整 `Start-Sleep -Seconds 12`。

### Q：文件编号为什么缺少 3？

编号沿用原始多级提醒方案，3 号方案未包含在本仓库；现有四个文件已覆盖置顶弹窗、Toast、VBScript 与托盘气泡四种方式。

### Q：能否在任务计划里定期提醒？

可以。把对应脚本路径填入任务计划的操作，并勾选“只在用户登录时运行”，否则桌面提醒不可见。

## English

### Q: No window appears after running a script.

Run PowerShell in a logged-in interactive desktop, not a service or desktopless scheduled-task session. Toasts also require notifications enabled and Focus Assist off.

### Q: Toast does not show.

Check Settings → System → Notifications for PowerShell, Focus Assist, and any Group Policy disabling notifications; first run `alert_1_messagebox.ps1` to confirm scripts can execute.

### Q: How do I change the text or countdown?

Edit `$title` / `$msg` at the top of the script. For VBScript edit `msg`, `30` and the title in `ws.Popup msg, 30, "title", 64 + 4096`.

### Q: Why does `alert_5_balloon.ps1` wait 12 seconds?

The tray balloon needs a live message loop; the script waits about 12 seconds, then disposes `NotifyIcon` and prints `BALLOON_OK`. Adjust `Start-Sleep -Seconds 12` as needed.

### Q: Why is file number 3 missing?

Numbering follows the original multi-level set; option 3 is not included. The four files cover topmost dialog, Toast, VBScript and tray balloon.

### Q: Can I schedule recurring alerts?

Yes — put the script path in a scheduled task action and enable “Run only when user is logged on”, otherwise desktop notifications will not appear.
