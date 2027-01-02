# ==============================================================================
# PiGO Framework v17.1 — Multi-Lane SDLC Conversation Spawner (Idempotent)
# Membuat ruang chat terstruktur di Google Antigravity lewat ConversationService
# lokal (HTTP+JSON). Aman dijalankan berulang kali (tanpa duplikat lane).
# ==============================================================================

param(
    [string]$ProjectTag = "",
    [ValidateSet("full", "lean")]
    [string]$Mode = "full",
    [string]$DefaultModel = "flash",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

# 1. Tentukan tag proyek & slug aman
if ([string]::IsNullOrWhiteSpace($ProjectTag)) {
    $rawName = Split-Path -Leaf (Get-Location).Path
    $ProjectTag = ($rawName -replace '[^A-Za-z0-9\-_]', '').ToUpper()
    if ($ProjectTag.Length -gt 14) { $ProjectTag = $ProjectTag.Substring(0, 14) }
    if ([string]::IsNullOrWhiteSpace($ProjectTag)) { $ProjectTag = "PROJ" }
} else {
    $ProjectTag = ($ProjectTag -replace '[^A-Za-z0-9\-_]', '').ToUpper()
    if ([string]::IsNullOrWhiteSpace($ProjectTag)) { $ProjectTag = "PROJ" }
}
$slug = $ProjectTag.ToLower()

# 2. Daftar jalur kerja (Lane) sesuai mode
if ($Mode -eq "full") {
    $lanes = @(
        @{ Key = "00-HUB";          Title = "[$ProjectTag] 00-HUB";          Owner = "claude/STATUS.md, .agents/task.md, AGENTS.md";               Role = "Koordinator status, keputusan & Kartu Serah Terima 5-field" },
        @{ Key = "01-RANCANGAN";    Title = "[$ProjectTag] 01-RANCANGAN";    Owner = "docs/01_RANCANGAN_ADR.md, DESIGN.md";                        Role = "Arsitektur, ADR, & token visual Anti-Slop" },
        @{ Key = "02-SPEC-DIAGRAM"; Title = "[$ProjectTag] 02-SPEC-DIAGRAM"; Owner = "docs/02_PRD_SRS.md, docs/03_DIAGRAMS.md";                    Role = "PRD/SRS (REQ-xxx) & Mermaid (DFD/Flow/ERD/Sequence/State)" },
        @{ Key = "03-DEV";          Title = "[$ProjectTag] 03-DEV";          Owner = "src/, app/, tests/ (branch feat/...)";                       Role = "Implementasi fitur (Orchestrator Neon -> Helium)" },
        @{ Key = "04-FIX-UAT";      Title = "[$ProjectTag] 04-FIX-UAT";      Owner = "docs/04_UAT_LOG.md & bugfix (branch fix/...)";               Role = "Pengujian TC-xxx, bugfix & pemisahan bukti LOKAL vs LIVE" },
        @{ Key = "05-PROD";         Title = "[$ProjectTag] 05-PROD";         Owner = "deploy/, RELEASE_MANIFEST.md, docs/05_DEPLOY_LOG.md";        Role = "Preflight, Patch-Overlay, rollback & gate rilis OWNER GO" }
    )
} else {
    $lanes = @(
        @{ Key = "01-SPEC";    Title = "[$ProjectTag] 01-SPEC";    Owner = "docs/01-03, DESIGN.md";                                    Role = "Rancangan, ADR, PRD/SRS & diagram Mermaid" },
        @{ Key = "02-DEV-FIX"; Title = "[$ProjectTag] 02-DEV-FIX"; Owner = "src/, app/, tests/, docs/04_UAT_LOG.md";                   Role = "Implementasi fitur, bugfix & UAT TC-xxx" },
        @{ Key = "03-PROD";    Title = "[$ProjectTag] 03-PROD";    Owner = "deploy/, RELEASE_MANIFEST.md, docs/05_DEPLOY_LOG.md";      Role = "Preflight, Patch-Overlay, rollback & rilis live" }
    )
}

function Show-StarterCards {
    param([string]$Reason)
    Write-Host ""
    Write-Host ">>> Mode Fallback Kartu Pembuka Chat ($Reason)" -ForegroundColor Yellow
    Write-Host "    Salin judul & instruksi awal di bawah ini ke chat baru Antigravity:" -ForegroundColor Gray
    Write-Host ""
    foreach ($lane in $lanes) {
        Write-Host ("  - {0}" -f $lane.Title) -ForegroundColor Cyan
        Write-Host ("    Single-Writer : {0}" -f $lane.Owner) -ForegroundColor Gray
        Write-Host ("    Autopilot (Default): /goal pigo run | Lane {0} ({1}). Baca .agents/lane_state.json, claude/STATUS.md & .agents/task.md. Jalankan beruntun seluruh TASK-xxx [ ] tanpa berhenti per task (checkpoint tiap 2-3 task)." -f $lane.Key, $lane.Role) -ForegroundColor DarkGray
        Write-Host ("    Per-Task (Opsi)    : pigo step | Lane {0} ({1}). Kerjakan tepat 1 task berikutnya, verifikasi, lalu berhenti untuk review." -f $lane.Key, $lane.Role) -ForegroundColor DarkGray
    }
    Write-Host ""
}

Write-Host ">>> PiGO v17.1 Multi-Lane SDLC Spawner — Project: [$ProjectTag] | Mode: $Mode | DryRun: $DryRun" -ForegroundColor Cyan

if ($DryRun) {
    Show-StarterCards -Reason "DryRun — tidak memanggil ConversationService"
    exit 0
}

# 3. Cek environment Antigravity Language Server (tanpa token hardcoded)
$lsAddr = $env:ANTIGRAVITY_LS_ADDRESS
$csrf = $env:ANTIGRAVITY_CSRF_TOKEN
$projectId = $env:ANTIGRAVITY_PROJECT_ID

if ([string]::IsNullOrWhiteSpace($lsAddr) -or [string]::IsNullOrWhiteSpace($csrf)) {
    Show-StarterCards -Reason "ANTIGRAVITY_LS_ADDRESS / ANTIGRAVITY_CSRF_TOKEN tidak tersedia di shell ini"
    exit 0
}

$baseUrl = "http://$lsAddr/product.v1.ConversationService"
$headers = @{
    "Content-Type"             = "application/json"
    "Connect-Protocol-Version" = "1"
    "x-antigravity-csrf-token" = $csrf
}

try {
    # 4. ListConversations (idempotent check)
    $listPayload = @{
        pageSize        = 100
        includeArchived = $false
        tags            = @("pigo-sdlc", $slug)
    }
    if (-not [string]::IsNullOrWhiteSpace($projectId)) {
        $listPayload["projectId"] = $projectId
    }
    $listBody = $listPayload | ConvertTo-Json -Depth 5
    $listResp = Invoke-RestMethod -Method Post -Uri "$baseUrl/ListConversations" -Headers $headers -Body $listBody -TimeoutSec 10

    $existingTitles = @()
    if ($null -ne $listResp.conversations) {
        foreach ($c in $listResp.conversations) {
            if ($null -ne $c.annotations -and -not [string]::IsNullOrWhiteSpace($c.annotations.title)) {
                $existingTitles += $c.annotations.title
            } elseif ($null -ne $c.state -and -not [string]::IsNullOrWhiteSpace($c.state.summary)) {
                $existingTitles += $c.state.summary
            }
        }
    }

    # 5. CreateConversation untuk lane yang belum ada
    $created = 0
    $skipped = 0
    foreach ($lane in $lanes) {
        if ($existingTitles -contains $lane.Title) {
            Write-Host ("    [SKIP] Sudah ada: {0}" -f $lane.Title) -ForegroundColor DarkGray
            $skipped++
            continue
        }

        $createPayload = @{
            title = $lane.Title
            model = $DefaultModel
            tags  = @("pigo-sdlc", $slug)
        }
        if (-not [string]::IsNullOrWhiteSpace($projectId)) {
            $createPayload["projectId"] = $projectId
        }
        $createBody = $createPayload | ConvertTo-Json -Depth 5
        $null = Invoke-RestMethod -Method Post -Uri "$baseUrl/CreateConversation" -Headers $headers -Body $createBody -TimeoutSec 10
        Write-Host ("    [OK] Lane dibuat: {0} (Owner: {1})" -f $lane.Title, $lane.Owner) -ForegroundColor Green
        $created++
    }

    Write-Host ">>> Selesai! Dibuat: $created | Dilewati (sudah ada): $skipped | Tag: pigo-sdlc, $slug" -ForegroundColor Green
} catch {
    Write-Host (">>> Gagal menghubungi ConversationService lokal: {0}" -f $_.Exception.Message) -ForegroundColor Yellow
    Show-StarterCards -Reason "Endpoint lokal tidak terjangkau atau diblokir sandbox"
    exit 0
}
