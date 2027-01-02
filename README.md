# PiGO Framework — Zero-Friction, Sentinel Protection, Multi-Lane SDLC & AI Governance

**Palalloi Integrate Gravity Orchestra (v17.1 Enterprise — Berlaku Efektif: 2 Januari 2027)** | *Continuous Lane Autopilot* · *Auto-Cascade Multi-Lane* · **PiGO Sentinel** (`irfan.palalloi.web.id`) · Kuartet Gemini 4 · AGY v2.43.1 / CLI v1.6.7 · `DESIGN.md` Anti-Slop · UU PDP · PICO v4.3 · PRF v1.0

[![Version](https://img.shields.io/badge/version-17.1%20Enterprise-blue)](https://github.com/ipalalloi/model-kerja-ai)
[![Effective Date](https://img.shields.io/badge/effective-2%20Jan%202027-brightgreen)]()
[![Sentinel](https://img.shields.io/badge/security-PiGO%20Sentinel%20Ed25519-0f172a)](skills/pico/references/proteksi-rilis-sentinel.md)
[![Multi-Lane SDLC](https://img.shields.io/badge/SDLC-Multi--Lane%20(6%20%7C%203)-0ea5e9)](skills/pico/references/sdlc-multi-lane.md)
[![Gemini 4 Quartet](https://img.shields.io/badge/gemini%204-Carbon%20%C2%B7%20Neon%20%C2%B7%20Helium%20%C2%B7%20Hydrogen-orange)]()
[![Mobile & Android](https://img.shields.io/badge/mobile-AGY%20Android%20%7C%20Android%20CLI%20%26%20Compose-3DDC84)]()
[![Governance](https://img.shields.io/badge/governance-PIOM--SDCM%20v0.9%20%C2%B7%20PICO%20v4.3%20%C2%B7%20PRF%20v1.0-purple)](AGENTS.md)

---

## Apa itu PiGO Framework v17.1?

PiGO Framework v17.1 adalah konstitusi model kerja AI yang cepat, otonom beruntun tanpa berhenti per task (*Continuous Lane Autopilot*), tersinkron lintas lane (*Auto-Cascade Multi-Lane*), terlindungi di fase produksi lewat **PiGO Sentinel**, serta selaras dengan **Google Antigravity (App v2.43.1, CLI v1.6.7, IDE Ext v1.6.2, Web, & Antigravity Android)**, **PICO v4.3** (Claude), dan **Palalloi Research Flow (`PRF v1.0`)**.

### Pembaruan Utama v17.1 (2 Januari 2027 — Hasil Evaluasi Proyek Sentinel):
1. **Continuous Lane Autopilot (*Zero Stop-Per-Task*):** saat `pigo run` / `lanjut` berjalan di suatu lane, agen mengeksekusi beruntun **seluruh `TASK-xxx` `[ ]`** milik lane aktif hingga tuntas (dengan *checkpoint* `claude/STATUS.md` & `.agents/task.md` tiap 2–3 task) — **tanpa berhenti bertanya per task** kecuali *Hard Boundary*/kritis, error berulang `>2×`, atau instruksi baru pengguna.
2. **Auto-Cascade Multi-Lane (`01-SPEC → 02-DEV-FIX → 03-PROD`):** menggunakan SSOT **`.agents/lane_state.json`** + skrip **`scripts/cascade_lane.{ps1,sh}`** (`pigo cascade [spec|dev]`) melalui 3 mode resmi: *Auto-Spawn Cascade* (`ConversationService/CreateConversation`), *Native `/swarm` Shared Board*, dan *Pull-on-Open Auto-Sync*. Anti-loop `max_cascade_depth = 3`, dan **`03-PROD` wajib berhenti di Gate `OWNER GO`**.

### Pembaruan Sebelumnya v17.0 (2 Januari 2027):
1. **Eksekusi *Zero-Admin-Friction* & Eskalasi Darurat 1-Tap Android**:
   - Menghilangkan jeda konfirmasi administratif pada alur kerja harian: agen menjalankan tuntas baca status/DB, edit kode/dokumen, uji CLI/CI/browser, `pigo spec`/`sync`/`preflight`, cabang & PR tanpa bertanya berulang.
   - Eskalasi **HANYA** saat darurat / *Hard Boundaries* (deploy/mutasi live produksi, `DROP`/`TRUNCATE`, hapus permanen, `push --force`/`reset --hard`, ubah signature API/RBAC/formula nilai/keuangan, `~/.gemini`/`~/.claude`, atau PII keluar) dalam format **Kartu Keputusan Darurat** (maks 3 butir + `[Rekomendasi]`, siap *1-tap approval* di **Antigravity Android** *Needs you*).
   - Dilengkapi resep izin **Antigravity App (`Settings → Permissions → Auto` + allowlist baca/lint/test)** di [`skills/pico/references/coding.md`](skills/pico/references/coding.md).
2. **PiGO Sentinel — Proteksi Rilis Produksi & Gerbang Token Agen AI (`irfan.palalloi.web.id`)**:
   - **Zero-Blueprint Leakage:** `build_upload.ps1`, `.htaccess`, dan `nginx.conf.example` v17.0 menutup celah kebocoran `docs/`, `scripts/`, `tests/`, `README.md`, `RELEASE_MANIFEST.md`, `.map`, `.tgz`, `phpunit.xml`, & `tsconfig.json`.
   - **Anti-Bot / Anti-AI-Crawler:** default `X-Robots-Tag: noindex, nofollow, noai, noimageai`, *velocity/enumeration guard* + *auto-expiring block* (adaptasi pola `rahuljoshua77/tameng`), binding sesi/MFA peran sensitif, & UUID/ULID.
   - **Signed License Lease (Ed25519, Anti-SPOF) & Short-Lived Agent Pass Token:** status `active`/`maintenance` terpusat di `irfan.palalloi.web.id` (cache lokal TTL 24–72 jam + *grace period* 48 jam, transparan di SLA) serta token akses diagnostik `X-PiGO-Agent-Token` (TTL 15–60 menit, *scope* sempit, tercatat `audit_logs`). Rincian lengkap: [`skills/pico/references/proteksi-rilis-sentinel.md`](skills/pico/references/proteksi-rilis-sentinel.md).
3. **Penyelarasan AGY CLI v1.6.7 & Anti-Cache Staging LiteSpeed**:
   - Aturan `/swarm` CLI v1.6.7: **dilarang** pindah model otomatis saat kuota habis (*cegah cross-pool quota drain*; lapor & tunggu); pembersihan worker tersembunyi via `agy conversations clean --hidden`; serta penolakan bundel skill massal demi menjaga *Prompt Cache Stability*.
   - Pelajaran produksi **`faip` (2 Jan 2027)**: opsi anti-cache staging LiteSpeed (`CacheDisable public /`, `ExpiresActive Off`, `no-store`, & `?v=x.y.z`) ditambahkan ke `.htaccess` dan `nginx.conf.example`.
4. **Pembersihan Repositori (*Repo Hygiene*)**:
   - Menghapus duplikat usang `global-rules/` & `template/` dari root `model-kerja-ai` (tetap ada di riwayat Git) serta mengarsipkan dokumen kajian/penetapan lama ke `docs/arsip/`.

---

## PiGO Anywhere — Akses & Sinkronisasi Lintas Perangkat (Win / Mac / Linux / Web / Android)

Model kerja ini bebas ketergantungan path mesin lokal (`plugin.json` + installer 1-perintah + *Personal Cloud Skills*).

### 1. Pasang / Perbarui di Komputer Baru (Windows, macOS, Linux, WSL)

**Cara Utama — Antigravity Plugin Resmi (1 Perintah, Bebas *Double-Loading*):**
```bash
agy plugin install https://github.com/ipalalloi/model-kerja-ai
```
*(Folder `rules/` di repositori ini murni hanya memuat `rules/AGENTS.md` sehingga langsung kompatibel 100% sebagai plugin Antigravity.)*

**Alternatif Tanpa CLI `agy` (Skrip Installer Lintas-OS):**
```powershell
# Windows PowerShell (mode standalone — default)
irm https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.ps1 | iex

# Windows PowerShell (mode Antigravity Plugin — pigo-framework)
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.ps1))) -Mode plugin
```

```bash
# macOS / Linux / WSL (mode standalone — default)
curl -fsSL https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.sh | bash

# macOS / Linux / WSL (mode Antigravity Plugin)
curl -fsSL https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/install.sh | bash -s -- --mode plugin
```
> Pilih **salah satu mode** (`standalone` **atau** `plugin`) pada satu komputer agar aturan tidak dimuat dua kali. Jalankan ulang perintah yang sama kapan pun untuk memperbarui ke versi terbaru.

### 2. Akses dari HP Android, Tablet, atau Browser Tanpa PC Menyala (**Remote Agents**)
1. **Upload 1× Personal Cloud Skills ke Akun Google:** buka **Plugins → Skills → `+` (Add Skill)** di Antigravity App atau `antigravity.google.com`, lalu unggah folder `skills/pico` dan `skills/pigo-shortcuts` (tersimpan di akun Google & aktif di semua sesi Remote Agents; batas 2 MiB / 100 berkas).
2. **Sertakan Aturan di Repo Proyek:** pastikan setiap repo GitHub proyek memuat `AGENTS.md`, `.agents/skills/`, dan `claude/STATUS.md` (otomatis terbaca di Desktop, Web, Android, Cursor, & Claude PICO).
3. **Jaga Rahasia Tetap di Luar Git:** simpan `.env`, API key LLM, dan kunci privat Ed25519 hanya di **Network Secrets / Environment Variables** (Remote Agents) atau *password manager* terenkripsi.

---

## Arsitektur *Multi-Lane SDLC* & *PiGO Sentinel*

```mermaid
flowchart LR
    L0["L0: 00-HUB<br/>claude/STATUS.md · task.md"] --> L1["L1: 01-RANCANGAN<br/>01_RANCANGAN_ADR.md · DESIGN.md"]
    L0 --> L2["L2: 02-SPEC-DIAGRAM (Paralel)<br/>02_PRD_SRS.md · 03_DIAGRAMS.md"]
    L1 --> L3["L3: 03-DEV<br/>src/ · app/ · tests/ (feat/...)"]
    L2 --> L3
    L3 --> L4["L4: 04-FIX-UAT<br/>04_UAT_LOG.md · fix/..."]
    L4 --> L5["L5: 05-PROD + Sentinel<br/>Zero-Blueprint · Patch-Overlay · OWNER GO"]
    HUB["irfan.palalloi.web.id<br/>Ed25519 Hub (Lease + Agent Pass)"] -.->|Signed Lease / X-PiGO-Agent-Token| L5
```

| Mode | Jumlah Lane | Daftar Chat Standar | Cocok Untuk |
|---|---|---|---|
| **Full Mode** | 6 lane | `00-HUB`, `01-RANCANGAN`, `02-SPEC-DIAGRAM`, `03-DEV`, `04-FIX-UAT`, `05-PROD` | Proyek menengah–besar, multi-tim, staging & produksi aktif |
| **Lean Mode** | 3 lane | `01-SPEC` (L1+L2), `02-DEV-FIX` (L3+L4), `03-PROD` (L5) | Proyek kecil, prototipe cepat, atau riset eksploratif |

---

## Audit 5 Referensi Baru & Kebijakan `#antigravity-skills` (2 Januari 2027)

| Referensi / Repo | Keputusan | Ringkasan Alasan |
|---|---|---|
| `rahuljoshua77/tameng` (176★, Apache-2.0, Go) | **Adaptasi konsep / opsional infra VPS** | SIEM + WAF gateway 1 binary Go dengan aturan Sigma & *auto-expiring blocks* (aktif 2 Jan 2027). Konsep *auto-expiring block* diadopsi ke `proteksi-rilis-sentinel.md`; binary opsional di VPS produksi |
| `pingdotgg/t3code` (120,7k★, MIT, TS) | **Adaptasi konsep / opsional eksternal** | Control plane mobile/web untuk Claude Code/Codex + Git worktree (aktif 2 Jan 2027). Di Antigravity sudah tercakup native oleh AGY Android Remote Control + `self workspace: "share"` |
| `KnowifyLab/Understand-Anything` (98,7k★, MIT, TS) | **Tolak pasang rutin / opsional offline** | *Knowledge graph* codebase (aktif 27 Des 2026); berat token bila rutin & fitur Cloud berisiko ekspos kode privat. Pakai `docs/03_DIAGRAMS.md` + `research`, atau offline khusus legacy besar |
| `Harrypatria/senior-fde` (220★, MIT, Py) | **Adaptasi** (aktif) | Rantai keterlacakan `REQ→Diagram→TASK→PR→TC` sudah tertanam di v16.0+ tanpa menjalankan `npx senior-fde` |
| `FarhanMuhammadS/kumpulan-template-prd` (20★) | **Tolak** (audit ulang) | Ditemukan publik lewat GitHub API (1 `README.md` tautan FigJam/Notion/Docs), tetapi **tanpa LICENSE**; diganti `docs/02_PRD_SRS.md` lokal |
| Bundel `#antigravity-skills` (400+ repo) | **Tolak pasang massal** | Merusak *Prompt Cache Stability* & menambah risiko *supply-chain prompt injection* |

---

## Protokol Identitas Wajib (Header & Footer Stamp)

**Pembuka Respons (Baris Pertama):**
> 🛡️ **PiGO Framework v17.1** *(Berlaku: 2 Januari 2027)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0

**Penutup Respons (Baris Terakhir):**
```markdown
---
⚡ **PiGO v17.1 Active** *(Eff: 2 Jan 2027)* · **Verifikasi:** `<Lolos / Sebagian / Belum / N/A>` · **Wadah:** `<Nama Proyek / Global>` · **Status:** `<Selesai / In-Progress / Menunggu Keputusan>`
```

---

## Pintasan Perintah PiGO (PiGO Shortcuts v17.1)

| Perintah | Deskripsi Tindakan Otonom Agen |
|---|---|
| `pigo new-project <nama> [lean\|full]` | Otomatis buat repo GitHub **`private`** (`scripts/init_project_repo.ps1`/`.sh` + `.gitignore` + *Secret Guard*) & lane SDLC |
| `pigo init-lanes [full\|lean]` | Buat ruang chat lane idempotent via `scripts/init_sdlc_lanes.ps1` (`ConversationService` lokal + fallback kartu) |
| `pigo cascade [spec\|dev]` | Sinkron otomatis lintas lane via `.agents/lane_state.json` & `cascade_lane.{ps1,sh}` (`01-SPEC → 02-DEV-FIX → 03-PROD`; stop di `OWNER GO`) |
| `pigo spec [topik]` | Susun `docs/01_RANCANGAN_ADR.md`, `02_PRD_SRS.md` (`REQ-xxx`), & `03_DIAGRAMS.md` (Mermaid) sebelum coding MVP |
| `pigo sentinel [audit\|spec]` | Audit *Zero-Blueprint Leakage*, anti-bot/AI-crawler, & susun kontrak *Signed License Lease* / *Agent Pass Token* (`irfan.palalloi.web.id`). Starter proyek baru & auto-sync: [`docs/SENTINEL_PROJECT_STARTER.md`](docs/SENTINEL_PROJECT_STARTER.md) · [`sentinel-contract.json`](sentinel-contract.json) |
| `pigo run [tugas]` | **Default Autopilot (`/goal pigo run`):** eksekusi beruntun seluruh `TASK-xxx` `[ ]` di lane aktif (checkpoint tiap 2–3 task; stop hanya di *Hard Boundary*/error `>2×`) |
| `pigo step [TASK-xxx]` | **Opsi Per-Task:** kerjakan tepat **1 task**, verifikasi, update `STATUS.md` & `task.md`, lalu berhenti untuk tinjauan |
| `pigo ui [halaman]` | Bangun/poles antarmuka berstandar `DESIGN.md` & 10 aturan deterministik *Anti-UI-Slop* + verifikasi visual |
| `pigo android [tugas]` | Buat/uji aplikasi Android via `android-cli`, render `@Preview` Compose, & inspeksi layar Device Hub |
| `pigo fix [isu]` | Diagnosis akar error, catat `TC-xxx` di `docs/04_UAT_LOG.md` (`BLOCKED` bila peran uji belum ada), & uji ulang |
| `pigo riset [jenis/topik]` | Telaah pustaka (**01–11 Jenis Review**), *budgeted* `run_workflow`, & *Claim–Evidence Matrix* PRF |
| `pigo kajian [topik]` | Buat/kerjakan **PAKET KAJIAN** sesuai PICO v4.3 + baris `Log PICO` untuk *PICO Monitor* |
| `pigo test` / `pigo preflight` | `test`: uji CLI `0 gagal` · `preflight`: nol sandi demo, *Zero-Blueprint*, blokir Apache+Nginx+LiteSpeed, PII Redaction |
| `pigo deploy` / `pigo pack` | `deploy`: **Patch-Overlay** (`check→apply→verify→rollback`, `SHA256SUMS`, non-root `umask 077`) · `pack`: ZIP bersih |
| `pigo audit` / `pigo sync` | `audit`: kerentanan kode/LLM/Sentinel/MCP · `sync`: Kartu Serah Terima 5-field tanpa ZIP baru |

---

## Riwayat Evolusi

| Versi | Highlight Utama | Tanggal Berlaku |
|---|---|---|
| v1.0 - v10.0 | Fondasi OWASP, Clean MVC, Autonomous Goal-Pursuing & Zero-Friction PiGO | Jul - Sep 2026 |
| v11.0 - v13.4 | Resilience Engine, Multi-Tier Collaboration, Fail-Closed CI & PIOM DSOM-009 | Okt - 1 Nov 2026 |
| v14.0 - v14.2 | Jembatan PICO v4.3, Header/Footer Stamp, Apache+Nginx UU PDP, Trio Gemini 4 & PRF 11-Review | 20 Nov - 6 Des 2026 |
| v15.0 | Kuartet Gemini 4 + `Gemini Helium`, AGY Android Ready, `DESIGN.md` Anti-Slop, `PIIRedactor` & Workspace Trust | 23 Des 2026 |
| v16.0 | Multi-Lane SDLC (6/3 lane + `ConversationService`), *Spec-Before-Code* (`docs/01–05`), Kartu 5-Field & *Patch-Overlay* | 30 Des 2026 |
| **v17.1** | **Continuous Lane Autopilot (Zero Stop-Per-Task), Auto-Cascade Multi-Lane (`.agents/lane_state.json` + `pigo cascade` + `/swarm`, anti-loop & `OWNER GO` di `03-PROD`)** | **2 Jan 2027** |
| v17.0 | Zero-Admin-Friction, PiGO Sentinel (`irfan.palalloi.web.id` Ed25519), *Zero-Blueprint Leakage*, Pure Plugin, Auto-Private Repo & AGY CLI v1.6.7 | 2 Jan 2027 |

---

## Verifikasi Integritas Arsip Rilis

| Rilis | Berkas Arsip | Hash SHA256 |
|---|---|---|
| **v17.1** | `model_kerja_v17.1_autopilot_cascade.zip` | `4F5DA79294F9DD0405EBB54459E8CD109CB465ADB170A700C639D447D15352A6` |
| v17.0 | `model_kerja_v17.0_zero_friction_sentinel.zip` | `9195C610E3594E18703DDBAA091D39FA36F0257612AE73AE5EEA4EB9057632B6` |
| v16.0 | `model_kerja_v16.0_multilane_sdlc.zip` | `446B12A6A60BD1A2A6880D159D7D41B15981CC4B9C3A3256922F61597D457F30` |
| v15.0 | `model_kerja_v15.0_helium_android_designmd.zip` | `A73C8BC3E146830277B72EE4AD8F4058A1F1B421425BA3D5B249951C6EF7F0E3` |
| v14.2 | `model_kerja_v14.2_gemini4_trio_pico43.zip` | `C2FA9C5958BDFBBF058076E37C33E55A1AE58AA2E4AA8E9E82BD0ECC16FF3AFC` |
| v14.1 | `model_kerja_v14.1_carbon_orchestrator_prf.zip` | `6433AB47AD6E6D385A28B3B5B7180182FB7CB28B896D84B73093DFC341B649D9` |

---
*Dikelola dan dikembangkan oleh [@ipalalloi](https://github.com/ipalalloi)*
