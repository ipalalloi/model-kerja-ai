# PiGO Framework — Multi-Lane SDLC, Multi-Agent AI, Android & Research Governance

**Palalloi Integrate Gravity Orchestra (v16.0 Enterprise — Berlaku Efektif: 30 Desember 2026)** | Multi-Lane SDLC (`docs/01–05`) · *Spec-Before-Code* · *Patch-Overlay Deploy* · Kuartet Gemini 4 (`Carbon · Neon · Helium · Hydrogen`) · Antigravity v2.43.1+ & Android Ready · `DESIGN.md` Anti-Slop UI · AI/PII Security & UU PDP · PICO v4.3 · PRF v1.0

[![Version](https://img.shields.io/badge/version-16.0%20Enterprise-blue)](https://github.com/ipalalloi/model-kerja-ai)
[![Effective Date](https://img.shields.io/badge/effective-30%20Dec%202026-brightgreen)]()
[![Multi-Lane SDLC](https://img.shields.io/badge/SDLC-Multi--Lane%20(6%20%7C%203)-0ea5e9)](skills/pico/references/sdlc-multi-lane.md)
[![Gemini 4 Quartet](https://img.shields.io/badge/gemini%204-Carbon%20%C2%B7%20Neon%20%C2%B7%20Helium%20%C2%B7%20Hydrogen-orange)]()
[![Mobile & Android](https://img.shields.io/badge/mobile-AGY%20Android%20%7C%20Android%20CLI%20%26%20Compose-3DDC84)]()
[![UI Standard](https://img.shields.io/badge/UI-DESIGN.md%20Anti--Slop-ff69b4)](DESIGN.md)
[![Governance](https://img.shields.io/badge/governance-PIOM--SDCM%20v0.9%20%C2%B7%20PICO%20v4.3%20%C2%B7%20PRF%20v1.0-purple)](AGENTS.md)

---

## Apa itu PiGO Framework v16.0?

PiGO Framework v16.0 adalah konstitusi model kerja AI yang ringkas, hemat token, dan teruji produksi untuk pengembangan aplikasi Web/PWA, **Aplikasi Android Native**, sistem berbantuan AI (*LLM/RAG*), serta riset ilmiah di **Google Antigravity (Desktop v2.43.1+, CLI v1.5.30+, IDE Ext v1.6.2, Web, & Antigravity Android)**—bersinergi penuh dengan **PICO v4.3** (Claude) dan **Palalloi Research Flow (`PRF v1.0`)**.

### Pembaruan Utama v16.0 (30 Desember 2026):
1. **Arsitektur *Multi-Lane SDLC* & *Spec-Before-Code* (`pigo init-lanes` & `pigo spec`)**:
   - Memecah satu proyek software menjadi beberapa ruang chat **paralel, simultan, bertahap, dan tersinkron** tanpa saling menimpa: **Chat = Jalur Kerja (*Lane*)**, **Repo (`docs/01–05`, `claude/STATUS.md`, `.agents/task.md`) = *Single Source of Truth* (SSOT)**.
   - Otomasi pembuatan lane idempotent lewat Antigravity `ConversationService` ([`scripts/init_sdlc_lanes.ps1`](scripts/init_sdlc_lanes.ps1)) dengan *fallback* kartu pembuka chat.
   - Rantai keterlacakan wajib (adaptasi `Harrypatria/senior-fde`): `REQ-xxx` (`docs/02_PRD_SRS.md`) → `DFD/ERD/Flow` (`docs/03_DIAGRAMS.md`) → `TASK-xxx` (`.agents/task.md`) → `Commit/PR` → `TC-xxx` (`docs/04_UAT_LOG.md`).
2. **Disiplin Serah Terima 5-Field & Rilis *Patch-Overlay* (`check → apply → verify → rollback`)**:
   - Diangkat dari pengalaman proyek lapangan akhir Desember 2026 (`GEOMARKET-003` & `PAL1-PORTAL-005`): mengganti rantai ZIP manual dan daemon memori pihak ketiga dengan **Kartu Serah Terima 5-Field** di `claude/STATUS.md` (**`BASELINE`, `DONE`, `DO_NOT_RERUN`, `BLOCKED`, `NEXT`**).
   - Pemisahan tegas bukti pengujian **LOKAL** vs **STAGING/LIVE**, larangan memalsukan peran uji dengan akun admin (tulis `BLOCKED`), dan paket deploy inkremental ber-`SHA256SUMS` dijalankan user non-root (`umask 077`).
3. **Batas Anggaran *Workflow* & Keamanan AGY v2.43.1+**:
   - Pembatasan eksplisit `run_workflow`: maks **8–10 agen paralel/fase**, tier hemat (`flash_lite`/`flash`/`Helium`), maks **2 percobaan** per tanda tangan galat identik, dan subagen non-interaktif bawaan (selaras rilis IDE Ext v1.6.2 & *Prompt Cache Stability*).
4. **Kuartet Gemini 4, Antigravity Android, `DESIGN.md` Anti-Slop & UU PDP**:
   - Seluruh keunggulan v15.0 dipertahankan: Executor hemat token `Gemini Helium` (>40% lebih hemat output token), *Mobile-Triage Friendly* (maks 3 butir keputusan), `android-cli`/`compose-preview`, `DESIGN.md` + 10 aturan Anti-Slop, `PIIRedactor`, anti-`eval()`, enkripsi PII `AES-256-GCM`, serta proteksi Apache + Nginx + Docker.

---

## Arsitektur *Multi-Lane SDLC* (Full 6-Lane & Lean 3-Lane)

```mermaid
flowchart LR
    L0["L0: 00-HUB<br/>claude/STATUS.md · task.md"] --> L1["L1: 01-RANCANGAN<br/>01_RANCANGAN_ADR.md · DESIGN.md"]
    L0 --> L2["L2: 02-SPEC-DIAGRAM (Paralel L1)<br/>02_PRD_SRS.md · 03_DIAGRAMS.md"]
    L1 --> L3["L3: 03-DEV<br/>src/ · app/ · tests/ (feat/...)"]
    L2 --> L3
    L3 --> L4["L4: 04-FIX-UAT (Paralel/Iteratif)<br/>04_UAT_LOG.md · fix/..."]
    L4 --> L5["L5: 05-PROD<br/>deploy/ · 05_DEPLOY_LOG.md (OWNER GO)"]
    L5 -.->|Kartu Serah Terima 5-Field| L0
```

| Mode | Jumlah Lane | Daftar Chat Standar | Cocok Untuk |
|---|---|---|---|
| **Full Mode** | 6 lane | `00-HUB`, `01-RANCANGAN`, `02-SPEC-DIAGRAM`, `03-DEV`, `04-FIX-UAT`, `05-PROD` | Proyek menengah–besar, multi-tim, staging & produksi aktif |
| **Lean Mode** | 3 lane | `01-SPEC` (L1+L2), `02-DEV-FIX` (L3+L4), `03-PROD` (L5) | Proyek kecil, prototipe cepat, atau riset eksploratif |

Rincian lengkap aturan *Single-Writer* & `ConversationService`: [`skills/pico/references/sdlc-multi-lane.md`](skills/pico/references/sdlc-multi-lane.md).

---

## Audit 7 Referensi Baru (30 Desember 2026)

| Referensi / Repo | Keputusan | Ringkasan Alasan |
|---|---|---|
| `Leonxlnx/taste-skill` | **Adaptasi** (aktif) | Sudah diserap ke `desain-ui-antislop.md` & `DESIGN.md` tanpa menambah MCP/CLI berat |
| `Harrypatria/senior-fde` | **Adaptasi** | Mengadopsi disiplin *spec-before-code* & rantai keterlacakan `REQ→Diagram→TASK→PR→TC`; tidak menjalankan `npx senior-fde` |
| `FarhanMuhammadS/kumpulan-template-prd` | **Tolak** (tidak publik) | Digantikan template lokal ramping `docs/02_PRD_SRS.md` & `docs/03_DIAGRAMS.md` (Mermaid native) |
| `andycungkrinx91/konoha` | **Adaptasi** (re-audit) | Tetap hindari daemon LangGraph/SQLite tumpang tindih; ambil batas *ask-first* & disiplin anggaran token |
| `thedotmack/claude-mem` | **Tolak pasang, adaptasi konsep** | Telemetri PostHog default ON, hook `SessionStart` global, auto-update, & risiko `uvx` dinamis; konsepnya diganti Kartu Serah Terima 5-field nol-daemon |
| `K-Dense-AI/scientific-agent-skills` | **Adaptasi selektif** | Hindari instalasi massal 170+ skill bio/kimia; pola `SKILL.md` modular + skrip deterministik lokal diserap ke riset |
| Daftar referensi UI (`outclass`, `thinkui`, `impeccable`, dll.) | **Adaptasi aturan / Tolak MCP** | Aturan sudah tercakup di `DESIGN.md`; scraping situs & `thinkui.xyz` MCP tetap ditolak |

---

## Protokol Identitas Wajib (Header & Footer Stamp)

**Pembuka Respons (Baris Pertama):**
> 🛡️ **PiGO Framework v16.0** *(Berlaku: 30 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0

**Penutup Respons (Baris Terakhir):**
```markdown
---
⚡ **PiGO v16.0 Active** *(Eff: 30 Des 2026)* · **Verifikasi:** `<Lolos / Sebagian / Belum / N/A>` · **Wadah:** `<Nama Proyek / Global>` · **Status:** `<Selesai / In-Progress / Menunggu Keputusan>`
```

---

## Pintasan Perintah PiGO (PiGO Shortcuts v16.0)

| Perintah | Deskripsi Tindakan Otonom Agen |
|---|---|
| `pigo init-lanes [full\|lean]` | Buat ruang chat lane idempotent via `scripts/init_sdlc_lanes.ps1` (`ConversationService` lokal + fallback kartu) |
| `pigo spec [topik]` | Susun `docs/01_RANCANGAN_ADR.md`, `02_PRD_SRS.md` (`REQ-xxx`), & `03_DIAGRAMS.md` (Mermaid) sebelum coding MVP |
| `pigo run [tugas]` | Baca `claude/STATUS.md` (`DO_NOT_RERUN`/`BLOCKED`), `DESIGN.md`, & `docs/`, lalu eksekusi fitur (*Planner → Helium*) |
| `pigo ui [halaman]` | Bangun/poles antarmuka berstandar `DESIGN.md` & 10 aturan deterministik *Anti-UI-Slop* + verifikasi visual |
| `pigo android [tugas]` | Buat/uji aplikasi Android via `android-cli`, render `@Preview` Compose, & inspeksi layar Device Hub |
| `pigo fix [isu]` | Diagnosis akar error, catat `TC-xxx` di `docs/04_UAT_LOG.md` (tulis `BLOCKED` bila peran uji belum ada), & uji ulang |
| `pigo riset [jenis/topik]` | Jalankan telaah pustaka (**01–11 Jenis Review**), *budgeted* `run_workflow`, & *Claim–Evidence Matrix* PRF |
| `pigo kajian [topik]` | Buat atau kerjakan **PAKET KAJIAN** sesuai PICO v4.3 + hasilkan baris `Log PICO` untuk *PICO Monitor* |
| `pigo test` / `pigo preflight` | `test`: uji CLI `0 gagal` · `preflight`: nol sandi demo, blokir `docs/`+`claude/`+`storage/`, PII Redaction & UU PDP |
| `pigo deploy` / `pigo pack` | `deploy`: **Patch-Overlay** (`check→apply→verify→rollback`, `SHA256SUMS`, non-root `umask 077`) · `pack`: rilis bersih |
| `pigo audit` / `pigo sync` | `audit`: kerentanan kode/LLM/MCP · `sync`: perbarui Kartu Serah Terima 5-field di `claude/STATUS.md` tanpa ZIP baru |

---

## Riwayat Evolusi

| Versi | Highlight Utama | Tanggal Berlaku |
|---|---|---|
| v1.0 - v10.0 | Fondasi OWASP, Clean MVC, Autonomous Goal-Pursuing & Zero-Friction PiGO | Jul - Sep 2026 |
| v11.0 - v13.4 | Resilience Engine, Multi-Tier Collaboration, Fail-Closed CI & PIOM DSOM-009 | Okt - 1 Nov 2026 |
| v14.0 - v14.2 | Jembatan PICO v4.3, Header/Footer Stamp, Apache+Nginx UU PDP, Trio Gemini 4 & PRF 11-Review | 20 Nov - 6 Des 2026 |
| v15.0 | Kuartet Gemini 4 + `Gemini Helium`, AGY Android Ready, `DESIGN.md` Anti-Slop, `PIIRedactor` & Workspace Trust | 23 Des 2026 |
| **v16.0** | **Multi-Lane SDLC (6/3 lane + `ConversationService`), *Spec-Before-Code* (`docs/01–05`), Kartu Serah Terima 5-Field (`DO_NOT_RERUN`/`BLOCKED`), *Patch-Overlay Deploy*, & Budget `run_workflow` (AGY v2.43.1+)** | **30 Des 2026** |

---

## Verifikasi Integritas Arsip Rilis

| Rilis | Berkas Arsip | Hash SHA256 |
|---|---|---|
| **v16.0** | `model_kerja_v16.0_multilane_sdlc.zip` | `446B12A6A60BD1A2A6880D159D7D41B15981CC4B9C3A3256922F61597D457F30` |
| v15.0 | `model_kerja_v15.0_helium_android_designmd.zip` | `A73C8BC3E146830277B72EE4AD8F4058A1F1B421425BA3D5B249951C6EF7F0E3` |
| v14.2 | `model_kerja_v14.2_gemini4_trio_pico43.zip` | `C2FA9C5958BDFBBF058076E37C33E55A1AE58AA2E4AA8E9E82BD0ECC16FF3AFC` |
| v14.1 | `model_kerja_v14.1_carbon_orchestrator_prf.zip` | `6433AB47AD6E6D385A28B3B5B7180182FB7CB28B896D84B73093DFC341B649D9` |

---
*Dikelola dan dikembangkan oleh [@ipalalloi](https://github.com/ipalalloi)*
