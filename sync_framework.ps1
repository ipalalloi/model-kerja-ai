# ==============================================================================
# PiGO Framework Auto-Sync & Release Tool (v17.0+)
# Menjamin template lokal, seluruh proyek aktif, Global Rules/Skills, docs/01-05,
# scripts/init_sdlc_lanes.ps1, repositori GitHub, deskripsi About, dan hash SHA256
# selalu sinkron 100% secara non-destruktif.
# ==============================================================================

param(
    [string]$Version = "v17.0",
    [string]$ReleaseTitle = "Zero-Admin-Friction, PiGO Sentinel Protection, AGY 1.6.7 & Repo Hygiene"
)

$ErrorActionPreference = "Stop"
Write-Host ">>> Memulai Sinkronisasi PiGO Framework $Version ($ReleaseTitle)..." -ForegroundColor Cyan

$baseDir = "D:\AI-Work-Teams\antigravity\model-kerja-ai"
$templateDir = "D:\Data_web\spmi_pemetaan_app\_project_template"
$globalRules = "C:\Users\IPalalloi\.gemini\config\rules"
$globalSkills = "C:\Users\IPalalloi\.gemini\config\skills"
$zipPath = "D:\AI-Work-Teams\antigravity\model_kerja_${Version}_zero_friction_sentinel.zip"

# 1. Sinkronkan Skills & Template Internal
Copy-Item "$templateDir\AGENTS.md" -Destination "$templateDir\.agents\AGENTS.md" -Force
foreach ($sk in @("pico", "pigo-shortcuts")) {
    if (Test-Path "$templateDir\.agents\skills\$sk") { Remove-Item "$templateDir\.agents\skills\$sk" -Recurse -Force }
    Copy-Item "$globalSkills\$sk" -Destination "$templateDir\.agents\skills\$sk" -Recurse -Force
}

# 2. Kompresi Master Template
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
Compress-Archive -Path "$templateDir\*" -DestinationPath $zipPath -Force
$sha256 = (Get-FileHash $zipPath -Algorithm SHA256).Hash
Write-Host ">>> SHA256 Hash: $sha256" -ForegroundColor Green

# 3. Sinkronisasi ke Seluruh Proyek Lokal Aktif (NON-DESTRUKTIF: tidak menimpa claude/STATUS.md, DESIGN.md, docs/, .htaccess, atau build_upload.ps1 yang sudah ada!)
$projects = @(
    "D:\Data_web\spmi_pemetaan_app",
    "D:\Data_web\SIMPEL",
    "D:\Data_web\SIMPEL-C",
    "D:\Data_web\WA_C",
    "D:\Data_web\pms-hotel",
    "D:\Data_web\TAS_PWA",
    "D:\Data_web\SiPAL",
    "D:\Data_web\survey",
    "D:\Data_web\dosen",
    "D:\Data_web\tutor",
    "D:\Data_web\simulasi_al",
    "D:\Data_web\PiGO Nexus"
)
foreach ($p in $projects) {
    if (Test-Path $p) {
        Copy-Item "$templateDir\AGENTS.md" -Destination (Join-Path $p "AGENTS.md") -Force
        if (Test-Path (Join-Path $p ".agents")) {
            Copy-Item "$templateDir\AGENTS.md" -Destination (Join-Path $p ".agents\AGENTS.md") -Force
        }
        Copy-Item "$templateDir\.cursorrules" -Destination (Join-Path $p ".cursorrules") -Force
        if (-not (Test-Path (Join-Path $p "DESIGN.md"))) {
            Copy-Item "$templateDir\DESIGN.md" -Destination (Join-Path $p "DESIGN.md")
        }
        if ((Test-Path (Join-Path $p "index.php")) -or (Test-Path (Join-Path $p "nginx.conf.example"))) {
            Copy-Item "$templateDir\nginx.conf.example" -Destination (Join-Path $p "nginx.conf.example") -Force
        }
        # Salin template docs/01-05 hanya jika berkas belum ada
        $pDocs = Join-Path $p "docs"
        if (-not (Test-Path $pDocs)) { New-Item -ItemType Directory -Path $pDocs -Force | Out-Null }
        foreach ($docFile in Get-ChildItem "$templateDir\docs\*.md" -File) {
            $targetDoc = Join-Path $pDocs $docFile.Name
            if (-not (Test-Path $targetDoc)) {
                Copy-Item $docFile.FullName -Destination $targetDoc
            }
        }
        # Salin scripts/init_sdlc_lanes.ps1 hanya jika belum ada
        $pScripts = Join-Path $p "scripts"
        if (-not (Test-Path $pScripts)) { New-Item -ItemType Directory -Path $pScripts -Force | Out-Null }
        $targetSpawner = Join-Path $pScripts "init_sdlc_lanes.ps1"
        if (-not (Test-Path $targetSpawner)) {
            Copy-Item "$templateDir\scripts\init_sdlc_lanes.ps1" -Destination $targetSpawner
        }
        Write-Host "    [OK] Proyek tersinkronisasi: $p" -ForegroundColor Gray
    }
}

# 4. Sinkronkan Repositori Git model-kerja-ai
Push-Location $baseDir
try {
    Copy-Item "$templateDir\AGENTS.md" -Destination "$baseDir\AGENTS.md" -Force
    Copy-Item "$templateDir\DESIGN.md" -Destination "$baseDir\DESIGN.md" -Force
    Copy-Item "$templateDir\.cursorrules" -Destination "$baseDir\.cursorrules" -Force
    Copy-Item "$templateDir\.htaccess" -Destination "$baseDir\.htaccess" -Force
    Copy-Item "$templateDir\nginx.conf.example" -Destination "$baseDir\nginx.conf.example" -Force
    Copy-Item "$templateDir\build_upload.ps1" -Destination "$baseDir\build_upload.ps1" -Force

    if (-not (Test-Path "$baseDir\claude")) { New-Item -ItemType Directory -Path "$baseDir\claude" -Force | Out-Null }
    Copy-Item "$templateDir\claude\STATUS.md" -Destination "$baseDir\claude\STATUS.md" -Force

    if (-not (Test-Path "$baseDir\docs")) { New-Item -ItemType Directory -Path "$baseDir\docs" -Force | Out-Null }
    Copy-Item "$templateDir\docs\*.md" -Destination "$baseDir\docs\" -Force

    if (-not (Test-Path "$baseDir\scripts")) { New-Item -ItemType Directory -Path "$baseDir\scripts" -Force | Out-Null }
    Copy-Item "$templateDir\scripts\init_sdlc_lanes.ps1" -Destination "$baseDir\scripts\init_sdlc_lanes.ps1" -Force

    Copy-Item "$globalRules\global-compliance-checker.md" -Destination "$baseDir\rules\pigo-global.md" -Force
    Copy-Item "$globalRules\pico.md" -Destination "$baseDir\rules\pico.md" -Force
    foreach ($sk in @("pico", "pigo-shortcuts")) {
        if (Test-Path "$baseDir\skills\$sk") { Remove-Item "$baseDir\skills\$sk" -Recurse -Force }
        Copy-Item "$globalSkills\$sk" -Destination "$baseDir\skills\$sk" -Recurse -Force
    }

    $readme = Get-Content "$baseDir\README.md" -Raw -Encoding UTF8
    $readme = $readme -replace '\{\{V17_0_SHA256\}\}', $sha256
    [System.IO.File]::WriteAllText("$baseDir\README.md", $readme, (New-Object System.Text.UTF8Encoding($false)))

    git add -A
    git commit -m "feat($Version): release PiGO Framework $Version — $ReleaseTitle (SHA256: $sha256)"
    git push origin main

    $desc = "PiGO Framework $Version Enterprise (Eff: 2 Jan 2027) — Zero-Admin-Friction, PiGO Sentinel (irfan.palalloi.web.id), Multi-Lane SDLC, AGY CLI 1.6.7, Gemini 4 Quartet, PICO v4.3 & PRF 11-Review"
    gh repo edit ipalalloi/model-kerja-ai --description "$desc"
} finally {
    Pop-Location
}

Write-Host ">>> Selesai! Seluruh ekosistem PiGO Framework $Version telah sinkron 100%!" -ForegroundColor Green
