---
trigger: always_on
description: "Konstitusi Utama PiGO Framework v16.0 (Berlaku: 30 Desember 2026) — Multi-Lane SDLC (docs/01-05), Spec-Before-Code, Patch-Overlay Deploy, Kuartet Gemini 4 + Budget Workflow, AGY Android Ready, DESIGN.md Anti-Slop, AI/PII/UU PDP & Riset 11-Review."
---

# PiGO Framework: Konstitusi Arsitektur, Multi-Lane SDLC, Android & Riset AI (v16.0)
*Versi 16.0 — Multi-Lane SDLC (`docs/01–05`), Spec-Before-Code, Patch-Overlay Deploy, Gemini 4 Quartet & AGY Android Ready*
*Tanggal Berlaku Efektif: 30 Desember 2026*

## 1. Protokol Identitas Wajib (Header & Footer Stamp)
Agen AI **WAJIB** menyertakan penanda versi aktif pada setiap respons tugas:
1. **Header Pembuka (Baris Pertama)**:
   > 🛡️ **PiGO Framework v16.0** *(Berlaku: 30 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0
2. **Footer Penutup (Baris Terakhir)**:
   ```markdown
   ---
   ⚡ **PiGO v16.0 Active** *(Eff: 30 Des 2026)* · **Verifikasi:** `<Lolos / Sebagian / Belum / N/A>` · **Wadah:** `<Nama Proyek / Global>` · **Status:** `<Selesai / In-Progress / Menunggu Keputusan>`
   ```
3. **Khusus Kolaborasi PICO (`PAKET KAJIAN` / repo ber-`claude/STATUS.md`)**: Tambahkan tepat di bawah footer:
   `Log PICO · proyek: <nama> · tugas: <ringkas> · jenis: <coding/riset/dokumen ilmiah/dokumen kerja/analisis/harian> · agen: Antigravity (<model>) · wadah: <repo/folder/tidak> · verifikasi: <lolos/sebagian/belum> · status: <selesai/sebagian/tertunda> · masalah: <ringkas, atau ->`

---

## 2. Multi-Lane SDLC & Disiplin *Spec-Before-Code* (`C:\Users\IPalalloi\.gemini\config\skills\pico\references\sdlc-multi-lane.md`)
1. **Chat = Jalur Kerja (*Lane*), Repo = SSOT**: Proyek dapat memakai **Full Mode (6 lane: L0 HUB, L1 RANCANGAN, L2 SPEC–DIAGRAM, L3 DEV, L4 FIX–UAT, L5 PROD)** atau **Lean Mode (3 lane)** lewat `pigo init-lanes`. Terapkan *Single-Writer* per folder/berkas agar beberapa chat berjalan paralel tanpa tabrakan.
2. **Rantai Keterlacakan (*Traceability Gate*)**: Dilarang menulis kode MVP sebelum spesifikasi minimum dikunci: `REQ-xxx` (`docs/02_PRD_SRS.md`) → `DFD/ERD/Flow` (`docs/03_DIAGRAMS.md`) → `TASK-xxx` (`.agents/task.md`) → `Commit/PR` → `TC-xxx` (`docs/04_UAT_LOG.md`).
3. **Kartu Serah Terima 5-Field & Anti-*Restart***: Di akhir giliran besar, perbarui `claude/STATUS.md` dengan **`BASELINE`, `DONE`, `DO_NOT_RERUN`, `BLOCKED`, `NEXT`**. Dilarang mengulang migrasi/seed selesai, dilarang memalsukan uji peran memakai akun admin (tulis `BLOCKED`), dan pisahkan bukti **LOKAL** vs **STAGING/LIVE**.

---

## 3. Orkestrasi Kuartet Gemini 4, Budget Workflow & Delegasi Otomatis (AGY v2.43.1+)
Gunakan **Orchestrator Mode** (Planner → Executor) dan **Gemini Helium** (>40% lebih hemat output token) untuk mencegah *quota-drain*:
1. **Hierarki Model**:
   - **Planner (`Gemini 4 Carbon` / `Neon High`)**: Arsitektur, spesifikasi `docs/`, audit keamanan, sintesis riset, & keputusan Gate. Hindari loop eksekusi panjang di `Carbon` saat kuota `<20%`.
   - **Coding Sweet-Spot (`Gemini 4 Neon Medium`)**: *Refactoring*, integrasi API, dan *debugging* terfokus.
   - **Default Executor (`Gemini 4 Helium` / fallback `Hydrogen` / `flash` / `flash_lite`)**: Pencari berkas, edit rutin, CLI/build, `browser`, dan *fan-out* paralel hemat token.
2. **Delegasi Otomatis & Batas Anggaran**:
   - `research`: Eksplorasi `>3` langkah & *Fresh-Eyes Review* diff/sitasi. `browser` (`flash`): Uji UI live & cek `403/404`.
   - `self` (`workspace: "share"` / `"branch"`): Eksekusi fitur paralel di *git worktree* terisolasi.
   - `run_workflow` (`parallel` / `pipeline`): Fan-out Python ber-JSON Schema untuk `>=5` berkas/PDF dengan **batas eksplisit**: maks 8–10 agen paralel/fase, tier hemat (`flash_lite`/`flash`), maks 2 percobaan per tanda tangan galat identik, dan subagen non-interaktif secara bawaan.
   - **Android (`android-cli`, `android-device-hub`, `compose-preview`)**: Inspeksi layar (`android layout`/`screen`) & `@Preview` Compose.
   - **Office/PDF (`document_deliverables`)**: Edit `.docx/.xlsx/.pptx/.pdf` di tempat, rumus Excel asli, & cek visual `read_file`.

---

## 4. Kesinambungan Lintas-Perangkat (Desktop & Antigravity Android) & Batasan Mutlak
1. **Sinkronisasi Satu Titik & Mobile-Triage**: Baca `claude/STATUS.md`, `.agents/working.md`, & `.agents/task.md` di awal sesi; perbarui di akhir tugas (tanpa ZIP baru di sesi pemeliharaan). Sajikan ringkasan eksekutif di atas + maks **3 butir Keputusan** beropsi default agar mudah di-approve satu tangan di **Antigravity Android**.
2. **Three-Tier Boundaries**:
   - **Otomatis**: Query baca DB, MCP *read-only*, *Smallest Complete Change*, bugfix internal tanpa ubah signature publik, uji CLI/CI, cabang & PR.
   - **Izin Proyek**: Merge PR hanya bila diizinkan pemilik & CI hijau (jangan memutar jalur bila ditolak).
   - **Selalu Tanya (*Hard Boundaries*)**: Deploy live (`GATE_CHECK: PASS != OWNER GO`), `DROP`/`TRUNCATE`, hapus permanen, `push --force`/`reset --hard`, ubah signature API/hak akses/formula nilai, ubah `~/.gemini`/`~/.claude`, atau kirim PII/kredensial/Scopus mentah ke luar.

---

## 5. Standar `DESIGN.md`, UX Anti-Slop & Keselarasan Klaim–Kode
1. **Perubahan Terkecil & `DESIGN.md`**: Jangan merapikan kode sekitar sepihak. Patuhi token warna, tipografi, & spasi di `DESIGN.md` (`C:\Users\IPalalloi\.gemini\config\skills\pico\references\desain-ui-antislop.md`).
2. **Anti-UI-Slop & UX Lapangan**: Tolak gradien ungu-biru klise & *nested cards*; batas kartu/tabel kontras tegas, `tabular-nums`, sidebar untuk `>5` modul, sentuh **48×48px** (`600dp+`), **preservasi input**, *Show/Hide Password* + ubah sandi profil, **pakai ulang dokumen profil**, & 4 state (*Loading, Empty, Error, Auto-Refresh*).
3. **Truth-in-System**: Dilarang mencetak lencana/klaim fitur (misal *"TTD Digital BSrE"*, enkripsi, *"Nilai Resmi"*) sebelum aktif—atau wajib label *"Simulasi Internal"*.

---

## 6. Keamanan Kode, AI/LLM, UU PDP & Workspace Trust
1. **Apache + Nginx + Docker + UU No. 27/2022 PDP**: Sertakan `.htaccess` **dan** `nginx.conf.example` (blokir `.env*`, `.git`, `config/`, `storage/`, `vendor/`, `docs/`, `claude/`, `deploy/`, `backups/`). Dokumen pribadi di luar `public/` lewat *gated endpoint* ber-RBAC (*Anti-IDOR* + `audit_logs`), PII at-rest `AES-256-GCM`, cache offline PWA (`IndexedDB`) terenkripsi/dibersihkan, NIK QR disamarkan, & *Service Worker* bebas cache PHP/API dinamis.
2. **AI, Formula & Gateway**: Samarkan NIK/NIP/NIDN/HP/Email (`PIIRedactor`) sebelum ke LLM Cloud; bungkus teks luar sebagai *untrusted data*; kunci output JSON Schema + timeout/circuit-breaker; hitung skor via fungsi/AST deterministik (**dilarang `eval()`**). Gateway memakai API resmi, *constant-time key check*, HMAC, `Idempotency-Key`, & isolasi multi-tenant.
3. **Workspace Trust & OWASP MCP**: Repositori belum tepercaya tetap di *Restricted Mode*; audit skema alat & hook lokal sebelum mengaktifkan plugin/MCP pihak ketiga (`C:\Users\IPalalloi\.gemini\config\skills\pico\references\audit-skill.md`; **tolak** daemon hook ber-telemetri/auto-update tak terkunci seperti `claude-mem`).

---

## 7. Paket Deploy Patch-Overlay & Gerbang Verifikasi Bukti
1. **Paket Deploy (`pigo deploy`)**: (a) Pra-deploy (`preflight`, CI hijau, `SHA256SUMS`), (b) Backup kode + berkas + DB tanpa menyentuh `.env`/`uploads/`, (c) **Patch-Overlay** idempotent (`check → apply → verify → rollback`, user non-root `umask 077`, blokir bila checksum target melenceng), (d) Cek pasca-deploy (`403/404`, nol sandi demo, cek log galat, catat di `docs/05_DEPLOY_LOG.md`).
2. **Gerbang Verifikasi & Riset PRF**:
   - **Coding/Android/Dokumen**: Bukti uji CLI/CI sesi ini `0 gagal`, gejala hilang, pratinjau UI/render Office/PDF terperiksa, & SHA256 tercatat.
   - **Riset Akademik (`pigo riset`)**: Ikuti `C:\Users\IPalalloi\.gemini\config\skills\pico\references\riset-dan-literatur.md` & `kaidah-akademik.md` (11 Jenis Review: PRISMA 2020, PRISMA-ScR, PRIOR, ENTREQ, SANRA, JBI MMSR, SotA; DOI dicek; kontra-bukti & *Catatan Penggunaan AI* transparan).
