#!/usr/bin/env sh
# ==============================================================================
# PiGO Framework v17.1 — Auto-Cascade Multi-Lane Synchronizer (macOS/Linux/WSL)
# Menyelaraskan perubahan lintas lane (01-SPEC -> 02-DEV-FIX -> 03-PROD) melalui
# SSOT .agents/lane_state.json dan opsional Auto-Spawn via ConversationService.
# ==============================================================================

set -eu

FROM_LANE=""
PROJECT_TAG=""
SUMMARY=""
STATE_PATH=".agents/lane_state.json"
DEFAULT_MODEL="flash"
STEP_MODE=0
AUTO_SPAWN=0
DRY_RUN=0

while [ "$#" -gt 0 ]; do
    case "$1" in
        --from)
            [ "$#" -ge 2 ] || { echo "[FAIL] --from membutuhkan nilai: spec|dev" >&2; exit 1; }
            FROM_LANE="$2"
            shift 2
            ;;
        --project)
            [ "$#" -ge 2 ] || { echo "[FAIL] --project membutuhkan tag proyek" >&2; exit 1; }
            PROJECT_TAG="$2"
            shift 2
            ;;
        --summary)
            [ "$#" -ge 2 ] || { echo "[FAIL] --summary membutuhkan teks ringkasan" >&2; exit 1; }
            SUMMARY="$2"
            shift 2
            ;;
        --state)
            [ "$#" -ge 2 ] || { echo "[FAIL] --state membutuhkan path JSON" >&2; exit 1; }
            STATE_PATH="$2"
            shift 2
            ;;
        --model)
            [ "$#" -ge 2 ] || { echo "[FAIL] --model membutuhkan nama model" >&2; exit 1; }
            DEFAULT_MODEL="$2"
            shift 2
            ;;
        --step)
            STEP_MODE=1
            shift
            ;;
        --auto-spawn)
            AUTO_SPAWN=1
            shift
            ;;
        --dry-run)
            DRY_RUN=1
            shift
            ;;
        -h|--help)
            echo "Usage: cascade_lane.sh --from spec|dev [--project TAG] [--summary TEKS] [--state PATH] [--model flash] [--step] [--auto-spawn] [--dry-run]"
            exit 0
            ;;
        *)
            echo "[FAIL] Opsi tidak dikenal: $1" >&2
            exit 1
            ;;
    esac
done

case "$FROM_LANE" in
    spec|dev) ;;
    *) echo "[FAIL] --from wajib diisi: spec atau dev" >&2; exit 1 ;;
esac

if [ -z "$PROJECT_TAG" ]; then
    PROJECT_TAG="$(basename "$(pwd)" | tr -cd 'A-Za-z0-9_-' | tr '[:lower:]' '[:upper:]' | cut -c1-14)"
    [ -n "$PROJECT_TAG" ] || PROJECT_TAG="PROJ"
else
    PROJECT_TAG="$(printf '%s' "$PROJECT_TAG" | tr -cd 'A-Za-z0-9_-' | tr '[:lower:]' '[:upper:]')"
    [ -n "$PROJECT_TAG" ] || PROJECT_TAG="PROJ"
fi
SLUG="$(printf '%s' "$PROJECT_TAG" | tr '[:upper:]' '[:lower:]')"
NOW_UTC="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
[ -n "$SUMMARY" ] || SUMMARY="Perubahan upstream dari lane $FROM_LANE"

# Baca nilai numerik saat ini dengan fallback POSIX sederhana (tanpa wajib jq)
read_int() {
    key="$1"
    def="$2"
    if [ -f "$STATE_PATH" ]; then
        val="$(grep -E "\"${key}\"[[:space:]]*:" "$STATE_PATH" | head -n 1 | sed -E 's/.*:[[:space:]]*([0-9]+).*/\1/' || true)"
        if [ -n "$val" ]; then echo "$val"; return; fi
    fi
    echo "$def"
}

SPEC_REV="$(read_int spec_rev 0)"
DEV_REV="$(read_int dev_rev 0)"
PROD_REV="$(read_int prod_rev 0)"
DEV_SYNCED="$(read_int dev_synced_spec_rev 0)"
PROD_SYNCED="$(read_int prod_synced_dev_rev 0)"
CASCADE_DEPTH="$(read_int cascade_depth 0)"
MAX_DEPTH="$(read_int max_cascade_depth 3)"
NEXT_DEPTH=$((CASCADE_DEPTH + 1))

if [ "$FROM_LANE" = "spec" ]; then
    NEXT_REV=$((SPEC_REV + 1))
    SPEC_REV="$NEXT_REV"
    TARGET_LANE="02-DEV-FIX"
    CHAT_TITLE="[${PROJECT_TAG}] 02-DEV-FIX · Sync r${NEXT_REV}"
    if [ "$STEP_MODE" -eq 1 ]; then
        PROMPT="pigo step | [CASCADE PER-TASK r${NEXT_REV} dari 01-SPEC] Baca .agents/lane_state.json, claude/STATUS.md, .agents/task.md, dan docs/01-03. Ringkasan delta: ${SUMMARY}. Kerjakan TEPAT 1 TASK-xxx [ ] terdampak berikutnya, uji, perbarui status, lalu berhenti untuk review."
    else
        PROMPT="/goal pigo run | [AUTO-CASCADE r${NEXT_REV} dari 01-SPEC] Baca .agents/lane_state.json, claude/STATUS.md, .agents/task.md, dan docs/01-03. Ringkasan delta: ${SUMMARY}. Eksekusi beruntun seluruh TASK-xxx berstatus [ ] yang terdampak TANPA berhenti konfirmasi per task (checkpoint tiap 2-3 task). Berhenti hanya jika Hard Boundary/kritis, error >2x, atau instruksi baru pengguna. Setelah selesai, perbarui dev_synced_spec_rev=${NEXT_REV} dan jalankan: pigo cascade dev."
    fi
else
    NEXT_REV=$((DEV_REV + 1))
    DEV_REV="$NEXT_REV"
    TARGET_LANE="03-PROD"
    CHAT_TITLE="[${PROJECT_TAG}] 03-PROD · Sync r${NEXT_REV}"
    if [ "$STEP_MODE" -eq 1 ]; then
        PROMPT="pigo step | [CASCADE PER-TASK r${NEXT_REV} dari 02-DEV-FIX] Baca .agents/lane_state.json, claude/STATUS.md, dan docs/04_UAT_LOG.md. Ringkasan delta: ${SUMMARY}. Jalankan 1 langkah preflight/audit berikutnya lalu berhenti untuk review (wajib OWNER GO sebelum live)."
    else
        PROMPT="/goal pigo preflight | [AUTO-CASCADE r${NEXT_REV} dari 02-DEV-FIX] Baca .agents/lane_state.json, claude/STATUS.md, dan docs/04_UAT_LOG.md. Ringkasan delta: ${SUMMARY}. Jalankan pigo preflight, audit Zero-Blueprint Leakage, siapkan Patch-Overlay (check -> apply -> verify -> rollback, SHA256SUMS), catat ke docs/05_DEPLOY_LOG.md, dan perbarui prod_synced_dev_rev=${NEXT_REV}. WAJIB BERHENTI di Gate OWNER GO — DILARANG auto-deploy live."
    fi
fi

DEPTH_EXCEEDED=0
[ "$NEXT_DEPTH" -gt "$MAX_DEPTH" ] && DEPTH_EXCEEDED=1

echo ">>> PiGO v17.1 Auto-Cascade (Unix) | Project: [${PROJECT_TAG}] | ${FROM_LANE} -> ${TARGET_LANE} (r${NEXT_REV}) | Depth: ${NEXT_DEPTH}/${MAX_DEPTH} | DryRun: ${DRY_RUN}"

if [ "$DRY_RUN" -eq 1 ]; then
    echo "  [DRY-RUN] State Path : $STATE_PATH"
    echo "  [DRY-RUN] Chat Title : $CHAT_TITLE"
    echo "  [DRY-RUN] AutoSpawn  : $AUTO_SPAWN (depth_exceeded=$DEPTH_EXCEEDED)"
    echo "  [DRY-RUN] Prompt     : $PROMPT"
    echo "  [DRY-RUN] Timestamp  : $NOW_UTC"
    exit 0
fi

# Escape string minimal untuk JSON
esc_json() {
    printf '%s' "$1" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g'
}

mkdir -p "$(dirname "$STATE_PATH")"
cat > "$STATE_PATH" <<EOF
{
  "schema_version": "1.0",
  "mode": "lean",
  "auto_cascade": true,
  "max_cascade_depth": ${MAX_DEPTH},
  "spec_rev": ${SPEC_REV},
  "dev_rev": ${DEV_REV},
  "prod_rev": ${PROD_REV},
  "dev_synced_spec_rev": ${DEV_SYNCED},
  "prod_synced_dev_rev": ${PROD_SYNCED},
  "cascade_depth": ${NEXT_DEPTH},
  "last_event": {
    "from_lane": "$(esc_json "$FROM_LANE")",
    "target_lane": "$(esc_json "$TARGET_LANE")",
    "summary": "$(esc_json "$SUMMARY")",
    "changed_files": [],
    "impacted_tasks": [],
    "updated_at": "${NOW_UTC}"
  }
}
EOF
echo "  [OK] State diperbarui: $STATE_PATH (${FROM_LANE} rev=${NEXT_REV})"

if [ "$AUTO_SPAWN" -ne 1 ]; then
    echo "  [INFO] AutoSpawn tidak aktif. Prompt siap-tempel:"
    echo "  $PROMPT"
    exit 0
fi

if [ "$DEPTH_EXCEEDED" -eq 1 ]; then
    echo "  [STOP] Anti-Loop Guard: cascade_depth (${NEXT_DEPTH}) > max_cascade_depth (${MAX_DEPTH}). AutoSpawn dihentikan." >&2
    exit 0
fi

if [ -z "${ANTIGRAVITY_LS_ADDRESS:-}" ] || [ -z "${ANTIGRAVITY_CSRF_TOKEN:-}" ]; then
    echo "  [FALLBACK] ANTIGRAVITY_LS_ADDRESS / ANTIGRAVITY_CSRF_TOKEN tidak tersedia."
    echo "  Judul Chat Target : $CHAT_TITLE"
    echo "  Prompt Siap-Tempel: $PROMPT"
    exit 0
fi

TITLE_ESC="$(esc_json "$CHAT_TITLE")"
PROMPT_ESC="$(esc_json "$PROMPT")"
if [ -n "${ANTIGRAVITY_PROJECT_ID:-}" ]; then
    PID_ESC="$(esc_json "$ANTIGRAVITY_PROJECT_ID")"
    BODY="{\"projectId\":\"${PID_ESC}\",\"title\":\"${TITLE_ESC}\",\"model\":\"${DEFAULT_MODEL}\",\"tags\":[\"pigo-sdlc\",\"${SLUG}\",\"cascade\"],\"prompt\":[{\"text\":\"${PROMPT_ESC}\"}]}"
else
    BODY="{\"title\":\"${TITLE_ESC}\",\"model\":\"${DEFAULT_MODEL}\",\"tags\":[\"pigo-sdlc\",\"${SLUG}\",\"cascade\"],\"prompt\":[{\"text\":\"${PROMPT_ESC}\"}]}"
fi

if curl -fsS -X POST "http://${ANTIGRAVITY_LS_ADDRESS}/product.v1.ConversationService/CreateConversation" \
    -H "Content-Type: application/json" \
    -H "Connect-Protocol-Version: 1" \
    -H "x-antigravity-csrf-token: ${ANTIGRAVITY_CSRF_TOKEN}" \
    -d "$BODY" >/dev/null 2>&1; then
    echo "  [OK] Auto-Cascade memicu chat baru: $CHAT_TITLE"
else
    echo "  [FALLBACK] Gagal menghubungi ConversationService lokal."
    echo "  Judul Chat Target : $CHAT_TITLE"
    echo "  Prompt Siap-Tempel: $PROMPT"
fi
