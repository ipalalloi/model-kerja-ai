#!/usr/bin/env sh
# ==============================================================================
# PiGO Framework v17.1 — Auto-Private GitHub Repo Initializer (macOS/Linux/WSL)
# Membuat proyek baru / menginisialisasi proyek lokal + GitHub repo PRIVAT
# otomatis dengan pengaman .gitignore & Secret Guard (nol .env ter-push).
# ==============================================================================

set -eu

PROJECT_NAME=""
OWNER="ipalalloi"
TARGET_DIR=""
LANES_MODE="lean"
DESCRIPTION=""
DRY_RUN=0

while [ "$#" -gt 0 ]; do
    case "$1" in
        --name)
            [ "$#" -ge 2 ] || { echo "[FAIL] --name membutuhkan nama proyek" >&2; exit 1; }
            PROJECT_NAME="$2"
            shift 2
            ;;
        --owner)
            [ "$#" -ge 2 ] || { echo "[FAIL] --owner membutuhkan username/org GitHub" >&2; exit 1; }
            OWNER="$2"
            shift 2
            ;;
        --dir)
            [ "$#" -ge 2 ] || { echo "[FAIL] --dir membutuhkan path target" >&2; exit 1; }
            TARGET_DIR="$2"
            shift 2
            ;;
        --lanes)
            [ "$#" -ge 2 ] || { echo "[FAIL] --lanes membutuhkan: lean|full|none" >&2; exit 1; }
            LANES_MODE="$2"
            shift 2
            ;;
        --desc)
            [ "$#" -ge 2 ] || { echo "[FAIL] --desc membutuhkan teks deskripsi" >&2; exit 1; }
            DESCRIPTION="$2"
            shift 2
            ;;
        --dry-run)
            DRY_RUN=1
            shift
            ;;
        -h|--help)
            echo "Usage: init_project_repo.sh --name <nama> [--owner ipalalloi] [--dir <path>] [--lanes lean|full|none] [--desc <teks>] [--dry-run]"
            exit 0
            ;;
        *)
            echo "[FAIL] Opsi tidak dikenal: $1" >&2
            exit 1
            ;;
    esac
done

if [ -z "$PROJECT_NAME" ]; then
    echo "[FAIL] --name wajib diisi." >&2
    exit 1
fi

case "$LANES_MODE" in
    lean|full|none) ;;
    *) echo "[FAIL] --lanes tidak valid: $LANES_MODE (lean|full|none)" >&2; exit 1 ;;
esac

# 1. Sanitasi & validasi slug repo
SLUG="$(printf '%s' "$PROJECT_NAME" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9_-]+/-/g; s/^-+//; s/-+$//')"
case "$SLUG" in
    [a-z0-9]*)
        LEN="${#SLUG}"
        if [ "$LEN" -lt 2 ] || [ "$LEN" -gt 63 ]; then
            echo "[FAIL] Slug tidak valid (panjang harus 2-63): '$SLUG'" >&2
            exit 1
        fi
        ;;
    *)
        echo "[FAIL] Nama proyek '$PROJECT_NAME' menghasilkan slug tidak valid: '$SLUG'" >&2
        exit 1
        ;;
esac

# 2. Tentukan direktori target
CUR_DIR="$(pwd)"
CUR_LEAF="$(basename "$CUR_DIR" | tr '[:upper:]' '[:lower:]')"
if [ -z "$TARGET_DIR" ]; then
    if [ "$CUR_LEAF" = "$SLUG" ]; then
        TARGET_DIR="$CUR_DIR"
    else
        TARGET_DIR="${CUR_DIR}/${SLUG}"
    fi
fi

REPO_FULL="${OWNER}/${SLUG}"
NEW_REPO_URL="https://github.com/new?owner=${OWNER}&name=${SLUG}&visibility=private"

echo ">>> PiGO v17.1 Auto-Private Repo Initializer (Unix)"
echo "    Slug   : $SLUG"
echo "    Target : $TARGET_DIR"
echo "    GitHub : $REPO_FULL (PRIVATE)"
echo "    Lanes  : $LANES_MODE | DryRun: $DRY_RUN"

if [ "$DRY_RUN" -eq 1 ]; then
    echo ""
    echo ">>> [DRY-RUN] Rencana tindakan (tidak ada mutasi disk / GitHub):"
    echo "  1. Pastikan direktori target ada: $TARGET_DIR"
    echo "  2. Pastikan .gitignore memuat: .env, .env.*, !.env.example, *.key, *.pem, backups/, uploads/, dist_upload_*.zip"
    echo "  3. Jalankan git init -b main (bila belum ada .git)"
    echo "  4. Secret Guard: gagalkan jika ada .env / .env.* (kecuali .env.example) ter-stage"
    echo "  5. Cek gh auth & gh repo view ${REPO_FULL}; bila belum ada jalankan:"
    if [ -n "$DESCRIPTION" ]; then
        echo "     gh repo create ${REPO_FULL} --private --source=. --remote=origin --push --description \"${DESCRIPTION}\""
    else
        echo "     gh repo create ${REPO_FULL} --private --source=. --remote=origin --push"
    fi
    echo "     (Fallback bila gh tidak tersedia: ${NEW_REPO_URL})"
    if [ "$LANES_MODE" != "none" ]; then
        echo "  6. Lanjutkan di Antigravity dengan: pigo init-lanes ${LANES_MODE}"
    fi
    echo ">>> [DRY-RUN] Selesai."
    exit 0
fi

mkdir -p "$TARGET_DIR"
cd "$TARGET_DIR"

# 3. Pastikan .gitignore lengkap
touch .gitignore
add_ignore() {
    pat="$1"
    if ! grep -Fxq "$pat" .gitignore 2>/dev/null; then
        printf '%s\n' "$pat" >> .gitignore
    fi
}
for p in ".env" ".env.*" "!.env.example" "*.key" "*.pem" "backups/" "uploads/" "dist_upload_*.zip"; do
    add_ignore "$p"
done

# 4. Inisialisasi Git (idempotent)
if [ ! -d ".git" ]; then
    git init -b main >/dev/null
    echo "  [OK] git init -b main"
fi

# 5. Pre-push Secret Guard (fail-closed)
git add -A
SECRET_HITS="$(git diff --cached --name-only | grep -E '(^|/)\.env(\..+)?$' | grep -vE '(^|/)\.env\.example$' || true)"
if [ -n "$SECRET_HITS" ]; then
    echo "$SECRET_HITS" | while IFS= read -r sf; do
        [ -n "$sf" ] && git reset -q HEAD -- "$sf" || true
    done
    echo "[FAIL] SECRET GUARD: berkas .env terdeteksi akan di-commit: $SECRET_HITS" >&2
    exit 1
fi

# 6. Commit awal bila belum ada HEAD
if ! git rev-parse --verify HEAD >/dev/null 2>&1; then
    if [ -z "$(git diff --cached --name-only)" ]; then
        printf '# %s\n\nDikelola dengan PiGO Framework v17.0 (Repo Privat).\n' "$PROJECT_NAME" > README.md
        git add README.md
    fi
    git commit -m "chore(init): bootstrap private repository with PiGO v17.0" >/dev/null
    echo "  [OK] Commit awal dibuat"
fi

# 7. Hubungkan / buat repo GitHub PRIVAT
if git remote get-url origin >/dev/null 2>&1; then
    echo "  [SKIP] Remote origin sudah ada: $(git remote get-url origin)"
else
    if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
        if gh repo view "$REPO_FULL" >/dev/null 2>&1; then
            git remote add origin "https://github.com/${REPO_FULL}.git"
            echo "  [OK] Repo sudah ada; remote origin dihubungkan ke https://github.com/${REPO_FULL}.git"
        else
            if [ -n "$DESCRIPTION" ]; then
                gh repo create "$REPO_FULL" --private --source=. --remote=origin --push --description "$DESCRIPTION"
            else
                gh repo create "$REPO_FULL" --private --source=. --remote=origin --push
            fi
            echo "  [OK] Repo GitHub PRIVAT dibuat & di-push: https://github.com/${REPO_FULL}"
        fi
    else
        echo ""
        echo "[FALLBACK] GitHub CLI (gh) belum terpasang atau belum login."
        echo "  1. Buat repo PRIVAT 1-klik: ${NEW_REPO_URL}"
        echo "  2. Hubungkan remote       : git remote add origin https://github.com/${REPO_FULL}.git"
        echo "  3. Push cabang utama      : git push -u origin main"
    fi
fi

echo ">>> Selesai! Proyek '${SLUG}' siap dikerjakan."
