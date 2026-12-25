' 方式④ VBScript Popup 倒计时弹窗（系统模态置顶，30 秒自动关闭，通用提醒示例）
Set ws = CreateObject("WScript.Shell")
msg = "这是一条 Windows VBScript Popup 提醒示例。" & vbCrLf & vbCrLf & _
      "请按需修改本脚本中的标题和正文内容。"
ws.Popup msg, 30, "提醒示例", 64 + 4096