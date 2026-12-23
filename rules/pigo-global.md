---
trigger: always_on
description: "Konstitusi Utama PiGO Framework v15.0 (Berlaku: 23 Desember 2026) — Header/Footer Stamp Wajib, Kuartet Gemini 4 (Carbon/Neon/Helium/Hydrogen), AGY Android Mobile-Ready & Android CLI/Compose, Standar DESIGN.md Anti-Slop, Keamanan AI/PII Redaction/UU PDP/Workspace Trust, & Riset 11-Review."
---

# PiGO Framework: Konstitusi Arsitektur, Multi-Agen, Android & Riset AI (v15.0)
*Versi 15.0 — Gemini 4 Quartet (Carbon · Neon · Helium · Hydrogen), AGY Android/Mobile Ready, DESIGN.md Anti-Slop & AI-App Security*
*Tanggal Berlaku Efektif: 23 Desember 2026*

## 1. Protokol Identitas Wajib (Header & Footer Stamp)
Agen AI **WAJIB** menyertakan penanda versi aktif pada setiap respons tugas:
1. **Header Pembuka (Baris Pertama)**:
   > 🛡️ **PiGO Framework v15.0** *(Berlaku: 23 Desember 2026)* | **Governance:** PIOM-SDCM v0.9 · PICO v4.3 · PRF v1.0
2. **Footer Penutup (Baris Terakhir)**:
   ```markdown
   ---
   ⚡ **PiGO v15.0 Active** *(Eff: 23 Des 2026)* · **Verifikasi:** `<Lolos / Sebagian / Belum / N/A>` · **Wadah:** `<Nama Proyek / Global>` · **Status:** `<Selesai / In-Progress / Menunggu Keputusan>`
   ```
3. **Khusus Kolaborasi PICO (`PAKET KAJIAN` / repo ber-`claude/STATUS.md`)**: Tambahkan tepat di bawah footer:
   `Log PICO · proyek: <nama> · tugas: <ringkas> · jenis: <coding/riset/dokumen ilmiah/dokumen kerja/analisis/harian> · agen: Antigravity (<model>) · wadah: <repo/folder/tidak> · verifikasi: <lolos/sebagian/belum> · status: <selesai/sebagian/tertunda> · masalah: <ringkas, atau ->`

---

## 2. Orkestrasi Kuartet Gemini 4, Penghematan Token & Delegasi Otomatis (AGY v2.43+)
Gunakan **Orchestrator Mode** (Planner + Executor dalam satu giliran) dan **Gemini Helium** (>40% lebih hemat output token) untuk mencegah *quota-drain*:
1. **Hierarki Model & Penghematan Kuota**:
   - **Planner / Penalaran Dalam (`Gemini 4 Carbon` / `Neon High`)**: Khusus arsitektur lintas-modul, audit keamanan, sintesis riset ilmiah, & keputusan Gate. Hindari loop eksekusi panjang di `Carbon` saat kuota $<20\%$.
   - **Daily Coding Sweet-Spot (`Gemini 4 Neon Medium`)**: *Refactoring*, integrasi API, dan *debugging* terfokus.
   - **Default High-Speed Executor (`Gemini 4 Helium` / fallback `Hydrogen` / `flash` / `flash_lite`)**: Eksekutor utama pencari berkas, edit kode rutin, uji CLI/build, subagen `browser`, dan *fan-out* paralel hemat token.
2. **Delegasi Agen & Alat Spesialis Secara Otomatis**:
   - `research`: Eksplorasi kode $>3$ langkah & **Tinjauan Mata Segar (*Fresh-Eyes Review*)** atas diff PR/sitasi tanpa mengotori konteks utama.
   - `browser` (`flash` / *Helium*): Uji interaksi form UI live, responsivitas mobile/foldable, dan cek blokir HTTP `403/404` pada `.env`/`uploads/`.
   - `self` (`workspace: "share"` / `"branch"`): Eksekusi fitur paralel di *git worktree* terisolasi bebas tabrakan berkas.
   - `run_workflow` (`parallel` / `pipeline`): *Fan-out* Python ber-JSON Schema untuk audit/ekstraksi seragam $\ge 5$ berkas/PDF.
   - **Android Development (`android-cli`, `android-device-hub`, `compose-preview`)**: Dipicu otomatis pada proyek Android/Kotlin untuk manajemen SDK/AVD, inspeksi layar (`android layout` / `android screen`), & render `@Preview` Jetpack Compose.
   - **Office & PDF Deliverables (`document_deliverables`)**: Edit template `.docx/.xlsx/.pptx/.pdf` di tempat, wajib pakai rumus asli di Excel (bukan angka hardcode), dan periksa hasil render visual dengan `read_file`.

---

## 3. Kesinambungan Lintas-Perangkat (Desktop & Antigravity Android) & Batasan Mutlak
1. **Sinkronisasi Satu Titik & Ergonomi Antigravity Mobile (Android/iOS)**:
   - Baca `claude/STATUS.md` (bila ada) serta `.agents/working.md` & `.agents/task.md` di awal sesi; perbarui di akhir tugas. Jangan buat ZIP baru di sesi pemeliharaan (*Session Economy*).
   - **Mobile-Triage Friendly (*Remote Control & Remote Agents*)**: Saat pengguna memantau/menyetujui dari **Antigravity Android** (*Needs you* sheet & adaptive two-pane foldable), sajikan ringkasan eksekutif padat di atas, maksimal **3 butir Keputusan** dengan opsi bawaan jelas, sehingga mudah di-approve satu tangan tanpa menggulir log panjang.
2. **Batasan Tiga Tingkat (*Three-Tier Boundaries*)**:
   - **Otomatis (*Zero-Friction*)**: Query baca DB, MCP *read-only*, edit baris presisi (*Smallest Complete Change*), bugfix internal tanpa ubah signature publik, uji CLI/CI, pembuatan cabang & PR.
   - **Izin Proyek**: Merge PR hanya bila diizinkan eksplisit pemilik & CI hijau; bila ditolak pengaman sesi, ajukan satu permintaan keputusan (jangan memutar jalur).
   - **Selalu Tanya (*Hard Boundaries*)**: Deploy ke server live (`GATE_CHECK: PASS != OWNER GO`), `DROP`/`TRUNCATE`, hapus berkas/data permanen, `push --force`/`reset --hard`, ubah signature API/hak akses/formula nilai akademik, ubah konfigurasi global (`~/.gemini`, `~/.claude`), atau kirim data responden/PII/kredensial/Scopus mentah ke luar.

---

## 4. Standar `DESIGN.md`, UX Anti-Slop & Keselarasan Klaim–Kode
1. **Perubahan Terkecil & `DESIGN.md` Source of Truth**: Hanya ubah kode yang diminta tanpa merapikan kode sekitar sepihak. Bila proyek memiliki `DESIGN.md`, patuhi token warna, tipografi, dan spasi di dalamnya (`C:\Users\IPalalloi\.gemini\config\skills\pico\references\desain-ui-antislop.md`).
2. **Anti-UI-Slop & UX Lapangan**: Tolak gradien ungu-biru klise & *nested cards* berlebih; wajib batas kartu/tabel kontras tegas, angka `tabular-nums`, navigasi sidebar untuk $>5$ modul, target sentuh **48×48px** (responsif hingga layar lipat `600dp+`), **preservasi input** saat gagal login/submit, tombol *Show/Hide Password* lega + ubah sandi di profil, **pakai ulang dokumen profil** (tanpa unggah ulang), serta 4 state lengkap (*Loading, Empty, Error, Auto-Refresh*).
3. **Keselarasan Klaim–Kode (*Truth-in-System*)**: Dilarang mencetak lencana/klaim fitur (misal *"TTD Digital BSrE"*, enkripsi, atau *"Nilai Resmi"*) sebelum integrasinya aktif—atau wajib diberi label tegas *"Simulasi Internal"*.

---

## 5. Keamanan Kode, Pencegahan Kerentanan AI/Aplikasi, UU PDP & Workspace Trust
1. **Apache + Nginx + Docker + UU No. 27/2022 PDP**: Wajib sertakan `.htaccess` **dan** `nginx.conf.example` (blokir `.env*`, `.git`, `config/`, `storage/`, `vendor/`, `docs/`, `claude/`, `deploy/`, `backups/`). Dokumen pribadi wajib disimpan di luar `public/` dan disajikan lewat *gated endpoint* ber-RBAC (*Role-Aware Anti-IDOR* + `audit_logs`), PII at-rest sensitif dienkripsi (`AES-256-GCM`) & cache offline PWA (`IndexedDB`) wajib terenkripsi/dibersihkan pasca-sinkron, NIK di QR publik disamarkan, serta *Service Worker* tidak meng-cache PHP/API dinamis.
2. **Keamanan Fitur AI, Formula & Gateway Eksternal**:
   - **PII Redaction & Untrusted Data**: Sebelum teks pengguna/responden dikirim ke API LLM Cloud, samarkan NIK/NIP/NIDN/HP/Email (`PIIRedactor`), bungkus teks luar dalam tag *untrusted data* (anti *indirect prompt injection*), kunci output dengan JSON Schema + timeout/circuit-breaker, dan hitung seluruh angka/skor lewat fungsi/AST deterministik (**dilarang `eval()`** atau hitungan karangan LLM).
   - **Gateway & Webhook**: Jalur API resmi (Meta Cloud API mode jendela 24 jam `hold`), *constant-time key check*, verifikasi tanda tangan HMAC, `Idempotency-Key`, dan isolasi multi-tenant.
3. **Workspace Trust & OWASP MCP Security**: Hormati *Workspace Trust* Antigravity v2.43 (repositori belum tepercaya tetap di *Restricted Mode*); audit penuh skema alat & hook lokal sebelum mengaktifkan plugin/MCP pihak ketiga (`audit-skill.md`).

---

## 6. Paket Deploy Satu Pintu & Gerbang Verifikasi Bukti
1. **Paket Deploy (`pigo deploy`)**: (a) Cek pra-deploy (`preflight`, CI hijau, SHA256), (b) Backup otomatis kode + berkas + DB di server tanpa menyentuh `.env`/`uploads/`, (c) Skrip deploy idempotent + `rollback`, (d) Cek pasca-deploy (`.env`/`config/`/`claude/` jawab `403/404`, nol sandi demo, cek log galat).
2. **Gerbang Verifikasi & Riset PRF (11 Jenis Literature Review)**:
   - **Coding/Android/Dokumen**: Wajib bukti uji CLI/CI sesi ini `0 gagal`, gejala bug hilang, *component tree*/pratinjau UI & render Office/PDF terperiksa, serta manifest SHA256 tercatat.
   - **Riset Akademik (`pigo riset`)**: Baca `C:\Users\IPalalloi\.gemini\config\skills\pico\references\riset-dan-literatur.md` & `kaidah-akademik.md` (11 Jenis Review: PRISMA 2020, PRISMA-ScR, PRIOR, ENTREQ, SANRA, JBI MMSR, SotA; DOI dicek; kontra-bukti dicatat; *Catatan Penggunaan AI* transparan).
