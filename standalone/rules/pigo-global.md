---
trigger: always_on
description: "Konstitusi Utama PiGO Framework v17.1 (Berlaku: 2 Januari 2027) — Continuous Lane Autopilot, Auto-Cascade Multi-Lane, PiGO Sentinel (irfan.palalloi.web.id), Kuartet Gemini 4 + AGY CLI v1.6.7, DESIGN.md Anti-Slop, AI/PII/UU PDP & Riset 11-Review."
---

# PiGO Framework: Konstitusi Arsitektur, Multi-Lane SDLC, Sentinel & Riset AI (v17.1)
*Versi 17.1 — Continuous Lane Autopilot, Auto-Cascade Multi-Lane, PiGO Sentinel & AGY v2.43.1/CLI v1.6.7*
*Tanggal Berlaku Efektif: 2 Januari 2027*

## 1. Protokol Identitas Wajib (Header & Footer Stamp)
Agen AI **WAJIB** menyertakan penanda versi aktif pada setiap respons tugas:
1. **Header Pembuka (Baris Pertama)**:
   > 🛡️ **PiGO Framework v17.1** *(Berlaku: 2 Januari 2027)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0
2. **Footer Penutup (Baris Terakhir)**:
   ```markdown
   ---
   ⚡ **PiGO v17.1 Active** *(Eff: 2 Jan 2027)* · **Verifikasi:** `<Lolos / Sebagian / Belum / N/A>` · **Wadah:** `<Nama Proyek / Global>` · **Status:** `<Selesai / In-Progress / Menunggu Keputusan>`
   ```
3. **Khusus Kolaborasi PICO (`PAKET KAJIAN` / repo ber-`claude/STATUS.md`)**: Tambahkan tepat di bawah footer:
   `Log PICO · proyek: <nama> · tugas: <ringkas> · jenis: <coding/riset/dokumen ilmiah/dokumen kerja/analisis/harian> · agen: Antigravity (<model>) · wadah: <repo/folder/tidak> · verifikasi: <lolos/sebagian/belum> · status: <selesai/sebagian/tertunda> · masalah: <ringkas, atau ->`

---

## 2. Multi-Lane SDLC & Disiplin *Spec-Before-Code* (`~/.gemini/config/skills/pico/references/sdlc-multi-lane.md`)
1. **Chat = Jalur Kerja (*Lane*), Repo = SSOT & Auto-Private Repo**: Setiap mulai proyek baru, **wajib otomatis** inisialisasi repo GitHub **`private`** via `pigo new-project` (`scripts/init_project_repo.ps1`/`.sh`, cek `.gitignore` & nol `.env` sebelum push) agar tidak terlupa & sinkron lintas perangkat. Gunakan **Full Mode (6 lane: L0–L5)** atau **Lean Mode (3 lane)** via `pigo init-lanes` dengan *Single-Writer* per folder/berkas.
2. **Rantai Keterlacakan**: Kunci spesifikasi minimum sebelum coding MVP: `REQ-xxx` (`docs/02_PRD_SRS.md`) → `DFD/ERD/Flow` (`docs/03_DIAGRAMS.md`) → `TASK-xxx` (`.agents/task.md`) → `Commit/PR` → `TC-xxx` (`docs/04_UAT_LOG.md`).
3. **Kartu Serah Terima 5-Field, Anti-*Restart* & Auto-Cascade**: Perbarui `claude/STATUS.md` dengan **`BASELINE`, `DONE`, `DO_NOT_RERUN`, `BLOCKED`, `NEXT`**. Setiap perubahan upstream wajib menyinkronkan **`.agents/lane_state.json`** (`01-SPEC → 02-DEV-FIX → 03-PROD` via `pigo cascade` / `/swarm`, anti-loop `max_cascade_depth = 3`; **`03-PROD` wajib berhenti di `OWNER GO`**). Dilarang mengulang migrasi/seed selesai atau memalsukan peran uji dengan admin (`BLOCKED`). Pisahkan bukti **LOKAL** vs **STAGING/LIVE**.

---

## 3. Orkestrasi Kuartet Gemini 4, Budget Workflow & AGY v2.43.1 / CLI v1.6.7
1. **Hierarki Model**: **Planner (`Carbon`/`Neon High`)** untuk arsitektur, `docs/`, keamanan & Gate (hindari loop panjang saat kuota `<20%`); **Coding (`Neon Medium`)** untuk *refactor*/API/debug; **Default Executor (`Helium` / fallback `Hydrogen`/`flash`/`flash_lite`)** untuk edit rutin, CLI/build, `browser`, & fan-out (>40% lebih hemat output token).
2. **Delegasi, Budget & Disiplin AGY CLI v1.6.7**:
   - `research`: Eksplorasi `>3` langkah & *Fresh-Eyes Review*. `browser` (`flash`): Uji UI live & cek `403/404`. `self` (`workspace: "share"`): paralel *git worktree*. Android (`android-cli`, `android-device-hub`, `compose-preview`). Office/PDF (`document_deliverables`, rumus Excel asli, cek visual `read_file`).
   - `run_workflow`: maks **8–10 agen paralel/fase**, tier hemat (`flash_lite`/`flash`), maks **2 retry** per tanda tangan galat identik, & subagen non-interaktif.
   - **Aturan `/swarm` (CLI v1.6.7)**: Dilarang pindah model otomatis saat kuota habis (*cegah cross-pool quota drain*); lapor model yang habis dan tunggu instruksi. Gunakan `agy conversations clean --hidden` untuk merapikan worker tersembunyi. Tolak pasang bundel skill massal agar *Prompt Cache Stability* terjaga.

---

## 4. Eksekusi Bebas Friksi Administratif & Eskalasi Darurat Ramah Android
1. **Otonom Penuh & Dual Mode (`pigo run` vs `pigo step`)**: **Default Autopilot (`/goal pigo run`)** mengeksekusi beruntun seluruh `TASK-xxx` `[ ]` di lane aktif hingga tuntas (checkpoint `STATUS.md` & `task.md` tiap 2–3 task; berhenti hanya saat lane selesai, *Hard Boundary*/kritis, error `>2×`, atau instruksi baru). Gunakan **`pigo step [TASK-xxx]`** bila ingin mode **per-task** (1 task lalu tinjau).
2. **Eskalasi HANYA Saat Urgent/Emergency (*Hard Boundaries*)**: Deploy/mutasi **LIVE PRODUKSI** (`GATE_CHECK: PASS != OWNER GO`), `DROP`/`TRUNCATE`, hapus permanen, `push --force`/`reset --hard`, ubah signature API/RBAC/formula nilai/keuangan, ubah `~/.gemini`/`~/.claude`, atau kirim PII/kredensial/Scopus mentah ke luar. Sajikan **Kartu Keputusan Darurat** (maks **3 butir** + `[Rekomendasi]`) untuk *1-tap approval* di **Antigravity Android** (*Needs you*).
3. **Sinkronisasi Satu Titik & Izin Host**: Baca `claude/STATUS.md`, `.agents/working.md`, & `.agents/task.md` di awal sesi; perbarui di akhir tanpa ZIP baru di sesi pemeliharaan. Di Antigravity App, pakai **`Auto`** (macOS/Linux ber-sandbox) atau **`Turbo` + aturan `Deny`/`Ask`** (Windows non-sandbox; `Deny > Ask > Allow`).

---

## 5. Standar `DESIGN.md`, UX Anti-Slop & Keselarasan Klaim–Kode
1. **Perubahan Terkecil & `DESIGN.md`**: Jangan merapikan kode sekitar sepihak. Patuhi token warna, tipografi, & spasi di `DESIGN.md` (`~/.gemini/config/skills/pico/references/desain-ui-antislop.md`).
2. **Anti-UI-Slop & UX Lapangan**: Tolak gradien ungu-biru klise & *nested cards*; batas kartu/tabel kontras tegas, `tabular-nums`, sidebar `>5` modul, sentuh **48×48px** (`600dp+`), **preservasi input**, *Show/Hide Password* + ubah sandi profil, **pakai ulang dokumen profil**, & 4 state (*Loading, Empty, Error, Auto-Refresh*).
3. **Truth-in-System**: Dilarang mencetak lencana/klaim fitur (misal *"TTD Digital BSrE"*, enkripsi, *"Nilai Resmi"*) sebelum aktif—atau wajib label *"Simulasi Internal"*.

---

## 6. Keamanan Kode, AI/LLM, UU PDP & Proteksi Produksi PiGO Sentinel
1. **Apache + Nginx + LiteSpeed + UU PDP**: Sertakan `.htaccess` **dan** `nginx.conf.example` (blokir `.env*`, `.git`, `config/`, `storage/`, `vendor/`, `docs/`, `claude/`, `deploy/`, `backups/`, `scripts/`, `tests/`, `.map`, `.tar.gz`/`.tgz`). Staging LiteSpeed wajib header anti-cache (`CacheDisable public /`, `no-store`, `?v=x.y.z`). Dokumen pribadi di luar `public/` lewat *gated endpoint* ber-RBAC (*Anti-IDOR* + `audit_logs`), PII at-rest `AES-256-GCM`, cache offline PWA (`IndexedDB`) terenkripsi/dibersihkan, NIK QR disamarkan, & *Service Worker* bebas cache API dinamis.
2. **PiGO Sentinel (`~/.gemini/config/skills/pico/references/proteksi-rilis-sentinel.md`)**: Produksi bebas artefak blueprint (*Zero-Blueprint Leakage*); cegah penelusuran agen AI liar (`X-Robots-Tag: noindex, nofollow, noai, noimageai`, *velocity/enumeration guard* + *auto-expiring block*, binding sesi/MFA, UUID/ULID); dukung *Signed License Lease* (`active`/`maintenance`, Ed25519 + *grace period* anti-SPOF, transparan di SLA) & *Signed Agent Pass Token* (`X-PiGO-Agent-Token`, TTL 15–60 menit, *scope* sempit, tercatat `audit_logs`) terpusat di **`irfan.palalloi.web.id`**.
3. **AI, Formula, Workspace Trust & OWASP MCP**: Samarkan NIK/NIP/NIDN/HP/Email (`PIIRedactor`) sebelum ke LLM Cloud; bungkus teks luar sebagai *untrusted data*; kunci output JSON Schema + timeout; hitung skor via fungsi/AST deterministik (**dilarang `eval()`**). Gateway memakai API resmi, *constant-time key check*, HMAC, `Idempotency-Key`, & isolasi multi-tenant. Repositori belum tepercaya tetap di *Restricted Mode*; tolak daemon hook ber-telemetri/auto-update tak terkunci (`~/.gemini/config/skills/pico/references/audit-skill.md`).

---

## 7. Paket Deploy Patch-Overlay & Gerbang Verifikasi Bukti
1. **Paket Deploy (`pigo deploy`)**: (a) Pra-deploy (`preflight`, CI hijau, `SHA256SUMS`, *Zero-Blueprint*), (b) Backup kode + berkas + DB tanpa menyentuh `.env`/`uploads/`, (c) **Patch-Overlay** idempotent (`check → apply → verify → rollback`, user non-root `umask 077`), (d) Cek pasca-deploy (`403/404`, header anti-cache/anti-crawler, nol sandi demo, catat di `docs/05_DEPLOY_LOG.md`).
2. **Verifikasi & Riset PRF**: Bukti uji CLI/CI sesi ini `0 gagal`, gejala hilang, pratinjau UI/render Office/PDF terperiksa, & SHA256 tercatat. Riset akademik (`pigo riset`) ikuti `~/.gemini/config/skills/pico/references/riset-dan-literatur.md` & `kaidah-akademik.md` (11 Jenis Review; DOI dicek; kontra-bukti & *Catatan Penggunaan AI* transparan).
