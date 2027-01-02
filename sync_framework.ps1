# ==============================================================================
# PiGO Framework Auto-Sync & Release Tool (v17.0+ — Portable Edition)
# Menjamin template lokal, seluruh proyek aktif, Global Rules/Skills, plugin.json,
# rules/AGENTS.md, docs/01-05, scripts/init_sdlc_lanes.ps1, repositori GitHub,
# deskripsi About, dan hash SHA256 selalu sinkron 100% secara non-destruktif.
# ==============================================================================

param(
    [string]$Version = "v17.0",
    [string]$ReleaseTitle = "Zero-Admin-Friction, PiGO Sentinel, PiGO Anywhere & Repo Hygiene",
    [string]$TemplateDir = "D:\Data_web\spmi_pemetaan_app\_project_template",
    [string]$ZipDir = "D:\AI-Work-Teams\antigravity"
)

$ErrorActionPreference = "Stop"
Write-Host ">>> Memulai Sinkronisasi PiGO Framework $Version ($ReleaseTitle)..." -ForegroundColor Cyan

$baseDir = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($baseDir)) {
    $baseDir = (Get-Location).Path
}
$globalRoot   = Join-Path $env:USERPROFILE ".gemini\config"
$globalRules  = Join-Path $globalRoot "rules"
$globalSkills = Join-Path $globalRoot "skills"
$zipFileName  = "model_kerja_${Version}_zero_friction_sentinel.zip"
$zipPath      = Join-Path $ZipDir $zipFileName

# 1. Sinkronkan Skills & Template Internal
Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $TemplateDir ".agents\AGENTS.md") -Force
foreach ($sk in @("pico", "pigo-shortcuts")) {
    $dstSk = Join-Path $TemplateDir ".agents\skills\$sk"
    if (Test-Path $dstSk) { Remove-Item $dstSk -Recurse -Force }
    Copy-Item (Join-Path $globalSkills $sk) -Destination $dstSk -Recurse -Force
}

# 2. Kompresi Master Template
if (Test-Path $zipPath) { Remove-Item $zipPath -Force }
Compress-Archive -Path (Join-Path $TemplateDir "*") -DestinationPath $zipPath -Force
$sha256 = (Get-FileHash $zipPath -Algorithm SHA256).Hash
Write-Host ">>> SHA256 Hash: $sha256" -ForegroundColor Green

# 3. Sinkronisasi ke Seluruh Proyek Lokal Aktif (NON-DESTRUKTIF: tidak menimpa claude/STATUS.md, DESIGN.md, docs/, .htaccess, atau build_upload.ps1 yang sudah ada!)
$projectsRoot = Split-Path -Parent (Split-Path -Parent $TemplateDir)
$projectNames = @(
    "spmi_pemetaan_app",
    "SIMPEL",
    "SIMPEL-C",
    "WA_C",
    "pms-hotel",
    "TAS_PWA",
    "SiPAL",
    "survey",
    "dosen",
    "tutor",
    "simulasi_al",
    "PiGO Nexus"
)
foreach ($name in $projectNames) {
    $p = Join-Path $projectsRoot $name
    if (Test-Path $p) {
        Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $p "AGENTS.md") -Force
        if (Test-Path (Join-Path $p ".agents")) {
            Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $p ".agents\AGENTS.md") -Force
        }
        Copy-Item (Join-Path $TemplateDir ".cursorrules") -Destination (Join-Path $p ".cursorrules") -Force
        if (-not (Test-Path (Join-Path $p "DESIGN.md"))) {
            Copy-Item (Join-Path $TemplateDir "DESIGN.md") -Destination (Join-Path $p "DESIGN.md")
        }
        if ((Test-Path (Join-Path $p "index.php")) -or (Test-Path (Join-Path $p "nginx.conf.example"))) {
            Copy-Item (Join-Path $TemplateDir "nginx.conf.example") -Destination (Join-Path $p "nginx.conf.example") -Force
        }
        # Salin template docs/01-05 hanya jika berkas belum ada
        $pDocs = Join-Path $p "docs"
        if (-not (Test-Path $pDocs)) { New-Item -ItemType Directory -Path $pDocs -Force | Out-Null }
        foreach ($docFile in Get-ChildItem (Join-Path $TemplateDir "docs\*.md") -File) {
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
            Copy-Item (Join-Path $TemplateDir "scripts\init_sdlc_lanes.ps1") -Destination $targetSpawner
        }
        Write-Host "    [OK] Proyek tersinkronisasi: $p" -ForegroundColor Gray
    }
}

# 4. Sinkronkan Repositori Git model-kerja-ai
Push-Location $baseDir
try {
    Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $baseDir "AGENTS.md") -Force
    Copy-Item (Join-Path $TemplateDir "DESIGN.md") -Destination (Join-Path $baseDir "DESIGN.md") -Force
    Copy-Item (Join-Path $TemplateDir ".cursorrules") -Destination (Join-Path $baseDir ".cursorrules") -Force
    Copy-Item (Join-Path $TemplateDir ".htaccess") -Destination (Join-Path $baseDir ".htaccess") -Force
    Copy-Item (Join-Path $TemplateDir "nginx.conf.example") -Destination (Join-Path $baseDir "nginx.conf.example") -Force
    Copy-Item (Join-Path $TemplateDir "build_upload.ps1") -Destination (Join-Path $baseDir "build_upload.ps1") -Force

    if (-not (Test-Path (Join-Path $baseDir "claude"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir "claude") -Force | Out-Null }
    Copy-Item (Join-Path $TemplateDir "claude\STATUS.md") -Destination (Join-Path $baseDir "claude\STATUS.md") -Force

    if (-not (Test-Path (Join-Path $baseDir "docs"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir "docs") -Force | Out-Null }
    Copy-Item (Join-Path $TemplateDir "docs\*.md") -Destination (Join-Path $baseDir "docs\") -Force

    if (-not (Test-Path (Join-Path $baseDir "scripts"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir "scripts") -Force | Out-Null }
    Copy-Item (Join-Path $TemplateDir "scripts\init_sdlc_lanes.ps1") -Destination (Join-Path $baseDir "scripts\init_sdlc_lanes.ps1") -Force

    if (-not (Test-Path (Join-Path $baseDir "rules"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir "rules") -Force | Out-Null }
    # rules/AGENTS.md: plain markdown tanpa YAML frontmatter untuk mode Antigravity Plugin
    Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $baseDir "rules\AGENTS.md") -Force
    Copy-Item (Join-Path $globalRules "global-compliance-checker.md") -Destination (Join-Path $baseDir "rules\pigo-global.md") -Force
    Copy-Item (Join-Path $globalRules "pico.md") -Destination (Join-Path $baseDir "rules\pico.md") -Force

    foreach ($sk in @("pico", "pigo-shortcuts")) {
        $repoSk = Join-Path $baseDir "skills\$sk"
        if (Test-Path $repoSk) { Remove-Item $repoSk -Recurse -Force }
        Copy-Item (Join-Path $globalSkills $sk) -Destination $repoSk -Recurse -Force
    }

    # Perbarui SHA256 v17.0 di README.md (baik placeholder maupun hash lama)
    $readmePath = Join-Path $baseDir "README.md"
    $readme = Get-Content $readmePath -Raw -Encoding UTF8
    if ($readme -match '\{\{V17_0_SHA256\}\}') {
        $readme = $readme -replace '\{\{V17_0_SHA256\}\}', $sha256
    } else {
        $readme = $readme -replace '(\|\s*\*\*v17\.0\*\*\s*\|\s*`model_kerja_v17\.0_zero_friction_sentinel\.zip`\s*\|\s*`)[A-F0-9]+(`)', ('${1}' + $sha256 + '${2}')
    }
    [System.IO.File]::WriteAllText($readmePath, $readme, (New-Object System.Text.UTF8Encoding($false)))

    git add -A
    git commit -m "feat($Version): release PiGO Framework $Version — $ReleaseTitle (SHA256: $sha256)"
    git push origin main

    $desc = "PiGO Framework $Version Enterprise (Eff: 2 Jan 2027) — Zero-Admin-Friction, PiGO Sentinel (irfan.palalloi.web.id), PiGO Anywhere (Win/Mac/Linux/Android), Multi-Lane SDLC, AGY CLI 1.6.7, PICO v4.3 & PRF 11-Review"
    gh repo edit ipalalloi/model-kerja-ai --description "$desc"
} finally {
    Pop-Location
}

Write-Host ">>> Selesai! Seluruh ekosistem PiGO Framework $Version telah sinkron 100%!" -ForegroundColor Green
