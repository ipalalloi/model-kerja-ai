---
name: pigo-shortcuts
description: >-
  Mendeteksi dan mengeksekusi pintasan instruksi singkat PiGO v16.0 (pigo init-lanes, pigo spec, pigo run, pigo fix, pigo ui, pigo android, pigo test, pigo audit, pigo riset, pigo kajian, pigo preflight, pigo deploy, pigo sync, pigo pack).
  Aktifkan skill ini ketika pengguna mengetik kata kunci singkat seperti "pigo", "pigo init-lanes", "pigo spec", "pigo run", "pigo fix", "pigo ui", "pigo android", "pigo test", "pigo audit", "pigo riset", "pigo kajian", "pigo preflight", "pigo deploy", "pigo sync", "pigo pack", "lanjutkan", atau perintah semi-otonom lainnya.
---

# PiGO Shortcuts & Multi-Lane SDLC Command Engine (v16.0)
*Berlaku Efektif: 30 Desember 2026 — Multi-Lane SDLC (`docs/01–05`) · Spec-Before-Code · Patch-Overlay Deploy · Kuartet Gemini 4 · AGY Android Ready · PICO v4.3 · PRF v1.0*

> **WAJIB DI SETIAP RESPONS:**
> - **Header Pembuka**: `> 🛡️ **PiGO Framework v16.0** *(Berlaku: 30 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0`
> - **Footer Penutup**: `⚡ **PiGO v16.0 Active** *(Eff: 30 Des 2026)* · **Verifikasi:** <Lolos/Sebagian/Belum/N/A> · **Wadah:** <Proyek> · **Status:** <Status>`

---

## ⚡ Daftar Pintasan Cepat & Orkestrasi Agen Otomatis

### 1. `pigo init-lanes [full|lean]` *(BARU v16.0)*
* **Agen Pelaksana**: Executor `Helium` menjalankan `scripts/init_sdlc_lanes.ps1`.
* **Tindakan Otonom**:
  1. Baca `C:\Users\IPalalloi\.gemini\config\skills\pico\references\sdlc-multi-lane.md`.
  2. Jalankan `powershell -ExecutionPolicy Bypass -File scripts/init_sdlc_lanes.ps1 -ProjectTag "<TAG>" -Mode <full|lean>` (idempotent via `ConversationService` lokal, tanpa duplikat lane).
  3. **Full Mode (6 lane)**: `00-HUB`, `01-RANCANGAN`, `02-SPEC-DIAGRAM`, `03-DEV`, `04-FIX-UAT`, `05-PROD`. **Lean Mode (3 lane)**: `01-SPEC`, `02-DEV-FIX`, `03-PROD`.
  4. Bila dijalankan di luar Antigravity desktop/sandbox memblokir loopback, tampilkan kartu pembuka chat siap salin.

### 2. `pigo spec [topik/proyek]` *(BARU v16.0)*
* **Agen Pelaksana**: `Carbon (High)` / `Neon (High)` (*Spec-Before-Code*).
* **Tindakan Otonom**:
  1. Lengkapi dokumen *upstream* sebelum kode MVP: `docs/01_RANCANGAN_ADR.md`, `docs/02_PRD_SRS.md` (`REQ-xxx`), `docs/03_DIAGRAMS.md` (Mermaid DFD Level 0, Flowchart, ERD, Sequence, State), serta `DESIGN.md` bila menyentuh UI.
  2. Pecah kebutuhan menjadi `TASK-xxx` di `.agents/task.md` dan perbarui Kartu Serah Terima 5-field (`BASELINE`, `DONE`, `DO_NOT_RERUN`, `BLOCKED`, `NEXT`) di `claude/STATUS.md`.

### 3. `pigo run [tugas]` atau `lanjut`
* **Agen Pelaksana**: `Orchestrator (Planner: Carbon/Neon -> Executor: Helium)` + delegasi otomatis ke `self` (`workspace: "share"` bila paralel) & `browser` (`flash` / *Helium* bila menyentuh UI).
* **Tindakan Otonom**:
  1. Baca `claude/STATUS.md` (termasuk daftar `DO_NOT_RERUN` & `BLOCKED`), `DESIGN.md`, `docs/` relevan, serta `.agents/working.md` & `.agents/task.md`.
  2. Eksekusi *Smallest Complete Change*, standar UX Anti-Slop, keamanan Apache+Nginx+Docker, & UU PDP (termasuk PII Redaction bila memanggil LLM).
  3. Jalankan uji sintaks/unit CLI sesi ini (`0 gagal`), pisahkan bukti **LOKAL** vs **STAGING/LIVE**, dan sajikan hasil ringkas ramah **Antigravity Android** (maks 3 butir keputusan).

### 4. `pigo ui [target/halaman]`
* **Agen Pelaksana**: `Neon / Carbon` + `browser` (*Helium*) / `compose-preview`.
* **Tindakan Otonom**: Baca `C:\Users\IPalalloi\.gemini\config\skills\pico\references\desain-ui-antislop.md` & `DESIGN.md` proyek; bangun atau poles antarmuka bebas *AI slop* (kontras WCAG AA, batas kartu tegas, `tabular-nums`, preservasi input, pakai ulang berkas profil, responsif ponsel hingga foldable `600dp+`) lalu verifikasi visualnya.

### 5. `pigo android [tugas]`
* **Agen Pelaksana**: `Orchestrator` + skill resmi `android-cli`, `android-device-hub`, dan `compose-preview`.
* **Tindakan Otonom**: Kelola proyek Android/Kotlin, jalankan `android docs search` untuk API terbaru, render `@Preview` Jetpack Compose beserta *component tree* aksesibilitasnya, atau uji aplikasi di emulator/perangkat fisik via `android layout` & `android screen capture --annotate`.

### 6. `pigo fix [isu/error]`
* **Agen Pelaksana**: `Neon` + Executor `Helium` + `research` (bila telusur lintas modul).
* **Tindakan Otonom**: Diagnosis akar masalah, perbaiki tanpa merusak signature publik, catat `TC-xxx` di `docs/04_UAT_LOG.md` (tulis `BLOCKED` bila akun/peran uji belum tersedia — jangan memalsukan dengan admin), dan uji ulang gejala awal hingga terbukti hilang.

### 7. `pigo riset [jenis/topik]`
* **Agen Pelaksana**: `Carbon` + `run_workflow` paralel (*budget cap*: maks 8–10 agen `flash_lite`/`flash`/fase, maks 2 retry/galat identik) + `research` (*Fresh-Eyes Reviewer*).
* **Tindakan Otonom**: Baca `riset-dan-literatur.md` & `kaidah-akademik.md`, terapkan satu dari **11 Jenis Literature Review** (PRISMA 2020, PRISMA-ScR, PRIOR, ENTREQ, SANRA, JBI MMSR, SotA), bangun *Claim–Evidence Matrix* PRF (DOI dicek, kontra-bukti dicatat). Bila menghasilkan `.docx/.xlsx/.pdf`, gunakan aturan `document_deliverables` (rumus asli & cek visual `read_file`).

### 8. `pigo kajian [topik]`
* **Agen Pelaksana**: `Carbon` / `openrouter_chat` (Red-Team lintas-model).
* **Tindakan Otonom**: Buat atau kerjakan `PAKET KAJIAN` sesuai PICO v4.3 (`paket-kajian.md`, bebas PII/kredensial) dan akhiri dengan baris **`Log PICO`**.

### 9. `pigo test` & `pigo preflight`
* `pigo test`: Uji sintaks/unit CLI sesi ini (`php -l`, `npm test`, `tsc --noEmit`, `python -m unittest` / `pytest`, `./gradlew test`) dengan `0 gagal`.
* `pigo preflight`: Audit pra-rilis — nol sandi demo, bebas klaim semu (*Truth-in-System*), blokir Apache+Nginx+`docs/`+`claude/`+`storage/`, *Service Worker* & cache `IndexedDB` PWA aman, PII Redaction aktif pada fitur AI, dan dokumen pribadi melewati endpoint gated ber-RBAC.

### 10. `pigo deploy`, `pigo pack`, `pigo audit`, & `pigo sync`
* `pigo pack`: Kemas paket produksi bersih (`build_upload.ps1` / `.tar.gz`) + catat SHA256 ke `RELEASE_MANIFEST.md`.
* `pigo deploy`: Siapkan **Paket Deploy Patch-Overlay** (`check → apply → verify → rollback`, `SHA256SUMS`, user non-root `umask 077`, backup kode+DB, cek pasca-deploy `403/404`, & catat ke `docs/05_DEPLOY_LOG.md`; eksekusi live menunggu *Owner GO*).
* `pigo audit`: Audit kerentanan aplikasi/fitur AI atau audit skema alat & hook lokal MCP/plugin pihak ketiga (`audit-skill.md` & `katalog-skill.md`).
* `pigo sync`: Sinkronkan Kartu Serah Terima 5-field di `claude/STATUS.md`, `.agents/working.md`, & `.agents/task.md` tanpa membuat ZIP baru.
