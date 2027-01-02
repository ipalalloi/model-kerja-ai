#!/usr/bin/env sh
# ==============================================================================
# PiGO Framework v17.0 — Cross-Device Bootstrap Installer (macOS / Linux / WSL)
# Pasang atau perbarui PiGO Framework di mesin Unix mana saja dalam 1 perintah:
#   curl -fsSL https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.sh | bash
# Opsi plugin:
#   curl -fsSL https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.sh | bash -s -- --mode plugin
# ==============================================================================

set -eu

MODE="standalone"
REPO_URL="https://github.com/ipalalloi/model-kerja-ai"
BRANCH="main"
DRY_RUN=0

while [ "$#" -gt 0 ]; do
    case "$1" in
        --mode)
            [ "$#" -ge 2 ] || { echo "[FAIL] --mode membutuhkan nilai: standalone|plugin" >&2; exit 1; }
            MODE="$2"
            shift 2
            ;;
        --branch)
            [ "$#" -ge 2 ] || { echo "[FAIL] --branch membutuhkan nama branch" >&2; exit 1; }
            BRANCH="$2"
            shift 2
            ;;
        --repo)
            [ "$#" -ge 2 ] || { echo "[FAIL] --repo membutuhkan URL repo" >&2; exit 1; }
            REPO_URL="$2"
            shift 2
            ;;
        --dry-run)
            DRY_RUN=1
            shift
            ;;
        -h|--help)
            echo "Usage: install.sh [--mode standalone|plugin] [--branch main] [--repo URL] [--dry-run]"
            exit 0
            ;;
        *)
            echo "[FAIL] Opsi tidak dikenal: $1" >&2
            exit 1
            ;;
    esac
done

case "$MODE" in
    standalone|plugin) ;;
    *)
        echo "[FAIL] Mode tidak valid: $MODE (gunakan standalone atau plugin)" >&2
        exit 1
        ;;
esac

GEMINI_CONFIG="${HOME}/.gemini/config"
PLUGIN_DIR="${GEMINI_CONFIG}/plugins/pigo-framework"
RULES_DIR="${GEMINI_CONFIG}/rules"
SKILLS_DIR="${GEMINI_CONFIG}/skills"
TEMP_ROOT=""

cleanup() {
    if [ -n "$TEMP_ROOT" ] && [ -d "$TEMP_ROOT" ]; then
        rm -rf "$TEMP_ROOT"
    fi
}
trap cleanup EXIT INT TERM

copy_file_safe() {
    src="$1"
    dst="$2"
    if [ "$DRY_RUN" -eq 1 ]; then
        echo "  [DRY-RUN] Copy file  : $src -> $dst"
        return 0
    fi
    mkdir -p "$(dirname "$dst")"
    cp -f "$src" "$dst"
    echo "  [OK] File  : $dst"
}

copy_dir_clean() {
    src="$1"
    dst="$2"
    if [ "$DRY_RUN" -eq 1 ]; then
        echo "  [DRY-RUN] Copy folder: $src -> $dst"
        return 0
    fi
    rm -rf "$dst"
    mkdir -p "$(dirname "$dst")"
    cp -R "$src" "$dst"
    echo "  [OK] Folder: $dst"
}

echo ">>> PiGO Framework Anywhere Installer (Unix) | Mode: $MODE | Branch: $BRANCH | DryRun: $DRY_RUN"

# 1. Tentukan sumber (clone lokal bila tersedia, atau unduh tarball GitHub)
SOURCE_ROOT=""
SCRIPT_DIR=""
if [ -n "${0:-}" ] && [ -f "$0" ]; then
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
fi

if [ -n "$SCRIPT_DIR" ] && [ -f "${SCRIPT_DIR}/plugin.json" ] && [ -d "${SCRIPT_DIR}/skills/pico" ]; then
    SOURCE_ROOT="$SCRIPT_DIR"
    echo ">>> Menggunakan sumber lokal: $SOURCE_ROOT"
else
    TAR_URL="${REPO_URL%/}/archive/refs/heads/${BRANCH}.tar.gz"
    TEMP_ROOT="$(mktemp -d "${TMPDIR:-/tmp}/pigo-install.XXXXXX")"
    echo ">>> Mengunduh $TAR_URL ..."
    curl -fsSL "$TAR_URL" -o "${TEMP_ROOT}/repo.tar.gz"
    tar -xzf "${TEMP_ROOT}/repo.tar.gz" -C "$TEMP_ROOT"
    SOURCE_ROOT="$(find "$TEMP_ROOT" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
    if [ -z "$SOURCE_ROOT" ] || [ ! -d "$SOURCE_ROOT" ]; then
        echo "[FAIL] Arsip GitHub kosong atau tidak valid." >&2
        exit 1
    fi
    echo ">>> Ekstrak selesai: $SOURCE_ROOT"
fi

# 2. Pasang sesuai mode (dengan peringatan anti-double-loading)
if [ "$MODE" = "standalone" ]; then
    if [ -d "$PLUGIN_DIR" ]; then
        echo "[PERINGATAN] Terdeteksi plugin '$PLUGIN_DIR'. Hindari double-loading: pilih salah satu mode (standalone ATAU plugin)." >&2
    fi
    GLOBAL_RULE_SRC="${SOURCE_ROOT}/standalone/rules/pigo-global.md"
    [ -f "$GLOBAL_RULE_SRC" ] || GLOBAL_RULE_SRC="${SOURCE_ROOT}/rules/pigo-global.md"
    PICO_RULE_SRC="${SOURCE_ROOT}/standalone/rules/pico.md"
    [ -f "$PICO_RULE_SRC" ] || PICO_RULE_SRC="${SOURCE_ROOT}/rules/pico.md"
    copy_file_safe "$GLOBAL_RULE_SRC" "${RULES_DIR}/global-compliance-checker.md"
    copy_file_safe "$PICO_RULE_SRC" "${RULES_DIR}/pico.md"
    for sk in pico pigo-shortcuts; do
        copy_dir_clean "${SOURCE_ROOT}/skills/${sk}" "${SKILLS_DIR}/${sk}"
    done
else
    if [ -f "${RULES_DIR}/global-compliance-checker.md" ]; then
        echo "[PERINGATAN] Terdeteksi rule standalone '${RULES_DIR}/global-compliance-checker.md'. Hindari double-loading: hapus/nonaktifkan salah satu mode." >&2
    fi
    PLUGIN_RULE_SRC="${SOURCE_ROOT}/rules/AGENTS.md"
    if [ ! -f "$PLUGIN_RULE_SRC" ]; then
        PLUGIN_RULE_SRC="${SOURCE_ROOT}/AGENTS.md"
    fi
    copy_file_safe "${SOURCE_ROOT}/plugin.json" "${PLUGIN_DIR}/plugin.json"
    copy_file_safe "$PLUGIN_RULE_SRC" "${PLUGIN_DIR}/rules/AGENTS.md"
    for sk in pico pigo-shortcuts; do
        copy_dir_clean "${SOURCE_ROOT}/skills/${sk}" "${PLUGIN_DIR}/skills/${sk}"
    done
fi

if [ "$DRY_RUN" -eq 1 ]; then
    echo ">>> DRY-RUN selesai. Tidak ada berkas yang diubah di $GEMINI_CONFIG"
else
    echo ">>> Selesai! PiGO Framework ($MODE) terpasang di $GEMINI_CONFIG"
    echo "    Untuk memperbarui versi di masa depan, jalankan ulang perintah ini."
fi
