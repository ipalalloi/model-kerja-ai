---
name: pigo-shortcuts
description: >-
  Mendeteksi dan mengeksekusi pintasan instruksi singkat PiGO v15.0 (pigo run, pigo fix, pigo ui, pigo android, pigo test, pigo audit, pigo riset, pigo kajian, pigo preflight, pigo deploy, pigo sync, pigo pack).
  Aktifkan skill ini ketika pengguna mengetik kata kunci singkat seperti "pigo", "pigo run", "pigo fix", "pigo ui", "pigo android", "pigo test", "pigo audit", "pigo riset", "pigo kajian", "pigo preflight", "pigo deploy", "pigo sync", "pigo pack", "lanjutkan", atau perintah semi-otonom lainnya.
---

# PiGO Shortcuts & Multi-Agent Command Engine (v15.0)
*Berlaku Efektif: 23 Desember 2026 — Kuartet Gemini 4 (Carbon · Neon · Helium · Hydrogen) · AGY Android Ready · DESIGN.md Anti-Slop · PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0*

> **WAJIB DI SETIAP RESPONS:**
> - **Header Pembuka**: `> 🛡️ **PiGO Framework v15.0** *(Berlaku: 23 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0`
> - **Footer Penutup**: `⚡ **PiGO v15.0 Active** *(Eff: 23 Des 2026)* · **Verifikasi:** <Lolos/Sebagian/Belum/N/A> · **Wadah:** <Proyek> · **Status:** <Status>`

---

## ⚡ Daftar Pintasan Cepat & Orkestrasi Agen Otomatis

### 1. `pigo run [tugas]` atau `lanjut`
* **Agen Pelaksana**: `Orchestrator (Planner: Carbon/Neon -> Executor: Helium)` + delegasi otomatis ke `self` (`workspace: "share"` bila paralel) & `browser` (`flash` / *Helium* bila menyentuh UI).
* **Tindakan Otonom**:
  1. Baca `claude/STATUS.md` (bila ada), `DESIGN.md` (bila menyentuh UI), serta `.agents/working.md` & `.agents/task.md`.
  2. Eksekusi *Smallest Complete Change*, standar UX Anti-Slop, keamanan Apache+Nginx+Docker, & UU PDP (termasuk PII Redaction bila memanggil LLM).
  3. Jalankan uji sintaks/unit CLI sesi ini (`0 gagal`) dan sajikan hasil ringkas ramah **Antigravity Android** (maks 3 butir keputusan).

### 2. `pigo ui [target/halaman]`
* **Agen Pelaksana**: `Neon / Carbon` + `browser` (*Helium*) / `compose-preview`.
* **Tindakan Otonom**: Baca `C:\Users\IPalalloi\.gemini\config\skills\pico\references\desain-ui-antislop.md` & `DESIGN.md` proyek; bangun atau poles antarmuka bebas *AI slop* (kontras WCAG AA, batas kartu tegas, `tabular-nums`, preservasi input, pakai ulang berkas profil, responsif ponsel hingga foldable `600dp+`) lalu verifikasi visualnya.

### 3. `pigo android [tugas]`
* **Agen Pelaksana**: `Orchestrator` + skill resmi `android-cli`, `android-device-hub`, dan `compose-preview`.
* **Tindakan Otonom**: Kelola proyek Android/Kotlin, jalankan `android docs search` untuk API terbaru, render `@Preview` Jetpack Compose beserta *component tree* aksesibilitasnya, atau uji aplikasi di emulator/perangkat fisik via `android layout` & `android screen capture --annotate`.

### 4. `pigo fix [isu/error]`
* **Agen Pelaksana**: `Neon` + Executor `Helium` + `research` (bila telusur lintas modul).
* **Tindakan Otonom**: Diagnosis akar masalah, perbaiki tanpa merusak signature publik, dan uji ulang gejala awal hingga terbukti hilang.

### 5. `pigo riset [jenis/topik]`
* **Agen Pelaksana**: `Carbon` + `run_workflow` paralel (*Helium* untuk banyak PDF) + `research` (*Fresh-Eyes Reviewer*).
* **Tindakan Otonom**: Baca `riset-dan-literatur.md` & `kaidah-akademik.md`, terapkan satu dari **11 Jenis Literature Review** (PRISMA 2020, PRISMA-ScR, PRIOR, ENTREQ, SANRA, JBI MMSR, SotA), bangun *Claim–Evidence Matrix* PRF (DOI dicek, kontra-bukti dicatat). Bila menghasilkan `.docx/.xlsx/.pdf`, gunakan aturan `document_deliverables` (rumus asli & cek visual `read_file`).

### 6. `pigo kajian [topik]`
* **Agen Pelaksana**: `Carbon` / `openrouter_chat` (Red-Team lintas-model).
* **Tindakan Otonom**: Buat atau kerjakan `PAKET KAJIAN` sesuai PICO v4.3 (`paket-kajian.md`, bebas PII/kredensial) dan akhiri dengan baris **`Log PICO`**.

### 7. `pigo test` & `pigo preflight`
* `pigo test`: Uji sintaks/unit CLI sesi ini (`php -l`, `npm test`, `tsc --noEmit`, `python -m unittest` / `pytest`, `./gradlew test`) dengan `0 gagal`.
* `pigo preflight`: Audit pra-rilis — nol sandi demo, bebas klaim semu (*Truth-in-System*), blokir Apache+Nginx+`claude/`+`storage/`, *Service Worker* & cache `IndexedDB` PWA aman, PII Redaction aktif pada fitur AI, dan dokumen pribadi melewati endpoint gated ber-RBAC.

### 8. `pigo deploy`, `pigo pack`, `pigo audit`, & `pigo sync`
* `pigo pack`: Kemas paket produksi bersih (`build_upload.ps1` / `.tar.gz`) + catat SHA256 ke `RELEASE_MANIFEST.md`.
* `pigo deploy`: Siapkan **Paket Deploy Satu Pintu** (pra-deploy, backup kode+DB, skrip deploy idempotent, skrip `rollback`, & cek pasca-deploy `403/404`; eksekusi live menunggu *Owner GO*).
* `pigo audit`: Audit kerentanan aplikasi/fitur AI atau audit skema alat & hook lokal MCP/plugin pihak ketiga (`audit-skill.md` & `katalog-skill.md`).
* `pigo sync`: Sinkronkan `claude/STATUS.md`, `.agents/working.md`, & `.agents/task.md` tanpa membuat ZIP baru.
