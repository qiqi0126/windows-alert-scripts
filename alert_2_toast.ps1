# 方式② Windows Toast 右下角横幅通知（通用提醒示例）
try {
    [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
    [Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime] | Out-Null
    $AppID = '{1AC14E77-02E7-4E5D-B744-2EB1AE5198B7}\WindowsPowerShell\v1.0\powershell.exe'
    $template = @'
<toast>
  <visual>
    <binding template="ToastGeneric">
      <text>提醒示例</text>
      <text>这是一条 Windows Toast 提醒示例，请按需修改标题和正文。</text>
    </binding>
  </visual>
  <audio src="ms-winsoundevent:Notification.Default"/>
</toast>
'@
    $xml = New-Object Windows.Data.Xml.Dom.XmlDocument
    $xml.LoadXml($template)
    $toast = New-Object Windows.UI.Notifications.ToastNotification $xml
    [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier($AppID).Show($toast)
    Write-Output 'TOAST_OK'
} catch {
    Write-Output ('TOAST_FAIL: ' + $_.Exception.Message)
}