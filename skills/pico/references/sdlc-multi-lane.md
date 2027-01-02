# Arsitektur Multi-Lane SDLC & Sinkronisasi Lintas-Chat (`PiGO v16.0`)

Panduan rujukan *on-demand* untuk menjalankan proyek pengembangan perangkat lunak secara **simultan, paralel, bertahap, dan tersinkron** menggunakan banyak ruang chat di Google Antigravity tanpa kehilangan konteks, tanpa tabrakan berkas, dan tanpa rantai ZIP manual yang rawan membingungkan.

---

## 0. Auto-Private GitHub Repo Wajib (`pigo new-project`)
Sebelum membuat lane atau menulis kode proyek baru, pastikan proyek **tidak tertinggal lokal tanpa Git**:
- Jalankan **`pigo new-project <nama> [lean|full]`** (`scripts/init_project_repo.ps1` di Windows atau `scripts/init_project_repo.sh` di macOS/Linux/WSL).
- Skrip otomatis memastikan `.gitignore` aman, memeriksa nol berkas `.env` ter-stage (*fail-closed Secret Guard*), menjalankan `git init -b main`, membuat repo GitHub berstatus **`--private`** via `gh repo create` (idempotent + tautan 1-klik fallback `?visibility=private`), lalu menyiapkan lane `lean`/`full`.

---

## 1. Prinsip Emas: Chat = Jalur Kerja (*Lane*), Repo = Sumber Kebenaran (*SSOT*)
- **Riwayat chat bukan penyimpanan resmi.** Percakapan sengaja dipisah per area agar konteks tetap ramping, murah token, dan bebas halusinasi.
- **Sumber kebenaran tunggal (*Single Source of Truth*):** seluruh keputusan, spesifikasi, diagram, status, dan bukti uji disimpan di repositori (`claude/STATUS.md`, `.agents/task.md`, `DESIGN.md`, dan folder `docs/`).
- **Aturan Satu Penulis (*Single-Writer Ownership*):** setiap jalur chat memiliki folder/berkas miliknya sendiri sehingga beberapa chat dapat dijalankan **bersamaan (paralel)** tanpa saling menimpa.
- **Rantai Keterlacakan (*Traceability Gate* — adaptasi `Harrypatria/senior-fde`):** dilarang menulis kode MVP sebelum spesifikasi minimum dikunci:
  `REQ-xxx` (`02_PRD_SRS.md`) $\rightarrow$ `DFD/ERD/Flow` (`03_DIAGRAMS.md`) $\rightarrow$ `TASK-xxx` (`.agents/task.md`) $\rightarrow$ `Commit/PR` $\rightarrow$ `TC-xxx` (`04_UAT_LOG.md`).

---

## 2. Dua Mode Fleksibel (Pilih Sesuai Skala Proyek)

### A. Full Mode — 6 Jalur Chat (Proyek Menengah–Besar / Multi-Tim / Staging–Prod)
| Lane | Nama/Tag Chat Standar | Berkas Milik (*Single-Writer*) | Model Ideal | Sifat Alur |
|---|---|---|---|---|
| **L0** | `[PROJ] 00-HUB` | `claude/STATUS.md`, `.agents/task.md`, `AGENTS.md` | `Carbon` / `Neon` | Koordinator status & keputusan |
| **L1** | `[PROJ] 01-RANCANGAN` | `docs/01_RANCANGAN_ADR.md`, `DESIGN.md` | `Carbon (High)` | Awal + revisi arsitektur |
| **L2** | `[PROJ] 02-SPEC-DIAGRAM` | `docs/02_PRD_SRS.md`, `docs/03_DIAGRAMS.md` (DFD, Flowchart, ERD, Sequence, State) | `Neon (High)` / `Carbon` | **Paralel** dengan L1 |
| **L3** | `[PROJ] 03-DEV` | `src/`, `app/`, `tests/` *(branch `feat/...`)* | `Orchestrator (Neon → Helium)` | Bertahap / paralel via `workspace: "share"` |
| **L4** | `[PROJ] 04-FIX-UAT` | `docs/04_UAT_LOG.md` & bugfix *(branch `fix/...`)* | `Neon (Medium)` + `Helium` + `browser` | **Paralel/iteratif** pasca-fitur |
| **L5** | `[PROJ] 05-PROD` | `deploy/`, `RELEASE_MANIFEST.md`, `docs/05_DEPLOY_LOG.md` | `Neon` + `Helium` | Akhir / Gate Rilis (`OWNER GO`) |

### B. Lean Mode — 3 Jalur Chat (Proyek Kecil / Prototipe Cepat)
- **`[PROJ] 01-SPEC`**: gabungan L1 + L2 (`01_RANCANGAN_ADR.md`, `02_PRD_SRS.md`, `03_DIAGRAMS.md`, `DESIGN.md`).
- **`[PROJ] 02-DEV-FIX`**: gabungan L3 + L4 (implementasi, uji, bugfix, & UAT).
- **`[PROJ] 03-PROD`**: L5 (`preflight`, patch overlay, rollback, & deploy).

---

## 3. Protokol Sinkronisasi & *Continuation Discipline* (Bebas *Restart* Liar)
Diadaptasi dari pola lapangan `GEOMARKET-003` & `PAL1-PORTAL-005`:
1. **Awali Setiap Sesi Lane:** baca `claude/STATUS.md`, `.agents/task.md`, dan dokumen *upstream* milik lane sebelumnya. Dilarang memulai ulang (*restart*) instalasi, migrasi, atau seed yang sudah tercatat selesai.
2. **Kartu Serah Terima (*Lane Handoff Card*):** di akhir giliran besar, perbarui bagian terkait di `claude/STATUS.md` dengan 5 field ringkas (pengganti daemon memori pihak ketiga seperti `claude-mem`):
   - `BASELINE`: tag/commit/SHA256 rilis aktif.
   - `DONE`: butir `REQ/TASK/TC` yang selesai + bukti uji sesi ini.
   - `DO_NOT_RERUN`: migrasi/seed/skrip yang **harus dilewati**.
   - `BLOCKED`: kendala eksternal (misal akun peran belum tersedia — **dilarang** dipalsukan memakai akun admin).
   - `NEXT`: satu langkah terukur untuk lane berikutnya.
3. **Pemisahan Bukti Lokal vs Live:** jangan mencampur hasil pengujian simulasi/mock lokal dengan hasil observasi server/VPS live.
4. **Rilis Berbasis *Patch-Overlay* (`check → apply → verify → rollback`):** untuk pembaruan server staging/produksi aktif, utamakan paket patch inkremental ber-`SHA256SUMS`, dijalankan sebagai user non-root (`umask 077`), memblokir apply jika checksum target berbeda, dan menyimpan cadangan berkas lama untuk rollback instan.

### 3B. Continuous Lane Autopilot (Default: `/goal pigo run`) vs Opsi Per-Task (`pigo step`) *(v17.1)*
- **Mode Default — Autopilot Borongan (`/goal pigo run`):** awalan `/goal` mengunci loop di level engine Antigravity sehingga agen mengeksekusi **seluruh `TASK-xxx` berstatus `[ ]`** milik lane aktif secara beruntun hingga `LANE_COMPLETE` (checkpoint `claude/STATUS.md` & `.agents/task.md` tiap **2–3 task**). Berhenti **HANYA** saat lane selesai, menyentuh *Hard Boundary*/urgent/kritis, error berulang `>2×` identik, atau ada instruksi baru pengguna.
- **Mode Opsi — Per-Task (`pigo step [TASK-xxx]`):** mengerjakan **tepat 1 task**, memverifikasi, memperbarui `STATUS.md` & `task.md`, lalu berhenti untuk tinjauan pengguna. Pada `cascade_lane`, aktifkan dengan flag **`-StepMode`** (PS1) / **`--step`** (SH).

---

## 4. Otomasi Pembuatan Lane via `ConversationService` (`pigo init-lanes`)
Antigravity desktop menyediakan `ConversationService` lokal (skill bawaan `conversations`). Skrip **`scripts/init_sdlc_lanes.ps1`** di template proyek:
1. Membaca `ANTIGRAVITY_LS_ADDRESS`, `ANTIGRAVITY_CSRF_TOKEN`, dan `ANTIGRAVITY_PROJECT_ID` dari environment (tanpa kredensial hardcoded).
2. Memanggil `ListConversations` agar **idempotent** (tidak membuat duplikat lane yang sudah ada).
3. Membuat chat kosong/tertag untuk mode `full` (6 lane) atau `lean` (3 lane) dengan judul standar `[PROJ] 00-HUB`, `[PROJ] 01-RANCANGAN`, dst., dan tag `["pigo-sdlc", "<slug-proyek>"]`.
4. Bila dijalankan di luar Antigravity desktop (misal sandbox memblokir loopback atau lewat web/mobile), skrip menampilkan **daftar kartu pembuka chat** siap salin tanpa gagal diam-diam.

### 4B. Auto-Cascade Sinkronisasi Lintas Lane (`01-SPEC → 02-DEV-FIX → 03-PROD`) *(BARU v17.1)*
Karena Antigravity `ConversationService` belum menyediakan *SendMessage* ke chat lama, sinkronisasi otomatis antar lane ditangani oleh **3 mode resmi** berbasis SSOT **`.agents/lane_state.json`** (`spec_rev`, `dev_rev`, `prod_rev`, `dev_synced_spec_rev`, `prod_synced_dev_rev`, `cascade_depth`, `max_cascade_depth = 3`):

1. **Mode 1 — *Auto-Spawn Cascade* (`pigo cascade [spec|dev]` / `scripts/cascade_lane.ps1`/`.sh`):** saat `01-SPEC` atau `02-DEV-FIX` tuntas, skrip menaikkan revisi di `.agents/lane_state.json` dan memanggil `ConversationService/CreateConversation` ber-`prompt` autopilot untuk `[PROJ] 02-DEV-FIX · Sync r<N>` atau `[PROJ] 03-PROD · Sync r<N>`.
2. **Mode 2 — *Native `/swarm` Shared Board* (Real-Time, 1 Proyek):** bila ingin lane `@spec`, `@dev`, dan `@prod` saling membangunkan langsung di satu papan bersama tanpa membuka chat baru (*idle worker = 0 token*).
3. **Mode 3 — *Pull-on-Open Auto-Sync* (Chat Lama):** saat chat lane lama dibuka dan diberi `lanjut`/`pigo run`, agen otomatis mengecek `.agents/lane_state.json`; bila `spec_rev > dev_synced_spec_rev` atau `dev_rev > prod_synced_dev_rev`, agen menyinkronkan delta terlebih dahulu sebelum menjalankan seluruh `TASK-xxx` terdampak.

> **Penjaga Keamanan Wajib:** `max_cascade_depth = 3` mencegah *infinite loop* otomatis antar lane, dan **`03-PROD` WAJIB berhenti di Gate `OWNER GO`** (dilarang *auto-deploy* atau mutasi server live tanpa izin eksplisit pemilik).

---

## 5. Anggaran & Keamanan Workflow Otomatis (AGY v2.43+)
Saat menjalankan `run_workflow` paralel lintas berkas atau ekstraksi PDF:
- Tetapkan batas eksplisit **jumlah agen** (maks 8–10 paralel per fase), **tier model hemat** (`flash_lite`/`flash`/`Helium` untuk fan-out), dan **timeout/batas percobaan** (maks 2 percobaan per tanda tangan galat identik).
- Semua subagen dan background worker berjalan **non-interaktif** secara bawaan — tidak ada popup yang menghentikan pipeline di tengah jalan.
