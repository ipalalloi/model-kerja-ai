---
name: pigo-shortcuts
description: >-
  Mendeteksi dan mengeksekusi pintasan instruksi singkat PiGO v14.2 (pigo run, pigo fix, pigo test, pigo audit, pigo riset, pigo kajian, pigo preflight, pigo deploy, pigo sync, pigo pack).
  Aktifkan skill ini ketika pengguna mengetik kata kunci singkat seperti "pigo", "pigo run", "pigo fix", "pigo test", "pigo audit", "pigo riset", "pigo kajian", "pigo preflight", "pigo deploy", "pigo sync", "pigo pack", "lanjutkan", atau perintah semi-otonom lainnya.
---

# PiGO Shortcuts & Multi-Agent Command Engine (v14.2)
*Berlaku Efektif: 6 Desember 2026 — Trio Gemini 4 (Carbon · Neon · Hydrogen) · PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0*

> **WAJIB DI SETIAP RESPONS:**
> - **Header Pembuka**: `> 🛡️ **PiGO Framework v14.2** *(Berlaku: 6 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0`
> - **Footer Penutup**: `⚡ **PiGO v14.2 Active** *(Eff: 6 Des 2026)* · **Verifikasi:** <Lolos/Sebagian/Belum/N/A> · **Wadah:** <Proyek> · **Status:** <Status>`

---

## ⚡ Daftar Pintasan Cepat & Orkestrasi Agen Otomatis

### 1. `pigo run [tugas]` atau `lanjut`
* **Agen Pelaksana**: `Orchestrator (Carbon/Neon)` + delegasi otomatis ke `self` (`workspace: "share"` bila paralel) & `browser` (`flash` bila menyentuh UI).
* **Tindakan Otonom**:
  1. Baca `claude/STATUS.md` (bila ada) serta `.agents/working.md` & `.agents/task.md`.
  2. Eksekusi *Smallest Complete Change*, standar UX lapangan (preservasi input saat gagal, *show/hide* sandi lega, pakai ulang berkas profil, auto-refresh state), keamanan Apache+Nginx, & UU PDP.
  3. Jalankan uji sintaks/unit CLI sesi ini (`0 gagal`) dan perbarui status proyek.

### 2. `pigo fix [isu/error]`
* **Agen Pelaksana**: `Neon / Carbon` + `research` (bila perlu telusur lintas modul).
* **Tindakan Otonom**: Diagnosis akar masalah, perbaiki tanpa merusak signature publik, dan uji ulang gejala awal hingga terbukti hilang.

### 3. `pigo riset [jenis/topik]`
* **Agen Pelaksana**: `Carbon` + `run_workflow` paralel (bila banyak PDF) + `research` (*Fresh-Eyes Reviewer*).
* **Tindakan Otonom**: Baca `riset-dan-literatur.md` & `kaidah-akademik.md`, terapkan satu dari **11 Jenis Literature Review** (PRISMA 2020, PRISMA-ScR, PRIOR, ENTREQ, SANRA, JBI MMSR, SotA), bangun *Claim–Evidence Matrix* PRF (DOI dicek, bukti bertentangan dicatat).

### 4. `pigo kajian [topik]`
* **Agen Pelaksana**: `Carbon` / `openrouter_chat` (Red-Team lintas-model).
* **Tindakan Otonom**: Buat atau kerjakan `PAKET KAJIAN` sesuai PICO v4.3 (`paket-kajian.md`) dan akhiri dengan baris **`Log PICO`**.

### 5. `pigo test` & `pigo preflight`
* `pigo test`: Uji sintaks/unit CLI sesi ini (`php -l`, `npm test`, `tsc --noEmit`, `pytest`) dengan `0 gagal`.
* `pigo preflight`: Audit kesiapan rilis — nol sandi bawaan/demo, bebas klaim semu (misal label BSrE belum aktif), blokir Apache+Nginx lengkap, *Service Worker* PWA aman, & dokumen pribadi lewat endpoint gated.

### 6. `pigo deploy` & `pigo pack`
* `pigo pack`: Kemas ZIP bersih via `.\build_upload.ps1` + catat SHA256 ke `RELEASE_MANIFEST.md`.
* `pigo deploy`: Siapkan **Paket Deploy Siap Setuju Sekali** sesuai standar PICO v4.3 (`coding.md`): cek pra-deploy, skrip backup kode+DB, skrip deploy idempotent, skrip `rollback`, dan daftar cek pasca-deploy `403/404` (eksekusi ke server live tetap menunggu persetujuan Owner).

### 7. `pigo audit [target/url-skill]` & `pigo sync`
* `pigo audit`: Audit keamanan kode/gateway API atau audit skema alat MCP/skill pihak ketiga sesuai OWASP MCP Security (`audit-skill.md` & `katalog-skill.md`).
* `pigo sync`: Sinkronkan `claude/STATUS.md`, `.agents/working.md`, & `.agents/task.md` tanpa membuat ZIP baru.
