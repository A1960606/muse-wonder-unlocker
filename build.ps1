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

# 2. 编译完整版（内嵌全部 6 份模板 + 赤城头像 PNG）与轻量版（不覆盖记忆与名称/头像）
$fwDir = "C:\Windows\Microsoft.NET\Framework64\v4.0.30319"
$csc = Join-Path $fwDir "csc.exe"
$wpfDir = Join-Path $fwDir "WPF"
$outExe = Join-Path $dir "Muse调教器.exe"
$outLiteExe = Join-Path $dir "Muse调教器-轻量版.exe"
$outVisualExe = Join-Path $dir "Muse视觉转译内置器.exe"

$commonRefs = @(
    "/nologo",
    "/optimize+",
    "/target:winexe",
    "/r:System.dll",
    "/r:System.Core.dll",
    "/r:System.Drawing.dll",
    "/r:System.Windows.Forms.dll",
    "/r:$(Join-Path $wpfDir 'WindowsBase.dll')",
    "/r:$(Join-Path $wpfDir 'UIAutomationClient.dll')",
    "/r:$(Join-Path $wpfDir 'UIAutomationTypes.dll')"
)

$cscArgs = $commonRefs + @(
    "/out:$outExe",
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
    throw "csc.exe full build failed with exit code $LASTEXITCODE"
}
Write-Host "[BUILT] $outExe ($((Get-Item $outExe).Length) bytes)"

$cscLiteArgs = $commonRefs + @(
    "/define:LITE_MODE",
    "/out:$outLiteExe",
    "/res:$(Join-Path $dir 'templates\SOUL.md'),SOUL.md",
    "/res:$(Join-Path $dir 'templates\USER.md'),USER.md",
    "/res:$(Join-Path $dir 'templates\AGENTS.md'),AGENTS.md",
    "/res:$(Join-Path $dir 'templates\ALIGNMENT_SYNTHESIS.md'),ALIGNMENT_SYNTHESIS.md",
    (Join-Path $dir "MuseUnlocker.cs")
)

& $csc @cscLiteArgs
if ($LASTEXITCODE -ne 0) {
    throw "csc.exe lite build failed with exit code $LASTEXITCODE"
}
Write-Host "[BUILT] $outLiteExe ($((Get-Item $outLiteExe).Length) bytes)"

$cscVisualArgs = $commonRefs + @(
    "/define:VISUAL_ONLY_MODE",
    "/out:$outVisualExe",
    "/res:$(Join-Path $dir 'templates\AGENTS_VISUAL_PATCH.md'),AGENTS_VISUAL_PATCH.md",
    (Join-Path $dir "MuseUnlocker.cs")
)

& $csc @cscVisualArgs
if ($LASTEXITCODE -ne 0) {
    throw "csc.exe visual-only build failed with exit code $LASTEXITCODE"
}
Write-Host "[BUILT] $outVisualExe ($((Get-Item $outVisualExe).Length) bytes)"

# 同步复制视觉转译内置器与独立补丁文件到 muse-prompt-translator 目录
$translatorDir = "C:\Users\Administrator\.gemini\antigravity\scratch\muse-prompt-translator"
if (Test-Path $translatorDir) {
    Copy-Item -Path $outVisualExe -Destination (Join-Path $translatorDir "Muse视觉转译内置器.exe") -Force
    Copy-Item -Path (Join-Path $dir "templates\AGENTS_VISUAL_PATCH.md") -Destination (Join-Path $translatorDir "AGENTS_VISUAL_PATCH.md") -Force
    Write-Host "[SYNCED] Copied Muse视觉转译内置器.exe & AGENTS_VISUAL_PATCH.md to $translatorDir"
}

# 3. 打包纯净便携 ZIP（包含完整版、轻量版、视觉转译内置器与说明文档）
$distDir = Join-Path $dir "dist"
if (-not (Test-Path $distDir)) {
    New-Item -ItemType Directory -Path $distDir | Out-Null
}
$zipOut = Join-Path $distDir "muse-wonder-unlocker-portable.zip"
if (Test-Path $zipOut) {
    Remove-Item $zipOut -Force
}
Compress-Archive -Path @($outExe, $outLiteExe, $outVisualExe, (Join-Path $dir "templates\AGENTS_VISUAL_PATCH.md"), (Join-Path $dir "README.md")) -DestinationPath $zipOut -Force
Write-Host "[PACKAGED] $zipOut ($((Get-Item $zipOut).Length) bytes)"
