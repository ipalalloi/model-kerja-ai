# PiGO Framework — Multi-Agent AI, Android/Mobile & Research Governance

**Palalloi Integrate Gravity Orchestra (v15.0 Enterprise — Berlaku Efektif: 23 Desember 2026)** | Kuartet Gemini 4 (`Carbon · Neon · Helium · Hydrogen`) · Antigravity v2.43+ & Antigravity Android Ready · `DESIGN.md` Anti-Slop UI · AI/PII Security & UU PDP · PICO v4.3 · PRF v1.0

[![Version](https://img.shields.io/badge/version-15.0%20Enterprise-blue)](https://github.com/ipalalloi/model-kerja-ai)
[![Effective Date](https://img.shields.io/badge/effective-23%20Dec%202026-brightgreen)]()
[![Gemini 4 Quartet](https://img.shields.io/badge/gemini%204-Carbon%20%C2%B7%20Neon%20%C2%B7%20Helium%20%C2%B7%20Hydrogen-orange)]()
[![Mobile & Android](https://img.shields.io/badge/mobile-AGY%20Android%20%7C%20Android%20CLI%20%26%20Compose-3DDC84)]()
[![UI Standard](https://img.shields.io/badge/UI-DESIGN.md%20Anti--Slop-ff69b4)](DESIGN.md)
[![Governance](https://img.shields.io/badge/governance-PIOM--SDCM%20v0.9%20%C2%B7%20PICO%20v4.3%20%C2%B7%20PRF%20v1.0-purple)](AGENTS.md)

---

## Apa itu PiGO Framework v15.0?

PiGO Framework v15.0 adalah konstitusi model kerja AI generasi akhir-2026 yang ringkas (< 90 baris inti), sangat hemat token, dan teruji produksi untuk pengembangan aplikasi Web/PWA, **Aplikasi Android Native**, sistem berbantuan AI (*LLM/RAG*), serta riset ilmiah di **Google Antigravity (Desktop v2.43+, CLI, Web, & Antigravity Android)**—bersinergi penuh dengan **PICO v4.3** (Claude) dan **Palalloi Research Flow (`PRF v1.0`)**.

### Pembaruan Utama v15.0 (23 Desember 2026):
1. **Kuartet Gemini 4 & Penghematan Token Ekstrem dengan `Gemini Helium` (Rilis 18 Des 2026)**:
   - Mengadopsi **Orchestrator Mode** resmi Antigravity v2.43: memadukan **Planner** (`Gemini 4 Carbon` / `Neon High`) untuk merancang cetak biru *read-only* dengan **Default Executor `Gemini 4 Helium`** (menggunakan **>40% lebih sedikit output token** dengan kecepatan tinggi, fallback ke `Hydrogen`) untuk pencarian berkas, edit kode, build, dan pengujian.
2. **Dukungan Penuh Ekosistem Antigravity Android (Dua Dimensi Mobile)**:
   - **A. Kendali Jarak Jauh dari Ponsel/Foldable (*Antigravity Mobile — Remote Control & Remote Agents*)**: Respons agen diformat *Mobile-Triage Friendly* (ringkasan eksekutif di atas + maksimal **3 butir Keputusan** beropsi default jelas) agar mudah di-approve satu tangan lewat filter *Needs you* di ponsel Android maupun tampilan *two-pane* (`600dp+`) di layar lipat/tablet.
   - **B. Pengembangan Aplikasi Android Native (`pigo android`)**: Mengintegrasikan skill resmi `android-cli`, `android-device-hub` (emulator AVD & mirroring perangkat fisik + inspeksi `android layout` / `android screen`), dan `compose-preview` (render `@Preview` Jetpack Compose + audit aksesibilitas *component tree*).
3. **Standar `DESIGN.md` & 10 Aturan Deterministik Pembasmi *AI UI Slop* (`pigo ui`)**:
   - Mengadaptasi spesifikasi **`google-labs-code/design.md`** dan aturan deterministik **`pbakaus/impeccable`** ke dalam template [`DESIGN.md`](DESIGN.md) serta rujukan [`skills/pico/references/desain-ui-antislop.md`](skills/pico/references/desain-ui-antislop.md)—tanpa memasang CLI/MCP pihak ketiga yang membebani konteks.
4. **Keamanan Aplikasi Modern, Fitur AI (*LLM Guardrails*), UU PDP & Workspace Trust**:
   - Diangkat dari arsitektur produksi terbaru (`SiPAL`, `SIP Survey v2.0`, `SIMPEL-C`, `DOSEN`, `Antasena Tutor`): mewajibkan **PII Redaction** sebelum memanggil API LLM Cloud, isolasi teks pengguna sebagai *untrusted data* (anti *indirect prompt injection*), kalkulasi rumus/skor via **AST deterministik tanpa `eval()`**, enkripsi PII at-rest (`AES-256-GCM`) & cache offline PWA (`IndexedDB` WebCrypto), *Workspace Trust* Antigravity v2.43, serta anotasi `readOnlyHint: true` pada `openrouter-mcp` v1.2.0.

---

## Arsitektur Komando Kuartet Gemini 4 & Lintas-Permukaan (Desktop + Android)

```mermaid
flowchart TD
    U["Pengguna: Desktop AGY v2.43 / CLI / Antigravity Android<br/>(Remote Control WebRTC & Cloud Remote Agents)"] --> O["Orchestrator Planner: Gemini 4 Carbon / Neon High<br/>(Arsitektur, Audit Keamanan, Sintesis Riset & Keputusan Gate)"]
    
    O -->|Handoff Eksekusi >40% Hemat Token| E["Default Executor: Gemini 4 Helium (fallback Hydrogen)<br/>(Edit Kode Presisi, Search, Build & Test CLI)"]
    O -->|Eksplorasi >3 Langkah & Fresh-Eyes Review| R["Subagen: research (Read-Only, Konteks Segar)"]
    O -->|Uji UI Web/PWA, DESIGN.md & Cek 403/404| B["Subagen: browser (Model Cepat: Helium / flash)"]
    O -->|Proyek Kotlin / Android Native| A["Android Suite: android-cli · device-hub · compose-preview"]
    O -->|Modul Paralel & Ekstraksi >=5 File/PDF| W["Subagen self (Git Worktree 'share') & Python run_workflow"]
    O <-->|claude/STATUS.md · PAKET KAJIAN · Log PICO| P["Claude Hub (PICO v4.3) & OpenRouter Red-Team v1.2"]
```

---

## Protokol Identitas Wajib (Header & Footer Stamp)

**Pembuka Respons (Baris Pertama):**
> 🛡️ **PiGO Framework v15.0** *(Berlaku: 23 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0

**Penutup Respons (Baris Terakhir):**
```markdown
---
⚡ **PiGO v15.0 Active** *(Eff: 23 Des 2026)* · **Verifikasi:** `<Lolos / Sebagian / Belum / N/A>` · **Wadah:** `<Nama Proyek / Global>` · **Status:** `<Selesai / In-Progress / Menunggu Keputusan>`
```

---

## Pintasan Perintah PiGO (PiGO Shortcuts v15.0)

| Perintah | Deskripsi Tindakan Otonom Agen |
|---|---|
| `pigo run [tugas]` | Baca `claude/STATUS.md`, `DESIGN.md`, & `.agents/working.md`, lalu eksekusi fitur (*Planner $\rightarrow$ Helium Executor*) |
| `pigo ui [halaman]` | Bangun/poles antarmuka berstandar `DESIGN.md` & 10 aturan deterministik *Anti-UI-Slop* + verifikasi visual |
| `pigo android [tugas]` | Buat/uji aplikasi Android via `android-cli`, render `@Preview` Compose, & inspeksi layar Device Hub (`android layout/screen`) |
| `pigo fix [isu]` | Diagnosis akar error, perbaiki tanpa merusak signature publik, dan uji ulang hingga gejala hilang |
| `pigo riset [jenis/topik]` | Jalankan telaah pustaka (**01–11 Jenis Review**), protokol PRISMA/PCC/SPIDER, & *Claim–Evidence Matrix* PRF |
| `pigo kajian [topik]` | Buat atau kerjakan **PAKET KAJIAN** sesuai PICO v4.3 + hasilkan baris `Log PICO` untuk *PICO Monitor* |
| `pigo test` | Jalankan Gerbang Verifikasi sintaks/unit CLI (`php -l`, `npm test`, `tsc --noEmit`, `unittest`/`pytest`, `gradlew`) |
| `pigo preflight` | Cek pra-rilis: nol sandi demo, bebas klaim semu, blokir Apache+Nginx+`claude/`+`storage/`, PII Redaction, & UU PDP |
| `pigo deploy` | Siapkan **Paket Deploy Satu Pintu** (pra-deploy, backup kode+DB, skrip deploy idempotent, rollback, & cek `403/404`) |
| `pigo audit [target]` | Audit kerentanan kode/LLM/PWA atau audit skema alat & hook lokal MCP/plugin pihak ketiga (`katalog-skill.md`) |
| `pigo sync` / `pigo pack` | `sync`: perbarui `claude/STATUS.md` & memori tanpa ZIP baru · `pack`: kemas paket rilis bersih (`build_upload.ps1`) |

---

## Riwayat Evolusi

| Versi | Highlight Utama | Tanggal Berlaku |
|---|---|---|
| v1.0 - v10.0 | Fondasi OWASP, Clean MVC, Autonomous Goal-Pursuing & Zero-Friction PiGO | Jul - Sep 2026 |
| v11.0 - v13.4 | Resilience Engine, Multi-Tier Collaboration, Fail-Closed CI & PIOM DSOM-009 | Okt - 1 Nov 2026 |
| v14.0 - v14.1 | Jembatan PICO, Header/Footer Stamp Wajib, Apache+Nginx UU PDP & PRF 11-Review Engine | 20 - 25 Nov 2026 |
| v14.2 | Trio Gemini 4, Sinkronisasi PICO v4.3 (`claude/STATUS.md`), UX Lapangan & Paket Deploy Satu Pintu | 6 Des 2026 |
| **v15.0** | **Kuartet Gemini 4 + Executor Hemat Token `Gemini Helium`, Dukungan Penuh Antigravity Android (Mobile Triage & Native Android CLI/Compose), Spesifikasi `DESIGN.md` Anti-Slop, serta Keamanan Fitur AI (`PIIRedactor`, Anti-`eval()`, Encrypted Offline PWA & Workspace Trust)** | **23 Des 2026** |

---

## Verifikasi Integritas Arsip Rilis

| Rilis | Berkas Arsip | Hash SHA256 |
|---|---|---|
| **v15.0** | `model_kerja_v15.0_helium_android_designmd.zip` | `A73C8BC3E146830277B72EE4AD8F4058A1F1B421425BA3D5B249951C6EF7F0E3` |
| v14.2 | `model_kerja_v14.2_gemini4_trio_pico43.zip` | `C2FA9C5958BDFBBF058076E37C33E55A1AE58AA2E4AA8E9E82BD0ECC16FF3AFC` |
| v14.1 | `model_kerja_v14.1_carbon_orchestrator_prf.zip` | `6433AB47AD6E6D385A28B3B5B7180182FB7CB28B896D84B73093DFC341B649D9` |

---
*Dikelola dan dikembangkan oleh [@ipalalloi](https://github.com/ipalalloi)*
