# ==============================================================================
# build_upload.ps1 — PiGO Framework v17.0
# Pengemasan Paket Rilis Live Production (Clean Release Packager — Zero-Blueprint Leakage)
# ==============================================================================

param(
    [switch]$IncludeMigrations = $false,
    [switch]$IncludeVendor = $false
)

$date     = Get-Date -Format "yyyyMMdd_HHmm"
$output   = "dist_upload_$date.zip"
$rootPath = $PSScriptRoot

# Zero-Blueprint Leakage: kecualikan seluruh berkas dev, memori/desain AI, docs, scripts, tests, source map, backup, docker dev, & rahasia
$baseExclude = "(?i)working\.md|task\.md|STATUS\.md|AGENTS\.md|CLAUDE\.md|DESIGN\.md|COLLABORATION_GUIDE\.md|README\.md|RELEASE_MANIFEST\.md|implementation_plan\.md|walkthrough\.md|_ai_context|\\claude\\|\\\.agents\\|\\\.github\\|\\docs\\|\\scripts\\|\\tests\\|\\deploy\\|\\backups\\|\.ai_draft|\.cursorrules|\.dockerignore|docker-compose\.ya?ml|nginx\.conf\.example|build_upload\.ps1|phpunit\.xml|playwright\.config\..*|tsconfig\.json|Thumbs\.db|\.DS_Store|\.vscode|\.idea|dist_upload.*\.zip|.*\.tar\.gz$|.*\.tgz$|.*\.map$|\.rar$|\.old$|\.bak$|\.tmp$|\.lock$|\.env$|\.env\..*|\\logs\\|\\scratch\\|\\\.git\\"

$excludePatterns = $baseExclude
if (-not $IncludeMigrations) {
    $excludePatterns += "|\\migrations\\"
}
if (-not $IncludeVendor) {
    $excludePatterns += "|node_modules|vendor"
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  PIGO v17.0 CLEAN PRODUCTION RELEASE PACKAGER" -ForegroundColor Cyan
Write-Host "  Mode: Zero-Blueprint Leakage | Target: $output" -ForegroundColor Cyan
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
