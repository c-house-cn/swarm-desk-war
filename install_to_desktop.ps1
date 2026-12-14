$ErrorActionPreference = 'SilentlyContinue'
$appDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $appDir 'index.html'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop '桌面图标蜂群大乱斗.lnk'

# Find Edge or Chrome for crisp borderless desktop widget mode
$browser = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe" }
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe" }

$wsh = New-Object -ComObject WScript.Shell
$sc = $wsh.CreateShortcut($lnkPath)
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  $sc.TargetPath = $browser
  $sc.Arguments = "--app=`"$fileUri`" --window-size=1280,820"
} else {
  $sc.TargetPath = $htmlPath
}
$sc.WorkingDirectory = $appDir
$sc.Description = '24工位AI彩色鼠标蜂群接管桌面图标：拔河混战、140BPM音浪蹦迪、星系引力环一键切换'
$sc.Save()

Write-Output "✅ 已成功部署【桌面图标蜂群大乱斗】到电脑桌面：$lnkPath"
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  Start-Process -FilePath $browser -ArgumentList "--app=`"$fileUri`" --window-size=1280,820"
} else {
  Start-Process $htmlPath
}
