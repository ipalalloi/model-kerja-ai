# ==============================================================================
# PiGO Framework v17.0 — Cross-Device Bootstrap Installer (Windows PowerShell 5.1+)
# Pasang atau perbarui PiGO Framework di komputer Windows mana saja dalam 1 perintah:
#   irm https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.ps1 | iex
# Atau mode plugin:
#   & ([scriptblock]::Create((irm https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.ps1))) -Mode plugin
# ==============================================================================

param(
    [ValidateSet("standalone", "plugin")]
    [string]$Mode = "standalone",
    [string]$RepoUrl = "https://github.com/ipalalloi/model-kerja-ai",
    [string]$Branch = "main",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

$geminiConfig = Join-Path $env:USERPROFILE ".gemini\config"
$pluginDir    = Join-Path $geminiConfig "plugins\pigo-framework"
$rulesDir     = Join-Path $geminiConfig "rules"
$skillsDir    = Join-Path $geminiConfig "skills"
$tempRoot     = $null

function Copy-DirectoryClean {
    param([string]$Source, [string]$Destination, [switch]$Preview)
    if ($Preview) {
        Write-Host ("  [DRY-RUN] Copy folder: {0} -> {1}" -f $Source, $Destination) -ForegroundColor Gray
        return
    }
    if (Test-Path $Destination) {
        Remove-Item $Destination -Recurse -Force
    }
    $parent = Split-Path -Parent $Destination
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    Copy-Item -Path $Source -Destination $Destination -Recurse -Force
    Write-Host ("  [OK] Folder: {0}" -f $Destination) -ForegroundColor Green
}

function Copy-FileSafe {
    param([string]$Source, [string]$Destination, [switch]$Preview)
    if ($Preview) {
        Write-Host ("  [DRY-RUN] Copy file  : {0} -> {1}" -f $Source, $Destination) -ForegroundColor Gray
        return
    }
    $parent = Split-Path -Parent $Destination
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    Copy-Item -Path $Source -Destination $Destination -Force
    Write-Host ("  [OK] File  : {0}" -f $Destination) -ForegroundColor Green
}

Write-Host ">>> PiGO Framework Anywhere Installer (Windows) | Mode: $Mode | Branch: $Branch | DryRun: $DryRun" -ForegroundColor Cyan

try {
    # 1. Tentukan sumber (clone lokal atau unduh ZIP dari GitHub)
    $sourceRoot = $null
    if (-not [string]::IsNullOrWhiteSpace($PSScriptRoot) -and
        (Test-Path (Join-Path $PSScriptRoot "plugin.json")) -and
        (Test-Path (Join-Path $PSScriptRoot "skills\pico"))) {
        $sourceRoot = $PSScriptRoot
        Write-Host ">>> Menggunakan sumber lokal: $sourceRoot" -ForegroundColor Gray
    } else {
        $zipUrl = ($RepoUrl.TrimEnd('/')) + "/archive/refs/heads/$Branch.zip"
        $tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("pigo-install-" + [guid]::NewGuid().ToString("N"))
        New-Item -ItemType Directory -Path $tempRoot -Force | Out-Null
        $zipFile = Join-Path $tempRoot "repo.zip"
        Write-Host ">>> Mengunduh $zipUrl ..." -ForegroundColor Gray
        Invoke-WebRequest -Uri $zipUrl -OutFile $zipFile -UseBasicParsing
        Expand-Archive -Path $zipFile -DestinationPath $tempRoot -Force
        $extracted = Get-ChildItem -Path $tempRoot -Directory | Select-Object -First 1
        if ($null -eq $extracted) {
            throw "Arsip GitHub kosong atau tidak valid."
        }
        $sourceRoot = $extracted.FullName
        Write-Host ">>> Ekstrak selesai: $sourceRoot" -ForegroundColor Gray
    }

    # 2. Pasang sesuai mode (dengan pencegahan double-loading)
    if ($Mode -eq "standalone") {
        if (Test-Path $pluginDir) {
            Write-Host "[PERINGATAN] Terdeteksi plugin '$pluginDir'. Hindari double-loading: pilih salah satu mode (standalone ATAU plugin)." -ForegroundColor Yellow
        }
        $globalRuleSrc = Join-Path $sourceRoot "standalone\rules\pigo-global.md"
        if (-not (Test-Path $globalRuleSrc)) { $globalRuleSrc = Join-Path $sourceRoot "rules\pigo-global.md" }
        $picoRuleSrc = Join-Path $sourceRoot "standalone\rules\pico.md"
        if (-not (Test-Path $picoRuleSrc)) { $picoRuleSrc = Join-Path $sourceRoot "rules\pico.md" }
        Copy-FileSafe -Source $globalRuleSrc -Destination (Join-Path $rulesDir "global-compliance-checker.md") -Preview:$DryRun
        Copy-FileSafe -Source $picoRuleSrc -Destination (Join-Path $rulesDir "pico.md") -Preview:$DryRun
        foreach ($sk in @("pico", "pigo-shortcuts")) {
            Copy-DirectoryClean -Source (Join-Path $sourceRoot "skills\$sk") -Destination (Join-Path $skillsDir $sk) -Preview:$DryRun
        }
    } else {
        $standaloneRule = Join-Path $rulesDir "global-compliance-checker.md"
        if (Test-Path $standaloneRule) {
            Write-Host "[PERINGATAN] Terdeteksi rule standalone '$standaloneRule'. Hindari double-loading: hapus/nonaktifkan salah satu mode (standalone ATAU plugin)." -ForegroundColor Yellow
        }
        $pluginRuleSrc = Join-Path $sourceRoot "rules\AGENTS.md"
        if (-not (Test-Path $pluginRuleSrc)) {
            $pluginRuleSrc = Join-Path $sourceRoot "AGENTS.md"
        }
        Copy-FileSafe -Source (Join-Path $sourceRoot "plugin.json") -Destination (Join-Path $pluginDir "plugin.json") -Preview:$DryRun
        Copy-FileSafe -Source $pluginRuleSrc -Destination (Join-Path $pluginDir "rules\AGENTS.md") -Preview:$DryRun
        foreach ($sk in @("pico", "pigo-shortcuts")) {
            Copy-DirectoryClean -Source (Join-Path $sourceRoot "skills\$sk") -Destination (Join-Path $pluginDir "skills\$sk") -Preview:$DryRun
        }
    }

    if ($DryRun) {
        Write-Host ">>> DRY-RUN selesai. Tidak ada berkas yang diubah di $geminiConfig" -ForegroundColor Green
    } else {
        Write-Host ">>> Selesai! PiGO Framework ($Mode) terpasang di $geminiConfig" -ForegroundColor Green
        Write-Host "    Untuk memperbarui versi di masa depan, jalankan ulang perintah ini." -ForegroundColor Gray
    }
} finally {
    if ($null -ne $tempRoot -and (Test-Path $tempRoot)) {
        Remove-Item $tempRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}
