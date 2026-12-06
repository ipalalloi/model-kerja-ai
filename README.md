# PiGO Framework — Multi-Agent AI Orchestration, Security & Research Governance

**Palalloi Integrate Gravity Orchestra (v14.2 Enterprise — Berlaku Efektif: 6 Desember 2026)** | Trio Gemini 4 (`Carbon · Neon · Hydrogen`) · Antigravity v2.38+ · PICO v4.3 Sync (`claude/STATUS.md`) · Field-Tested UX & API Gateway · PRF v1.0 Academic Engine

[![Version](https://img.shields.io/badge/version-14.2%20Enterprise-blue)](https://github.com/ipalalloi/model-kerja-ai)
[![Effective Date](https://img.shields.io/badge/effective-6%20Dec%202026-brightgreen)]()
[![Gemini 4 Trio](https://img.shields.io/badge/gemini%204-Carbon%20%C2%B7%20Neon%20%C2%B7%20Hydrogen-orange)]()
[![Governance](https://img.shields.io/badge/governance-PIOM--SDCM%20v0.9%20%C2%B7%20PICO%20v4.3%20%C2%B7%20PRF%20v1.0-purple)](AGENTS.md)
[![CI Pipeline](https://img.shields.io/badge/ci-fail--closed%20php--lint%20%7C%20gitleaks%20v3-brightgreen)](.github/workflows/ci.yml)

---

## Apa itu PiGO Framework v14.2?

PiGO Framework v14.2 adalah konstitusi model kerja AI yang ringkas (< 100 baris inti), gesit, dan teruji lapangan untuk pengembangan perangkat lunak, integrasi layanan mikro/gateway, serta riset ilmiah di **Google Antigravity (v2.38+)**—terintegrasi penuh dengan **PICO v4.3** (Claude) dan **Palalloi Research Flow (`PRF v1.0`)**.

### Pembaruan Utama v14.2 (6 Desember 2026):
1. **Transisi Penuh ke Trio Gemini 4 & Disiplin Anti-Quota-Drain (Antigravity v2.38)**:
   - Menghapus seluruh rujukan model yang telah pensiun (*Gemini 3.8 Flash*, *Gemini 4 Argon*, *Claude 4.6*, *claude-3.5-sonnet*).
   - Mengatur alokasi kuota cerdas: **`Gemini 4 Carbon`** khusus arsitektur/audit/riset mendalam, **`Gemini 4 Neon`** sebagai *sweet-spot* koding & *refactoring* harian, serta **`Gemini 4 Hydrogen`** (`flash` / `flash_lite`) untuk uji CLI, subagen `browser`, dan *fan-out* paralel—mencegah habisnya kuota akibat loop *thinking tokens*.
2. **Sinkronisasi Penuh PICO v4.3 & Satu Titik Status (`claude/STATUS.md`)**:
   - Menyatukan status proyek lintas-agen antara Antigravity dan Claude melalui `claude/STATUS.md` (ditambah proteksi blokir `claude/` di `.htaccess`, `nginx.conf.example`, dan eksklusi `build_upload.ps1` agar tidak pernah bocor ke server publik).
   - Mengadopsi **OWASP MCP Security Cheat Sheet** untuk audit skema alat MCP & pembatasan scope token minimum.
3. **Adopsi Temuan Uji Coba Lapangan & Arsitektur Gateway (`SIMPEL-C`, `WA_C`, `CoreStay`)**:
   - **Standar UX Layanan Publik**: Preservasi isian form saat gagal login/validasi, ikon mata *Show/Hide Password* dengan jarak klik lega, ubah sandi mandiri di profil, **pakai ulang berkas profil** (tanpa unggah berulang), hierarki tipografi & batas kartu tegas, serta *auto-refresh* state tanpa F5 manual.
   - **Standar Gateway Eksternal & Pengendalian Biaya**: Jalur API resmi (misal Meta WhatsApp Cloud API dengan penahanan pesan di luar jendela 24 jam `hold` bebas biaya template), *constant-time key check*, HMAC webhook, `Idempotency-Key`, antrean SQLite/DB tahan-mati, & isolasi multi-tenant.
   - **Paket Deploy Satu Pintu (`pigo deploy`)**: Cek pra-deploy (`preflight` + SHA256) $\rightarrow$ backup otomatis kode, berkas warga, & semua DB di server $\rightarrow$ skrip deploy idempotent sekali jalan + `rollback.sh` $\rightarrow$ cek pasca-deploy `403/404`.
4. **Pemangkasan Bloat & Perbaikan Sidecar MCP**:
   - Konstitusi `AGENTS.md` dirampingkan mengikuti standar emas industri (< 100 baris padat).
   - Sidecar `openrouter-mcp` diperbarui ke v1.1.0 (menghapus model default mati & memasang `AbortSignal.timeout(90000)` agar tidak pernah menggantung sesi).

---

## Arsitektur Komando Trio Gemini 4 & Kolaborasi Lintas-Agen

```mermaid
flowchart TD
    U["Pengguna (1 Pintu Instruksi: pigo run / fix / riset / deploy / kajian)"] --> O["Orchestrator Utama<br/>Gemini 4 Carbon (Arsitektur/Riset/Audit) | Gemini 4 Neon (Koding Harian)"]
    
    O -->|Eksplorasi >3 langkah & Fresh-Eyes Review| R["Subagen: research<br/>(Read-Only, Konteks Segar)"]
    O -->|Uji UI Live, UX Form & Cek 403/404| B["Subagen: browser<br/>(Gemini 4 Hydrogen / flash)"]
    O -->|Modul Paralel Bebas Konflik| S["Subagen: self<br/>(Git Worktree: workspace='share'/'branch')"]
    O -->|Fan-Out >=5 Berkas / Ekstraksi PDF| W["Python Workflow: run_workflow<br/>(parallel / pipeline + JSON Schema)"]
    O <-->|claude/STATUS.md · PAKET KAJIAN · Log PICO| P["Claude Hub (PICO v4.3)<br/>& OpenRouter Red-Team (Timeout 90s)"]
```

---

## Protokol Identitas Wajib (Header & Footer Stamp)

**Pembuka Respons (Baris Pertama):**
> 🛡️ **PiGO Framework v14.2** *(Berlaku: 6 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0

**Penutup Respons (Baris Terakhir):**
```markdown
---
⚡ **PiGO v14.2 Active** *(Eff: 6 Des 2026)* · **Verifikasi:** `<Lolos / Sebagian / Belum / N/A>` · **Wadah:** `<Nama Proyek / Global>` · **Status:** `<Selesai / In-Progress / Menunggu Keputusan>`
```

---

## Pintasan Perintah PiGO (PiGO Shortcuts v14.2)

| Perintah | Deskripsi Tindakan Otonom Agen |
|---|---|
| `pigo run [tugas]` | Baca `claude/STATUS.md` & `.agents/working.md`, lalu eksekusi fitur (*Smallest Complete Change* + UX Lapangan) |
| `pigo fix [isu]` | Diagnosis akar error, perbaiki tanpa merusak signature publik, dan uji ulang hingga gejala hilang |
| `pigo riset [jenis/topik]` | Jalankan telaah pustaka (**01–11 Jenis Review**), protokol PRISMA/PCC/SPIDER, & *Claim–Evidence Matrix* PRF |
| `pigo kajian [topik]` | Buat atau kerjakan **PAKET KAJIAN** sesuai PICO v4.3 + hasilkan baris `Log PICO` untuk *PICO Monitor* |
| `pigo test` | Jalankan Gerbang Verifikasi sintaks/unit CLI (`php -l`, `npm test`, `tsc --noEmit`, `pytest`) pada sesi aktif |
| `pigo preflight` | Cek pra-rilis: nol sandi demo, bebas klaim semu (BSrE), blokir Apache+Nginx+`claude/`, & kepatuhan UU PDP |
| `pigo deploy` | Siapkan **Paket Deploy Satu Pintu** (pra-deploy, skrip backup kode+DB, skrip deploy idempotent, rollback, & cek `403/404`) |
| `pigo audit [target]` | Audit keamanan kode/gateway API atau audit skema alat MCP pihak ketiga (OWASP MCP Security) |
| `pigo sync` / `pigo pack` | `sync`: perbarui `claude/STATUS.md` & memori tanpa ZIP baru · `pack`: kemas ZIP bersih via `build_upload.ps1` |

---

## Riwayat Evolusi

| Versi | Highlight Utama | Tanggal Berlaku |
|---|---|---|
| v1.0 - v10.0 | Fondasi OWASP, Clean MVC, Autonomous Goal-Pursuing & Zero-Friction PiGO | Jul - Sep 2026 |
| v11.0 - v13.4 | Resilience Engine, Multi-Tier Collaboration, Fail-Closed CI & PIOM DSOM-009 | Okt - 1 Nov 2026 |
| v14.0 | Jembatan PICO v4.2, Header/Footer Stamp Wajib & Progressive Disclosure | 20 Nov 2026 |
| v14.1 | Orkestrasi Multi-Agen, Keamanan Apache+Nginx & UU PDP, serta PRF 11-Review Engine | 25 Nov 2026 |
| **v14.2** | **Trio Gemini 4 (Carbon · Neon · Hydrogen), Sinkronisasi PICO v4.3 (`claude/STATUS.md` & OWASP MCP), Standar UX Uji Lapangan & Gateway API, serta Paket Deploy Satu Pintu** | **6 Des 2026** |

---

## Verifikasi Integritas Arsip Rilis

| Rilis | Berkas Arsip | Hash SHA256 |
|---|---|---|
| **v14.2** | `model_kerja_v14.2_gemini4_trio_pico43.zip` | `C2FA9C5958BDFBBF058076E37C33E55A1AE58AA2E4AA8E9E82BD0ECC16FF3AFC` |
| v14.1 | `model_kerja_v14.1_carbon_orchestrator_prf.zip` | `6433AB47AD6E6D385A28B3B5B7180182FB7CB28B896D84B73093DFC341B649D9` |
| v14.0 | `model_kerja_v14.0_unified_pigo_pico.zip` | `EEA15459416920BD353BDDFFC60E0499D63EDF99379F4B24F13A4364175C0183` |

---
*Dikelola dan dikembangkan oleh [@ipalalloi](https://github.com/ipalalloi)*
