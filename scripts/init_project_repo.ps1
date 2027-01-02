# ==============================================================================
# PiGO Framework v17.1 — Auto-Private GitHub Repo Initializer (Windows PS 5.1+)
# Membuat proyek baru / menginisialisasi proyek lokal + GitHub repo PRIVAT
# otomatis dengan pengaman .gitignore & Secret Guard (nol .env ter-push).
# ==============================================================================

param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectName,
    [string]$Owner = "ipalalloi",
    [string]$TargetDir = "",
    [ValidateSet("lean", "full", "none")]
    [string]$LanesMode = "lean",
    [string]$Description = "",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"

# 1. Sanitasi & validasi slug repo
$slug = ($ProjectName.ToLower() -replace '[^a-z0-9\-_]+', '-').Trim('-')
if ($slug -notmatch '^[a-z0-9][a-z0-9\-_]{1,62}$') {
    throw "Nama proyek '$ProjectName' menghasilkan slug tidak valid ('$slug'). Gunakan huruf/angka/strip (2-63 karakter)."
}

# 2. Tentukan direktori target
$currentDir = (Get-Location).Path
$currentLeaf = (Split-Path -Leaf $currentDir).ToLower()
if ([string]::IsNullOrWhiteSpace($TargetDir)) {
    if ($currentLeaf -eq $slug) {
        $TargetDir = $currentDir
    } else {
        $TargetDir = Join-Path $currentDir $slug
    }
}

$repoFullName = "$Owner/$slug"
$newRepoUrl = "https://github.com/new?owner=$Owner&name=$slug&visibility=private"

Write-Host ">>> PiGO v17.1 Auto-Private Repo Initializer" -ForegroundColor Cyan
Write-Host ("    Slug   : {0}" -f $slug) -ForegroundColor Gray
Write-Host ("    Target : {0}" -f $TargetDir) -ForegroundColor Gray
Write-Host ("    GitHub : {0} (PRIVATE)" -f $repoFullName) -ForegroundColor Gray
Write-Host ("    Lanes  : {0} | DryRun: {1}" -f $LanesMode, $DryRun) -ForegroundColor Gray

# 3. Pola wajib .gitignore (cegah kebocoran rahasia & artefak besar)
$requiredIgnore = @(
    ".env",
    ".env.*",
    "!.env.example",
    "*.key",
    "*.pem",
    "backups/",
    "uploads/",
    "dist_upload_*.zip"
)

if ($DryRun) {
    Write-Host ""
    Write-Host ">>> [DRY-RUN] Rencana tindakan (tidak ada mutasi disk / GitHub):" -ForegroundColor Yellow
    Write-Host ("  1. Pastikan direktori target ada: {0}" -f $TargetDir) -ForegroundColor Gray
    Write-Host ("  2. Pastikan .gitignore memuat: {0}" -f ($requiredIgnore -join ", ")) -ForegroundColor Gray
    Write-Host "  3. Jalankan git init -b main (bila belum ada .git)" -ForegroundColor Gray
    Write-Host "  4. Secret Guard: gagalkan jika ada .env / .env.* (kecuali .env.example) ter-stage" -ForegroundColor Gray
    Write-Host ("  5. Cek gh auth & gh repo view {0}; bila belum ada jalankan:" -f $repoFullName) -ForegroundColor Gray
    $descArg = if (-not [string]::IsNullOrWhiteSpace($Description)) { " --description `"$Description`"" } else { "" }
    Write-Host ("     gh repo create {0} --private --source=. --remote=origin --push{1}" -f $repoFullName, $descArg) -ForegroundColor Cyan
    Write-Host ("     (Fallback bila gh tidak tersedia: {0})" -f $newRepoUrl) -ForegroundColor DarkGray
    if ($LanesMode -ne "none") {
        $spawner = Join-Path $TargetDir "scripts\init_sdlc_lanes.ps1"
        if (-not (Test-Path $spawner) -and -not [string]::IsNullOrWhiteSpace($PSScriptRoot)) {
            $spawner = Join-Path $PSScriptRoot "init_sdlc_lanes.ps1"
        }
        Write-Host ("  6. Panggil init_sdlc_lanes.ps1 -ProjectTag {0} -Mode {1} -DryRun" -f $slug.ToUpper(), $LanesMode) -ForegroundColor Gray
        if (Test-Path $spawner) {
            powershell -ExecutionPolicy Bypass -File $spawner -ProjectTag $slug.ToUpper() -Mode $LanesMode -DryRun
        }
    }
    Write-Host ">>> [DRY-RUN] Selesai." -ForegroundColor Green
    exit 0
}

# 4. Pastikan direktori target tersedia
if (-not (Test-Path $TargetDir)) {
    New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
    Write-Host "  [OK] Direktori dibuat: $TargetDir" -ForegroundColor Green
}

Push-Location $TargetDir
try {
    # 5. Pastikan .gitignore lengkap
    $gitignorePath = Join-Path $TargetDir ".gitignore"
    $existingLines = @()
    if (Test-Path $gitignorePath) {
        $existingLines = @(Get-Content $gitignorePath -Encoding UTF8)
    }
    $toAdd = @()
    foreach ($pat in $requiredIgnore) {
        if ($existingLines -notcontains $pat) {
            $toAdd += $pat
        }
    }
    if ($toAdd.Count -gt 0) {
        $header = if ($existingLines.Count -eq 0) { @("# PiGO v17.0 Auto-Private Repo Guard") } else { @("", "# PiGO v17.0 Auto-Private Repo Guard") }
        $newContent = @($existingLines) + $header + $toAdd
        [System.IO.File]::WriteAllLines($gitignorePath, $newContent, (New-Object System.Text.UTF8Encoding($false)))
        Write-Host ("  [OK] .gitignore diperbarui (+{0} pola)" -f $toAdd.Count) -ForegroundColor Green
    }

    # 6. Inisialisasi Git (idempotent)
    if (-not (Test-Path ".git")) {
        git init -b main | Out-Null
        Write-Host "  [OK] git init -b main" -ForegroundColor Green
    }

    # 7. Pre-push Secret Guard (fail-closed)
    git add -A
    $stagedFiles = @(git diff --cached --name-only 2>$null)
    $secretHits = @($stagedFiles | Where-Object {
        ($_ -match '(^|/)(\.env(\..+)?)$') -and ($_ -notmatch '(^|/)\.env\.example$')
    })
    if ($secretHits.Count -gt 0) {
        git reset -q HEAD -- $secretHits 2>$null
        throw "SECRET GUARD GAGAL: berkas .env terdeteksi akan di-commit ($($secretHits -join ', ')). Hapus/perbaiki .gitignore sebelum push!"
    }

    # 8. Commit awal hanya jika belum ada HEAD
    $hasCommit = $false
    git rev-parse --verify HEAD *> $null
    if ($LASTEXITCODE -eq 0) { $hasCommit = $true }
    if (-not $hasCommit) {
        if ($stagedFiles.Count -eq 0) {
            # Buat placeholder README.md minimal agar commit awal selalu valid
            "# $ProjectName`n`nDikelola dengan PiGO Framework v17.0 (Repo Privat)." | Set-Content -Path "README.md" -Encoding UTF8
            git add README.md
        }
        git commit -m "chore(init): bootstrap private repository with PiGO v17.0" | Out-Null
        Write-Host "  [OK] Commit awal dibuat" -ForegroundColor Green
    }

    # 9. Hubungkan / buat repo GitHub PRIVAT via gh CLI
    $hasOrigin = $false
    $originUrl = git remote get-url origin 2>$null
    if ($LASTEXITCODE -eq 0 -and -not [string]::IsNullOrWhiteSpace($originUrl)) {
        $hasOrigin = $true
        Write-Host ("  [SKIP] Remote origin sudah ada: {0}" -f $originUrl) -ForegroundColor DarkGray
    }

    if (-not $hasOrigin) {
        $ghCmd = Get-Command "gh" -ErrorAction SilentlyContinue
        $ghAuthed = $false
        if ($ghCmd) {
            gh auth status *> $null
            if ($LASTEXITCODE -eq 0) { $ghAuthed = $true }
        }

        if ($ghAuthed) {
            gh repo view $repoFullName *> $null
            if ($LASTEXITCODE -eq 0) {
                $remoteHttps = "https://github.com/$repoFullName.git"
                git remote add origin $remoteHttps
                Write-Host ("  [OK] Repo sudah ada di GitHub; remote origin dihubungkan ke {0}" -f $remoteHttps) -ForegroundColor Green
            } else {
                $createArgs = @("repo", "create", $repoFullName, "--private", "--source=.", "--remote=origin", "--push")
                if (-not [string]::IsNullOrWhiteSpace($Description)) {
                    $createArgs += @("--description", $Description)
                }
                & gh @createArgs
                if ($LASTEXITCODE -ne 0) { throw "gh repo create gagal (exit=$LASTEXITCODE)" }
                Write-Host ("  [OK] Repo GitHub PRIVAT dibuat & di-push: https://github.com/{0}" -f $repoFullName) -ForegroundColor Green
            }
        } else {
            Write-Host ""
            Write-Host "[FALLBACK] GitHub CLI (gh) belum terpasang atau belum login." -ForegroundColor Yellow
            Write-Host ("  1. Buat repo PRIVAT 1-klik: {0}" -f $newRepoUrl) -ForegroundColor Cyan
            Write-Host ("  2. Hubungkan remote       : git remote add origin https://github.com/{0}.git" -f $repoFullName) -ForegroundColor Gray
            Write-Host "  3. Push cabang utama      : git push -u origin main" -ForegroundColor Gray
        }
    }

    # 10. Opsional: siapkan Multi-Lane SDLC
    if ($LanesMode -ne "none") {
        $spawner = Join-Path $TargetDir "scripts\init_sdlc_lanes.ps1"
        if (-not (Test-Path $spawner) -and -not [string]::IsNullOrWhiteSpace($PSScriptRoot)) {
            $spawner = Join-Path $PSScriptRoot "init_sdlc_lanes.ps1"
        }
        if (Test-Path $spawner) {
            powershell -ExecutionPolicy Bypass -File $spawner -ProjectTag $slug.ToUpper() -Mode $LanesMode
        } else {
            Write-Host "  [SKIP] init_sdlc_lanes.ps1 tidak ditemukan; lewati pembuatan lane." -ForegroundColor DarkGray
        }
    }
} finally {
    Pop-Location
}

Write-Host ">>> Selesai! Proyek '$slug' siap dikerjakan." -ForegroundColor Green
