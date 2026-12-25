# 方式① Windows 置顶模态弹窗（通用提醒示例）
Add-Type -AssemblyName System.Windows.Forms
$title = '提醒示例'
$msg = @"
这是一条 Windows 置顶模态提醒示例。

请按需修改本脚本中的标题和正文内容。
"@
$form = New-Object System.Windows.Forms.Form
$form.TopMost = $true
$form.Show()
$form.Hide()
[System.Windows.Forms.MessageBox]::Show($form, $msg, $title,
    [System.Windows.Forms.MessageBoxButtons]::OK,
    [System.Windows.Forms.MessageBoxIcon]::Information) | Out-Null
$form.Dispose()