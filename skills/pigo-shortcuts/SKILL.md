---
name: pigo-shortcuts
description: >-
  Mendeteksi dan mengeksekusi pintasan instruksi singkat PiGO v17.1 (pigo new-project, pigo init-lanes, pigo cascade, pigo spec, pigo sentinel, pigo run, pigo step, pigo fix, pigo ui, pigo android, pigo test, pigo audit, pigo riset, pigo kajian, pigo preflight, pigo deploy, pigo sync, pigo pack).
  Aktifkan skill ini ketika pengguna mengetik kata kunci singkat seperti "pigo", "pigo new-project", "pigo init-lanes", "pigo cascade", "pigo spec", "pigo sentinel", "pigo run", "pigo step", "pigo fix", "pigo ui", "pigo android", "pigo test", "pigo audit", "pigo riset", "pigo kajian", "pigo preflight", "pigo deploy", "pigo sync", "pigo pack", "lanjutkan", atau perintah semi-otonom lainnya.
---

# PiGO Shortcuts & Multi-Lane Autopilot Engine (v17.1)
*Berlaku Efektif: 2 Januari 2027 — Continuous Lane Autopilot · Auto-Cascade Multi-Lane · PiGO Sentinel (`irfan.palalloi.web.id`) · AGY v2.43.1/CLI v1.6.7 · Kuartet Gemini 4 · PICO v4.3 · PRF v1.0*

> **WAJIB DI SETIAP RESPONS:**
> - **Header Pembuka**: `> 🛡️ **PiGO Framework v17.1** *(Berlaku: 2 Januari 2027)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0`
> - **Footer Penutup**: `⚡ **PiGO v17.1 Active** *(Eff: 2 Jan 2027)* · **Verifikasi:** <Lolos/Sebagian/Belum/N/A> · **Wadah:** <Proyek> · **Status:** <Status>`
>
> **PRINSIP *CONTINUOUS LANE AUTOPILOT*:** Eksekusi beruntun **seluruh `TASK-xxx` `[ ]` milik lane aktif** hingga selesai (*checkpoint* `STATUS.md` & `task.md` tiap 2–3 task) **tanpa** berhenti meminta konfirmasi per task. Berhenti **HANYA** saat lane selesai, *Hard Boundary*/kritis, error berulang `>2×`, atau instruksi baru pengguna.

---

## ⚡ Daftar Pintasan Cepat & Orkestrasi Agen Otomatis

### 0. `pigo new-project <nama> [lean|full]` *(BARU v17.0 — Auto-Private GitHub Repo)*
* **Agen Pelaksana**: Executor `Helium` menjalankan `scripts/init_project_repo.ps1` (Windows) atau `scripts/init_project_repo.sh` (macOS/Linux/WSL).
* **Tindakan Otonom**:
  1. Sanitasi slug `<nama>`, pastikan `.gitignore` memblokir `.env`, `.env.*`, `*.key`, `*.pem`, `backups/`, `uploads/`, `dist_upload_*.zip`.
  2. Jalankan *Pre-Push Secret Guard* (gagalkan bila ada `.env` ter-stage), `git init -b main`, lalu otomatis **`gh repo create ipalalloi/<slug> --private --source=. --remote=origin --push`** (idempotent; bila `gh` belum login, cetak tautan 1-klik `?visibility=private`).
  3. Lanjutkan `init_sdlc_lanes.ps1` sesuai mode (`lean`/`full`) dan perbarui `claude/STATUS.md` agar proyek langsung tersinkron lintas perangkat sejak hari pertama.

### 1. `pigo init-lanes [full|lean]`
* **Agen Pelaksana**: Executor `Helium` menjalankan `scripts/init_sdlc_lanes.ps1`.
* **Tindakan Otonom**:
  1. Baca `~/.gemini/config/skills/pico/references/sdlc-multi-lane.md`.
  2. Jalankan `powershell -ExecutionPolicy Bypass -File scripts/init_sdlc_lanes.ps1 -ProjectTag "<TAG>" -Mode <full|lean>` (idempotent via `ConversationService` lokal, tanpa duplikat lane).
  3. **Full Mode (6 lane)**: `00-HUB`, `01-RANCANGAN`, `02-SPEC-DIAGRAM`, `03-DEV`, `04-FIX-UAT`, `05-PROD`. **Lean Mode (3 lane)**: `01-SPEC`, `02-DEV-FIX`, `03-PROD`.
  4. Bila di luar Antigravity desktop/sandbox memblokir loopback, tampilkan kartu pembuka chat siap salin.

### 2. `pigo spec [topik/proyek]`
* **Agen Pelaksana**: `Carbon (High)` / `Neon (High)` (*Spec-Before-Code*).
* **Tindakan Otonom**:
  1. Lengkapi dokumen *upstream* sebelum kode MVP: `docs/01_RANCANGAN_ADR.md`, `docs/02_PRD_SRS.md` (`REQ-xxx`), `docs/03_DIAGRAMS.md` (Mermaid DFD Level 0, Flowchart, ERD, Sequence, State), serta `DESIGN.md` bila menyentuh UI.
  2. Pecah kebutuhan menjadi `TASK-xxx` di `.agents/task.md` dan perbarui Kartu Serah Terima 5-field (`BASELINE`, `DONE`, `DO_NOT_RERUN`, `BLOCKED`, `NEXT`) di `claude/STATUS.md`.

### 3. `pigo sentinel [audit|spec]` *(BARU v17.0)*
* **Agen Pelaksana**: `Carbon` / `Neon` + `research` (*Fresh-Eyes Review*).
* **Tindakan Otonom**:
  1. Baca `~/.gemini/config/skills/pico/references/proteksi-rilis-sentinel.md`.
  2. Mode **`audit`**: periksa *Zero-Blueprint Leakage* di `build_upload.ps1`/`.htaccess`/`nginx.conf.example`, header `X-Robots-Tag: noindex, nofollow, noai, noimageai`, anti-cache staging LiteSpeed, rate-limit/*auto-expiring block*, MFA peran sensitif, UUID/ULID, serta pemisahan Public Key/Private Key.
  3. Mode **`spec`**: siapkan kontrak integrasi *Signed License Lease* (`active`/`maintenance`, Ed25519 + cache 24–72 jam + *grace period* 48 jam) & *Signed Short-Lived Agent Pass Token* (`X-PiGO-Agent-Token`, TTL 15–60 menit, tercatat `audit_logs`) dari hub **`irfan.palalloi.web.id`** beserta klausul transparansi SLA.

### 1B. `pigo cascade [spec|dev]` *(BARU v17.1 — Auto-Cascade Multi-Lane)*
* **Agen Pelaksana**: Executor `Helium` menjalankan `scripts/cascade_lane.ps1` (Windows) atau `scripts/cascade_lane.sh` (Unix).
* **Tindakan Otonom**:
  1. Naikkan revisi di `.agents/lane_state.json` (`spec_rev` → target `02-DEV-FIX`, atau `dev_rev` → target `03-PROD`).
  2. Terapkan penjaga anti-loop (`max_cascade_depth = 3`).
  3. Bila `-AutoSpawn` aktif & `ConversationService` terjangkau, buat chat autopilot baru `[PROJ] <LANE> · Sync r<N>`; bila tidak, cetak prompt siap-tempel. **`03-PROD` selalu wajib berhenti di Gate `OWNER GO`**.

### 4. `pigo run [tugas]` (Default Autopilot: **`/goal pigo run`**) atau `lanjut`
* **Agen Pelaksana**: `Orchestrator (Planner: Carbon/Neon -> Executor: Helium)` + delegasi otomatis ke `self` (`workspace: "share"` bila paralel) & `browser` (`flash` / *Helium* bila menyentuh UI).
* **Pengunci Engine Antigravity:** gunakan awalan **`/goal pigo run`** agar engine Antigravity tidak berhenti di tengah antrean task sampai seluruh `TASK-xxx` `[ ]` di lane aktif selesai (`LANE_COMPLETE`).
* **Tindakan Otonom (*Continuous Lane Autopilot*)**:
  1. Baca `.agents/lane_state.json` (deteksi & sinkronkan delta upstream bila `spec_rev > dev_synced_spec_rev` atau `dev_rev > prod_synced_dev_rev`), `claude/STATUS.md` (termasuk `DO_NOT_RERUN` & `BLOCKED`), `DESIGN.md`, `docs/` relevan, serta `.agents/working.md` & `.agents/task.md`.
  2. Eksekusi beruntun **seluruh `TASK-xxx` `[ ]` di lane aktif** (*Smallest Complete Change*, UX Anti-Slop, keamanan Apache+Nginx+LiteSpeed+Docker, & UU PDP) dengan checkpoint `STATUS.md` & `task.md` tiap 2–3 task — **tanpa berhenti per task** kecuali *Hard Boundary*/error `>2×`/instruksi baru pengguna.
  3. Jalankan uji sintaks/unit CLI sesi ini (`0 gagal`), pisahkan bukti **LOKAL** vs **STAGING/LIVE**, lalu saat seluruh task lane tuntas, picu `pigo cascade [spec|dev]` (berhenti di `OWNER GO` untuk `03-PROD`).

### 4B. `pigo step [TASK-xxx]` *(Opsi Mode Per-Task)*
* **Agen Pelaksana**: `Orchestrator (Neon -> Helium)`.
* **Tindakan Otonom**: kerjakan **tepat 1 task** (`TASK-xxx` yang disebut atau `[ ]` pertama di lane aktif), jalankan uji relevan (`0 gagal`), perbarui `claude/STATUS.md` & `.agents/task.md`, lalu **berhenti** agar pengguna dapat meninjau hasilnya sebelum lanjut.

### 5. `pigo ui [target/halaman]`
* **Agen Pelaksana**: `Neon / Carbon` + `browser` (*Helium*) / `compose-preview`.
* **Tindakan Otonom**: Baca `~/.gemini/config/skills/pico/references/desain-ui-antislop.md` & `DESIGN.md` proyek; bangun/poles antarmuka bebas *AI slop* (kontras WCAG AA, batas kartu tegas, `tabular-nums`, preservasi input, pakai ulang berkas profil, responsif ponsel hingga foldable `600dp+`) lalu verifikasi visualnya.

### 6. `pigo android [tugas]`
* **Agen Pelaksana**: `Orchestrator` + skill resmi `android-cli`, `android-device-hub`, dan `compose-preview`.
* **Tindakan Otonom**: Kelola proyek Android/Kotlin, jalankan `android docs search` untuk API terbaru, render `@Preview` Jetpack Compose beserta *component tree* aksesibilitasnya, atau uji di emulator/perangkat fisik via `android layout` & `android screen capture --annotate`.

### 7. `pigo fix [isu/error]`
* **Agen Pelaksana**: `Neon` + Executor `Helium` + `research` (bila telusur lintas modul).
* **Tindakan Otonom**: Diagnosis akar masalah, perbaiki tanpa merusak signature publik, catat `TC-xxx` di `docs/04_UAT_LOG.md` (tulis `BLOCKED` bila peran uji belum tersedia — jangan memalsukan dengan admin), dan uji ulang gejala awal hingga hilang.

### 8. `pigo riset [jenis/topik]`
* **Agen Pelaksana**: `Carbon` + `run_workflow` paralel (*budget cap*: maks 8–10 agen `flash_lite`/`flash`/fase, maks 2 retry/galat identik) + `research` (*Fresh-Eyes Reviewer*).
* **Tindakan Otonom**: Baca `riset-dan-literatur.md` & `kaidah-akademik.md`, terapkan satu dari **11 Jenis Literature Review** (PRISMA 2020, PRISMA-ScR, PRIOR, ENTREQ, SANRA, JBI MMSR, SotA), bangun *Claim–Evidence Matrix* PRF (DOI dicek, kontra-bukti dicatat). Dokumen `.docx/.xlsx/.pdf` mengikuti `document_deliverables`.

### 9. `pigo kajian [topik]`
* **Agen Pelaksana**: `Carbon` / `openrouter_chat` (Red-Team lintas-model).
* **Tindakan Otonom**: Buat atau kerjakan `PAKET KAJIAN` sesuai PICO v4.3 (`paket-kajian.md`, bebas PII/kredensial) dan akhiri dengan baris **`Log PICO`**.

### 10. `pigo test` & `pigo preflight`
* `pigo test`: Uji sintaks/unit CLI sesi ini (`php -l`, `npm test`, `tsc --noEmit`, `python -m unittest` / `pytest`, `./gradlew test`) dengan `0 gagal`.
* `pigo preflight`: Audit pra-rilis — nol sandi demo, bebas klaim semu (*Truth-in-System*), **Zero-Blueprint Leakage** (`docs/`, `claude/`, `scripts/`, `tests/`, `.map`), blokir Apache+Nginx+LiteSpeed anti-cache, *Service Worker* & cache `IndexedDB` aman, PII Redaction aktif, & dokumen pribadi melewati endpoint gated ber-RBAC.

### 11. `pigo deploy`, `pigo pack`, `pigo audit`, & `pigo sync`
* `pigo pack`: Kemas paket produksi bersih (`build_upload.ps1`, *Zero-Blueprint Leakage*) + catat SHA256 ke `RELEASE_MANIFEST.md`.
* `pigo deploy`: Siapkan **Paket Deploy Patch-Overlay** (`check → apply → verify → rollback`, `SHA256SUMS`, user non-root `umask 077`, backup kode+DB, cek pasca-deploy `403/404` & header anti-cache/anti-crawler, catat ke `docs/05_DEPLOY_LOG.md`; eksekusi live menunggu *Owner GO*).
* `pigo audit`: Audit kerentanan aplikasi/fitur AI/Sentinel atau audit skema alat & hook lokal MCP/plugin pihak ketiga (`audit-skill.md` & `katalog-skill.md`).
* `pigo sync`: Sinkronkan Kartu Serah Terima 5-field di `claude/STATUS.md`, `.agents/working.md`, & `.agents/task.md` tanpa membuat ZIP baru.
