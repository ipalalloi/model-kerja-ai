# ==============================================================================
# PiGO Framework Auto-Sync & Release Tool (v17.1+ — Autopilot & Cascade Edition)
# Menjamin template lokal, seluruh proyek aktif, Global Rules/Skills, plugin.json,
# pure rules/AGENTS.md, standalone/rules/, sentinel-contract.json, .agents/lane_state.json,
# docs/01-05, scripts/{init_sdlc_lanes.ps1,init_project_repo.*,cascade_lane.*},
# repositori GitHub, deskripsi About, dan hash SHA256 selalu sinkron 100%.
# ==============================================================================

param(
    [string]$Version = "v17.1",
    [string]$ReleaseTitle = "Continuous Lane Autopilot & Auto-Cascade Multi-Lane SDLC",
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
$zipFileName  = "model_kerja_${Version}_autopilot_cascade.zip"
$zipPath      = Join-Path $ZipDir $zipFileName
$updatedUtc   = (Get-Date).ToUniversalTime().ToString("yyyy-MM-dd'T'HH':'mm':'ss'Z'", [System.Globalization.CultureInfo]::InvariantCulture)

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

# 2B. Perbarui sentinel-contract.json sebelum loop proyek (agar proyek seperti Sentinel_ipalalloi mendapat SHA256 terbaru)
$contractPath = Join-Path $baseDir "sentinel-contract.json"
if (Test-Path $contractPath) {
    $contractRaw = Get-Content $contractPath -Raw -Encoding UTF8
    $contract = $contractRaw | ConvertFrom-Json
    $contract.framework_version = $Version
    $contract.release_sha256 = $sha256
    $contract.updated_at = $updatedUtc
    $contractJson = $contract | ConvertTo-Json -Depth 6
    [System.IO.File]::WriteAllText($contractPath, $contractJson + "`n", (New-Object System.Text.UTF8Encoding($false)))
}

# 3. Sinkronisasi ke Seluruh 22 Proyek Lokal Aktif (NON-DESTRUKTIF: tidak menimpa claude/STATUS.md, task.md, working.md, lane_state.json, DESIGN.md, docs/, .htaccess, atau build_upload.ps1 yang sudah ada!)
$projectsRoot = Split-Path -Parent (Split-Path -Parent $TemplateDir)
$projectNames = @(
    # 12 proyek standar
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
    "PiGO Nexus",
    # 10 proyek aktif / terbaru
    "Sentinel_ipalalloi",
    "faip",
    "bimbingan",
    "pembagian_matkul",
    "ppdb",
    "STOCK",
    "WA_Gateway",
    "ecommerce_netizen_palform",
    "PalalloiWebID",
    "Sulbar_Geo_Atlas"
)
foreach ($name in $projectNames) {
    $p = Join-Path $projectsRoot $name
    if (Test-Path $p) {
        Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $p "AGENTS.md") -Force
        $pAgents = Join-Path $p ".agents"
        if (-not (Test-Path $pAgents)) { New-Item -ItemType Directory -Path $pAgents -Force | Out-Null }
        Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $pAgents "AGENTS.md") -Force
        $pLaneState = Join-Path $pAgents "lane_state.json"
        if (-not (Test-Path $pLaneState)) {
            Copy-Item (Join-Path $TemplateDir ".agents\lane_state.json") -Destination $pLaneState
        }
        $pSkills = Join-Path $pAgents "skills"
        if (Test-Path $pSkills) {
            foreach ($sk in @("pico", "pigo-shortcuts")) {
                $dstSk = Join-Path $pSkills $sk
                if (Test-Path $dstSk) { Remove-Item $dstSk -Recurse -Force }
                Copy-Item (Join-Path $globalSkills $sk) -Destination $dstSk -Recurse -Force
            }
        }
        $pContract = Join-Path $p "sentinel-contract.json"
        if ((Test-Path $pContract) -and (Test-Path $contractPath)) {
            Copy-Item $contractPath -Destination $pContract -Force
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
        # Perbarui 5 skrip standar PiGO (bukan skrip kustom milik proyek!) agar dukungan /goal & -StepMode selalu mutakhir
        $pScripts = Join-Path $p "scripts"
        if (-not (Test-Path $pScripts)) { New-Item -ItemType Directory -Path $pScripts -Force | Out-Null }
        foreach ($scName in @("init_sdlc_lanes.ps1", "init_project_repo.ps1", "init_project_repo.sh", "cascade_lane.ps1", "cascade_lane.sh")) {
            $srcSc = Join-Path $TemplateDir "scripts\$scName"
            $dstSc = Join-Path $pScripts $scName
            if (Test-Path $srcSc) {
                Copy-Item $srcSc -Destination $dstSc -Force
            }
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

    if (-not (Test-Path (Join-Path $baseDir ".agents"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir ".agents") -Force | Out-Null }
    Copy-Item (Join-Path $TemplateDir ".agents\lane_state.json") -Destination (Join-Path $baseDir ".agents\lane_state.json") -Force

    if (-not (Test-Path (Join-Path $baseDir "claude"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir "claude") -Force | Out-Null }
    Copy-Item (Join-Path $TemplateDir "claude\STATUS.md") -Destination (Join-Path $baseDir "claude\STATUS.md") -Force

    if (-not (Test-Path (Join-Path $baseDir "docs"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir "docs") -Force | Out-Null }
    Copy-Item (Join-Path $TemplateDir "docs\*.md") -Destination (Join-Path $baseDir "docs\") -Force

    if (-not (Test-Path (Join-Path $baseDir "scripts"))) { New-Item -ItemType Directory -Path (Join-Path $baseDir "scripts") -Force | Out-Null }
    foreach ($scName in @("init_sdlc_lanes.ps1", "init_project_repo.ps1", "init_project_repo.sh", "cascade_lane.ps1", "cascade_lane.sh")) {
        Copy-Item (Join-Path $TemplateDir "scripts\$scName") -Destination (Join-Path $baseDir "scripts\$scName") -Force
    }

    # Pure Antigravity Plugin: folder rules/ HANYA memuat AGENTS.md (plain markdown, bebas frontmatter)
    $repoRulesDir = Join-Path $baseDir "rules"
    if (-not (Test-Path $repoRulesDir)) { New-Item -ItemType Directory -Path $repoRulesDir -Force | Out-Null }
    Copy-Item (Join-Path $TemplateDir "AGENTS.md") -Destination (Join-Path $repoRulesDir "AGENTS.md") -Force
    foreach ($legacyRule in @("pigo-global.md", "pico.md")) {
        $lrPath = Join-Path $repoRulesDir $legacyRule
        if (Test-Path $lrPath) { Remove-Item $lrPath -Force }
    }

    # Berkas standalone ber-frontmatter disimpan rapi di standalone/rules/
    $standaloneRulesDir = Join-Path $baseDir "standalone\rules"
    if (-not (Test-Path $standaloneRulesDir)) { New-Item -ItemType Directory -Path $standaloneRulesDir -Force | Out-Null }
    Copy-Item (Join-Path $globalRules "global-compliance-checker.md") -Destination (Join-Path $standaloneRulesDir "pigo-global.md") -Force
    Copy-Item (Join-Path $globalRules "pico.md") -Destination (Join-Path $standaloneRulesDir "pico.md") -Force

    foreach ($sk in @("pico", "pigo-shortcuts")) {
        $repoSk = Join-Path $baseDir "skills\$sk"
        if (Test-Path $repoSk) { Remove-Item $repoSk -Recurse -Force }
        Copy-Item (Join-Path $globalSkills $sk) -Destination $repoSk -Recurse -Force
    }

    # Perbarui SHA256 v17.1 di README.md & releases/README.md
    foreach ($mdRel in @("README.md", "releases\README.md")) {
        $mdPath = Join-Path $baseDir $mdRel
        if (Test-Path $mdPath) {
            $md = Get-Content $mdPath -Raw -Encoding UTF8
            if ($md -match '\{\{V17_1_SHA256\}\}') {
                $md = $md -replace '\{\{V17_1_SHA256\}\}', $sha256
            } else {
                $md = $md -replace '(\|\s*\*\*v17\.1\*\*\s*\|\s*`model_kerja_v17\.1_autopilot_cascade\.zip`\s*\|\s*`)[A-F0-9]+(`)', ('${1}' + $sha256 + '${2}')
            }
            [System.IO.File]::WriteAllText($mdPath, $md, (New-Object System.Text.UTF8Encoding($false)))
        }
    }

    # sentinel-contract.json sudah diperbarui pada Langkah 2B sebelum loop proyek.

    git add -A
    git commit -m "feat($Version): release PiGO Framework $Version — $ReleaseTitle (SHA256: $sha256)"
    git push origin main

    $desc = "PiGO Framework $Version Enterprise (Eff: 2 Jan 2027) — Continuous Lane Autopilot, Auto-Cascade Multi-Lane, Pure Plugin, Auto-Private Repo, PiGO Sentinel & PICO v4.3"
    gh repo edit ipalalloi/model-kerja-ai --description "$desc"
} finally {
    Pop-Location
}

Write-Host ">>> Selesai! Seluruh ekosistem PiGO Framework $Version telah sinkron 100%!" -ForegroundColor Green
