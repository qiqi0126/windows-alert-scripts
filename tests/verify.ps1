$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
foreach ($rel in @('alert_1_messagebox.ps1', 'alert_2_toast.ps1', 'alert_5_balloon.ps1')) {
    $path = Join-Path $root $rel
    $tokens = $null; $errors = $null
    [void][System.Management.Automation.Language.Parser]::ParseFile($path, [ref]$tokens, [ref]$errors)
    if ($errors -and $errors.Count -gt 0) {
        $errors | ForEach-Object { Write-Error "${rel}: $($_.Message) at line $($_.Extent.StartLineNumber)" }
        throw "PowerShell syntax errors in $rel"
    }
    $text = Get-Content -LiteralPath $path -Raw -Encoding UTF8
    if ($text -notmatch '提醒示例|Alert sample|Toast') { throw "Placeholder copy missing in $rel" }
}
$vbs = Get-Content -LiteralPath (Join-Path $root 'alert_4_popup.vbs') -Raw -Encoding UTF8
if ($vbs -notmatch 'ws\.Popup') { throw 'alert_4_popup.vbs missing ws.Popup call' }
foreach ($rel in @(
    'README.md', 'LICENSE', 'SECURITY.md', 'CONTRIBUTING.md', 'CHANGELOG.md', 'AGENTS.md',
    'docs/ARCHITECTURE.md', 'docs/TESTING.md', 'docs/FAQ.md', 'assets/icon.png',
    'alert_1_messagebox.ps1', 'alert_2_toast.ps1', 'alert_4_popup.vbs', 'alert_5_balloon.ps1'
)) {
    if (-not (Test-Path (Join-Path $root $rel))) { throw "Missing required file: $rel" }
}
Write-Host 'windows-alert-scripts verify: OK'
