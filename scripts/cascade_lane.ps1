# ==============================================================================
# PiGO Framework v17.1 — Auto-Cascade Multi-Lane Synchronizer (Windows PS 5.1+)
# Menyelaraskan perubahan lintas lane (01-SPEC -> 02-DEV-FIX -> 03-PROD) melalui
# SSOT .agents/lane_state.json dan opsional Auto-Spawn via ConversationService.
# ==============================================================================

param(
    [Parameter(Mandatory = $true)]
    [ValidateSet("spec", "dev")]
    [string]$FromLane,
    [string]$ProjectTag = "",
    [string]$Summary = "",
    [string[]]$ChangedFiles = @(),
    [string[]]$ImpactedTasks = @(),
    [string]$StatePath = ".agents\lane_state.json",
    [string]$DefaultModel = "flash",
    [switch]$StepMode,
    [switch]$AutoSpawn,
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

# 2. Muat state saat ini (atau inisialisasi default di memori)
$state = [ordered]@{
    schema_version      = "1.0"
    mode                = "lean"
    auto_cascade        = $true
    max_cascade_depth   = 3
    spec_rev            = 0
    dev_rev             = 0
    prod_rev            = 0
    dev_synced_spec_rev = 0
    prod_synced_dev_rev = 0
    cascade_depth       = 0
    last_event          = [ordered]@{
        from_lane      = ""
        target_lane    = ""
        summary        = ""
        changed_files  = @()
        impacted_tasks = @()
        updated_at     = ""
    }
}

if (Test-Path $StatePath) {
    $loaded = Get-Content $StatePath -Raw -Encoding UTF8 | ConvertFrom-Json
    $state.schema_version      = if ($loaded.schema_version) { [string]$loaded.schema_version } else { "1.0" }
    $state.mode                = if ($loaded.mode) { [string]$loaded.mode } else { "lean" }
    $state.auto_cascade        = if ($null -ne $loaded.auto_cascade) { [bool]$loaded.auto_cascade } else { $true }
    $state.max_cascade_depth   = if ($null -ne $loaded.max_cascade_depth) { [int]$loaded.max_cascade_depth } else { 3 }
    $state.spec_rev            = [int]$loaded.spec_rev
    $state.dev_rev             = [int]$loaded.dev_rev
    $state.prod_rev            = [int]$loaded.prod_rev
    $state.dev_synced_spec_rev = [int]$loaded.dev_synced_spec_rev
    $state.prod_synced_dev_rev = [int]$loaded.prod_synced_dev_rev
    $state.cascade_depth       = [int]$loaded.cascade_depth
}

# 3. Hitung revisi & susun prompt autopilot untuk lane target
$nowUtc = (Get-Date).ToUniversalTime().ToString("yyyy-MM-dd'T'HH':'mm':'ss'Z'", [System.Globalization.CultureInfo]::InvariantCulture)
$nextDepth = $state.cascade_depth + 1
$cleanSummary = if ([string]::IsNullOrWhiteSpace($Summary)) { "Perubahan upstream dari lane $FromLane" } else { $Summary }

if ($FromLane -eq "spec") {
    $nextRev = $state.spec_rev + 1
    $state.spec_rev = $nextRev
    $targetLane = "02-DEV-FIX"
    $chatTitle = "[$ProjectTag] 02-DEV-FIX · Sync r$nextRev"
    if ($StepMode) {
        $autopilotPrompt = "pigo step | [CASCADE PER-TASK r$nextRev dari 01-SPEC] Baca .agents/lane_state.json, claude/STATUS.md, .agents/task.md, dan docs/01-03. Ringkasan delta: $cleanSummary. Kerjakan TEPAT 1 TASK-xxx [ ] terdampak berikutnya, jalankan uji, perbarui claude/STATUS.md & .agents/task.md, lalu berhenti untuk review pengguna."
    } else {
        $autopilotPrompt = "/goal pigo run | [AUTO-CASCADE r$nextRev dari 01-SPEC] Baca .agents/lane_state.json, claude/STATUS.md, .agents/task.md, dan docs/01-03. Ringkasan delta: $cleanSummary. Eksekusi beruntun seluruh TASK-xxx berstatus [ ] yang terdampak TANPA berhenti konfirmasi per task (checkpoint claude/STATUS.md & .agents/task.md tiap 2-3 task). Berhenti hanya jika menyentuh Hard Boundary/kritis, error berulang >2x, atau instruksi baru pengguna. Setelah seluruh task & uji selesai (0 gagal), perbarui dev_synced_spec_rev=$nextRev dan jalankan: pigo cascade dev."
    }
} else {
    $nextRev = $state.dev_rev + 1
    $state.dev_rev = $nextRev
    $targetLane = "03-PROD"
    $chatTitle = "[$ProjectTag] 03-PROD · Sync r$nextRev"
    if ($StepMode) {
        $autopilotPrompt = "pigo step | [CASCADE PER-TASK r$nextRev dari 02-DEV-FIX] Baca .agents/lane_state.json, claude/STATUS.md, dan docs/04_UAT_LOG.md. Ringkasan delta: $cleanSummary. Jalankan 1 langkah preflight/audit Zero-Blueprint berikutnya, catat ke docs/05_DEPLOY_LOG.md, lalu berhenti untuk review (tetap wajib OWNER GO sebelum live)."
    } else {
        $autopilotPrompt = "/goal pigo preflight | [AUTO-CASCADE r$nextRev dari 02-DEV-FIX] Baca .agents/lane_state.json, claude/STATUS.md, dan docs/04_UAT_LOG.md. Ringkasan delta: $cleanSummary. Jalankan pigo preflight, audit Zero-Blueprint Leakage, siapkan paket Patch-Overlay (check -> apply -> verify -> rollback, SHA256SUMS), catat ke docs/05_DEPLOY_LOG.md, dan perbarui prod_synced_dev_rev=$nextRev. WAJIB BERHENTI di Gate OWNER GO — DILARANG auto-deploy atau mutasi server live tanpa persetujuan eksplisit pemilik."
    }
}

$state.cascade_depth = $nextDepth
$state.last_event = [ordered]@{
    from_lane      = $FromLane
    target_lane    = $targetLane
    summary        = $cleanSummary
    changed_files  = @($ChangedFiles)
    impacted_tasks = @($ImpactedTasks)
    updated_at     = $nowUtc
}

$depthExceeded = ($nextDepth -gt $state.max_cascade_depth)

Write-Host ">>> PiGO v17.1 Auto-Cascade | Project: [$ProjectTag] | $FromLane -> $targetLane (r$nextRev) | Depth: $nextDepth/$($state.max_cascade_depth) | DryRun: $DryRun" -ForegroundColor Cyan

if ($DryRun) {
    Write-Host "  [DRY-RUN] State Path : $StatePath" -ForegroundColor Gray
    Write-Host "  [DRY-RUN] Chat Title : $chatTitle" -ForegroundColor Cyan
    Write-Host "  [DRY-RUN] AutoSpawn  : $AutoSpawn (depth_exceeded=$depthExceeded)" -ForegroundColor Gray
    Write-Host "  [DRY-RUN] Prompt     : $autopilotPrompt" -ForegroundColor DarkGray
    Write-Host "  [DRY-RUN] New State  :" -ForegroundColor Gray
    Write-Host ($state | ConvertTo-Json -Depth 5)
    exit 0
}

# 4. Tulis .agents/lane_state.json (atomik/aman)
$stateDir = Split-Path -Parent $StatePath
if (-not [string]::IsNullOrWhiteSpace($stateDir) -and -not (Test-Path $stateDir)) {
    New-Item -ItemType Directory -Path $stateDir -Force | Out-Null
}
$jsonOut = ($state | ConvertTo-Json -Depth 5) + "`n"
[System.IO.File]::WriteAllText($StatePath, $jsonOut, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "  [OK] State diperbarui: $StatePath ($FromLane rev=$nextRev)" -ForegroundColor Green

# 5. Anti-loop guard & Auto-Spawn via ConversationService
if (-not $AutoSpawn) {
    Write-Host "  [INFO] AutoSpawn tidak aktif. Buka lane '$targetLane' atau jalankan kembali dengan -AutoSpawn." -ForegroundColor Gray
    Write-Host "  Prompt siap-tempel: $autopilotPrompt" -ForegroundColor DarkGray
    exit 0
}

if (-not $state.auto_cascade) {
    Write-Host "  [SKIP] auto_cascade=false di $StatePath. Tidak memicu chat baru." -ForegroundColor Yellow
    exit 0
}

if ($depthExceeded) {
    Write-Host "  [STOP] Anti-Loop Guard: cascade_depth ($nextDepth) > max_cascade_depth ($($state.max_cascade_depth)). AutoSpawn dihentikan; reset cascade_depth setelah tinjauan manual." -ForegroundColor Yellow
    exit 0
}

$lsAddr = $env:ANTIGRAVITY_LS_ADDRESS
$csrf = $env:ANTIGRAVITY_CSRF_TOKEN
$projectId = $env:ANTIGRAVITY_PROJECT_ID

if ([string]::IsNullOrWhiteSpace($lsAddr) -or [string]::IsNullOrWhiteSpace($csrf)) {
    Write-Host "  [FALLBACK] ANTIGRAVITY_LS_ADDRESS / ANTIGRAVITY_CSRF_TOKEN tidak tersedia di shell ini." -ForegroundColor Yellow
    Write-Host "  Judul Chat Target : $chatTitle" -ForegroundColor Cyan
    Write-Host "  Prompt Siap-Tempel: $autopilotPrompt" -ForegroundColor DarkGray
    exit 0
}

$baseUrl = "http://$lsAddr/product.v1.ConversationService"
$headers = @{
    "Content-Type"             = "application/json"
    "Connect-Protocol-Version" = "1"
    "x-antigravity-csrf-token" = $csrf
}

$payload = @{
    title  = $chatTitle
    model  = $DefaultModel
    tags   = @("pigo-sdlc", $slug, "cascade")
    prompt = @(@{ text = $autopilotPrompt })
}
if (-not [string]::IsNullOrWhiteSpace($projectId)) {
    $payload["projectId"] = $projectId
}

try {
    $body = $payload | ConvertTo-Json -Depth 6
    $null = Invoke-RestMethod -Method Post -Uri "$baseUrl/CreateConversation" -Headers $headers -Body $body -TimeoutSec 10
    Write-Host "  [OK] Auto-Cascade memicu chat baru: $chatTitle" -ForegroundColor Green
} catch {
    Write-Host ("  [FALLBACK] Gagal menghubungi ConversationService lokal: {0}" -f $_.Exception.Message) -ForegroundColor Yellow
    Write-Host "  Judul Chat Target : $chatTitle" -ForegroundColor Cyan
    Write-Host "  Prompt Siap-Tempel: $autopilotPrompt" -ForegroundColor DarkGray
    exit 0
}
