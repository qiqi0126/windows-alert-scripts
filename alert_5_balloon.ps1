# 方式⑤ 系统托盘气泡通知（NotifyIcon BalloonTip，通用提醒示例）
try {
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing
    $ni = New-Object System.Windows.Forms.NotifyIcon
    $ni.Icon = [System.Drawing.SystemIcons]::Information
    $ni.BalloonTipTitle = '提醒示例'
    $ni.BalloonTipText = '这是一条 Windows 托盘气泡提醒示例，请按需修改标题和正文。'
    $ni.BalloonTipIcon = [System.Windows.Forms.ToolTipIcon]::Info
    $ni.Visible = $true
    $ni.ShowBalloonTip(15000)
    Start-Sleep -Seconds 12
    $ni.Dispose()
    Write-Output 'BALLOON_OK'
} catch {
    Write-Output ('BALLOON_FAIL: ' + $_.Exception.Message)
}