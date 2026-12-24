$ErrorActionPreference = "Stop"
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$csc = "C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if (-not (Test-Path $csc)) {
    throw "csc.exe not found at $csc"
}

$src = Join-Path $dir "MusePromptTranslator.cs"
$outExe = Join-Path $dir "Muse词义转译器.exe"
$outCli = Join-Path $dir "muse-translate-cli.exe"

& $csc /nologo /target:winexe /utf8output `
    /r:System.dll `
    /r:System.Core.dll `
    /r:System.Drawing.dll `
    /r:System.Windows.Forms.dll `
    /r:System.Web.Extensions.dll `
    "/out:$outExe" `
    "$src"

if ($LASTEXITCODE -ne 0) {
    throw "WinForms compilation failed with exit code $LASTEXITCODE"
}

& $csc /nologo /target:exe /utf8output `
    /r:System.dll `
    /r:System.Core.dll `
    /r:System.Drawing.dll `
    /r:System.Windows.Forms.dll `
    /r:System.Web.Extensions.dll `
    "/out:$outCli" `
    "$src"

if ($LASTEXITCODE -ne 0) {
    throw "CLI compilation failed with exit code $LASTEXITCODE"
}

$outAlias = Join-Path $dir "muse-translate.exe"
Copy-Item -Path $outExe -Destination $outAlias -Force
Write-Host "Built successfully: $outExe, $outAlias and $outCli" -ForegroundColor Green
