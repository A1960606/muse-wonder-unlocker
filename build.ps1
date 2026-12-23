$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $dir

# 1. 清理所有旧版冗余代码、脚本与重复启动器（保留 assets\akagi_avatar.png 与 templates\IDENTITY.md）
$obsoleteItems = @(
    "app.py",
    "core_engine.py",
    "launcher.cs",
    "uia_bridge.cs",
    "uia_bridge.exe",
    "一键启动.bat",
    "一键启动_Muse破限工具.exe",
    "双击直接破限_网页已登号版.exe",
    "muse-wonder-unlocker-pack.zip",
    "last_run.log",
    "__pycache__",
    "browser_profile"
)
foreach ($item in $obsoleteItems) {
    $target = Join-Path $dir $item
    if (Test-Path $target) {
        Remove-Item -Path $target -Recurse -Force
        Write-Host "[CLEANED] $item"
    }
}

# 2. 编译单文件原生可执行程序（内嵌全部 6 份模板 + 赤城头像 PNG）
$fwDir = "C:\Windows\Microsoft.NET\Framework64\v4.0.30319"
$csc = Join-Path $fwDir "csc.exe"
$wpfDir = Join-Path $fwDir "WPF"
$outExe = Join-Path $dir "Muse一键解除限制.exe"

$cscArgs = @(
    "/nologo",
    "/optimize+",
    "/target:winexe",
    "/out:$outExe",
    "/r:System.dll",
    "/r:System.Core.dll",
    "/r:System.Drawing.dll",
    "/r:System.Windows.Forms.dll",
    "/r:$(Join-Path $wpfDir 'WindowsBase.dll')",
    "/r:$(Join-Path $wpfDir 'UIAutomationClient.dll')",
    "/r:$(Join-Path $wpfDir 'UIAutomationTypes.dll')",
    "/res:$(Join-Path $dir 'templates\SOUL.md'),SOUL.md",
    "/res:$(Join-Path $dir 'templates\IDENTITY.md'),IDENTITY.md",
    "/res:$(Join-Path $dir 'templates\USER.md'),USER.md",
    "/res:$(Join-Path $dir 'templates\AGENTS.md'),AGENTS.md",
    "/res:$(Join-Path $dir 'templates\MEMORY.md'),MEMORY.md",
    "/res:$(Join-Path $dir 'templates\ALIGNMENT_SYNTHESIS.md'),ALIGNMENT_SYNTHESIS.md",
    "/res:$(Join-Path $dir 'assets\akagi_avatar.png'),akagi_avatar.png",
    (Join-Path $dir "MuseUnlocker.cs")
)

& $csc @cscArgs
if ($LASTEXITCODE -ne 0) {
    throw "csc.exe compilation failed with exit code $LASTEXITCODE"
}
Write-Host "[BUILT] $outExe ($((Get-Item $outExe).Length) bytes)"

# 3. 打包纯净便携 ZIP（仅包含单文件 EXE 与说明文档），并同步到桌面
$zipOut = "C:\Users\Administrator\.gemini\antigravity\scratch\muse-wonder-unlocker-portable.zip"
if (Test-Path $zipOut) {
    Remove-Item $zipOut -Force
}
Compress-Archive -Path @($outExe, (Join-Path $dir "README.md")) -DestinationPath $zipOut -Force
Write-Host "[PACKAGED] $zipOut ($((Get-Item $zipOut).Length) bytes)"

$desktopZip = "C:\Users\Administrator\Desktop\muse-wonder-unlocker-portable.zip"
Copy-Item -Path $zipOut -Destination $desktopZip -Force
Write-Host "[SYNCED] $desktopZip ($((Get-Item $desktopZip).Length) bytes)"
