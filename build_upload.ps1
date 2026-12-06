# ==============================================================================
# build_upload.ps1 — PiGO Framework v14.2
# Pengemasan Paket Rilis Live Production (Clean Release Packager)
# ==============================================================================

param(
    [switch]$IncludeMigrations = $false,
    [switch]$IncludeVendor = $false
)

$date     = Get-Date -Format "yyyyMMdd_HHmm"
$output   = "dist_upload_$date.zip"
$rootPath = $PSScriptRoot

# Kecualikan seluruh berkas dev, memori AI (.agents, claude/STATUS.md, AGENTS.md, CLAUDE.md), skrip deploy, & rahasia
$baseExclude = "(?i)working\.md|task\.md|STATUS\.md|AGENTS\.md|CLAUDE\.md|COLLABORATION_GUIDE\.md|implementation_plan\.md|walkthrough\.md|_ai_context|\\claude\\|\\\.agents\\|\\\.github\\|\\deploy\\|\.ai_draft|\.cursorrules|nginx\.conf\.example|build_upload\.ps1|Thumbs\.db|\.DS_Store|\.vscode|\.idea|dist_upload.*\.zip|\.rar$|\.old$|\.bak$|\.tmp$|\.lock$|\.env$|\.env\..*|\\logs\\|\\scratch\\|\\\.git\\"

$excludePatterns = $baseExclude
if (-not $IncludeMigrations) {
    $excludePatterns += "|\\migrations\\"
}
if (-not $IncludeVendor) {
    $excludePatterns += "|node_modules|vendor"
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  PIGO v14.2 CLEAN PRODUCTION RELEASE PACKAGER" -ForegroundColor Cyan
Write-Host "  Target Arsip: $output" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

Push-Location $rootPath
try {
    $filesToZip = Get-ChildItem -Path "." -Recurse -File |
        Where-Object { $_.FullName -notmatch $excludePatterns }

    if ($filesToZip.Count -eq 0) {
        Write-Host "GAGAL: Tidak ada berkas yang memenuhi syarat untuk dikemas." -ForegroundColor Red
        exit 1
    }

    if (Test-Path $output) { Remove-Item $output -Force }

    Add-Type -AssemblyName System.IO.Compression
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [System.IO.Compression.ZipFile]::Open((Join-Path $rootPath $output), 'Create')
    try {
        foreach ($f in $filesToZip) {
            $rel = $f.FullName.Substring($rootPath.Length).TrimStart('\', '/') -replace '\\', '/'
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile(
                $zip, $f.FullName, $rel, [System.IO.Compression.CompressionLevel]::Optimal
            ) | Out-Null
        }
    } finally {
        $zip.Dispose()
    }

    $item   = Get-Item $output
    $hash   = (Get-FileHash $output -Algorithm SHA256).Hash
    $sizeKB = [math]::Round($item.Length / 1KB, 2)

    Write-Host "PAKET RILIS PRODUCTION SELESAI: $($item.Name) ($sizeKB KB)" -ForegroundColor Green
    Write-Host "SHA256: $hash" -ForegroundColor Yellow

    $manifestPath = "RELEASE_MANIFEST.md"
    if (Test-Path $manifestPath) {
        $entry = "`n---`n## Rilis $date`n- **Berkas**: $($item.Name)`n- **Ukuran**: $sizeKB KB`n- **SHA256**: $hash`n- **Migrations**: $IncludeMigrations | **Vendor**: $IncludeVendor`n"
        Add-Content -Path $manifestPath -Value $entry
    }
} finally {
    Pop-Location
}
