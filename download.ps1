# AI Pocket Evolution: downloads the PocketPal APK and AI models to a USB drive.
# Usage: powershell -ExecutionPolicy Bypass -File .\download.ps1 -Dest D:\AI-Pocket-Evolution
param([string]$Dest = "D:\AI-Pocket-Evolution")

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
New-Item -ItemType Directory -Force -Path $Dest | Out-Null

function Get-File($Url, $Name) {
    $out = Join-Path $Dest $Name
    if (Test-Path $out) { Write-Host "Already downloaded: $Name"; return }
    Write-Host "Downloading: $Name"
    curl.exe -f -L -C - -o "$out.part" $Url
    if ($LASTEXITCODE -ne 0) { throw "Download failed: $Name. Run the script again." }
    Move-Item "$out.part" $out
}

# Latest APK from the official GitHub releases
$release = Invoke-RestMethod "https://api.github.com/repos/a-ghorbani/pocketpal-ai/releases/latest"
$apk = $release.assets | Where-Object { $_.name -like "*.apk" } | Select-Object -First 1
if (-not $apk) { throw "No APK found in the latest release. Check the GitHub releases page." }
Get-File $apk.browser_download_url $apk.name

Get-File "https://huggingface.co/ggml-org/gemma-3-1b-it-GGUF/resolve/main/gemma-3-1b-it-Q4_K_M.gguf" "gemma-3-1b-it-Q4_K_M.gguf"

Get-File "https://huggingface.co/bartowski/Qwen_Qwen3.5-4B-GGUF/resolve/main/Qwen_Qwen3.5-4B-Q4_K_M.gguf" "Qwen_Qwen3.5-4B-Q4_K_M.gguf"

Write-Host "Done. Files are saved in $Dest."
