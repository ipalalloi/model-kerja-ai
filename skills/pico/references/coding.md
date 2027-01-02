# Coding (dibaca untuk tugas coding)

## Alur repo
1. **Mulai:** clone repo proyek, atau pull bila clone sudah ada. Ruang kerja chat hanya tempat sementara.
2. **Kerja:** di cabang `<topik>`, bukan di `main`.
3. **Rencana:** sebelum mengubah lebih dari satu berkas, tulis rencana singkat di deskripsi PR: berkas yang disentuh, cara uji, dan risikonya. Rencana tidak perlu menunggu persetujuan, kecuali langkahnya masuk tingkat "selalu tanya" (inti bagian 5).
4. **Selesai:** commit, push ke cabang kerja, lalu buka satu PR per hasil. Perbaikan dari reviewer masuk ke PR yang sama. Merge sendiri hanya bila preferensi pengguna atau instruksi proyek memuat `Izin merge: ya` dan repo ini tidak dikecualikan. Tautan PR cukup dicantumkan di baris jejak.
5. **Kode dari pengguna:** kode yang diunggah atau ditempel masuk lewat PR yang sama, bukan hanya dikirim sebagai berkas.

## Perubahan terkecil yang lengkap
Diadaptasi dari Ponytail (MIT, github.com/DietrichGebert/ponytail). Ambil pilihan pertama yang benar-benar menyelesaikan tugas:
1. **Perlukah ada?** Lewati fitur atau opsi yang tidak diminta, lalu sebut dalam satu baris.
2. **Sudah ada di basis kode?** Pakai dengan cara yang sama seperti kode di sekitarnya.
3. **Ada di pustaka standar atau dependensi terpasang?** Pakai itu. Jangan menambah dependensi hanya untuk beberapa baris.
4. **Bila tidak ada:** tulis kode minimum yang bekerja.

Setiap baris yang berubah harus bisa ditelusuri ke permintaan. Kode di sekitarnya yang tidak berkaitan tidak dirapikan; bila ada masalah di sana, cukup disebut. (Gagasan dari andrej-karpathy-skills, ditulis ulang.)

Jangan pernah memangkas: validasi di batas kepercayaan, penanganan galat yang mencegah data hilang, keamanan, aksesibilitas, atau apa pun yang diminta pengguna.

## Gerbang verifikasi
Diadaptasi dari superpowers verification-before-completion (MIT, github.com/obra/superpowers).

| Klaim | Bukti wajib | Tidak cukup |
| --- | --- | --- |
| Tes lulus | Keluaran perintah uji di sesi ini, 0 gagal | Hasil uji lama, "seharusnya lulus" |
| Bug diperbaiki | Gejala awal diuji ulang dan hilang | Kode sudah diubah |
| Build jalan | Perintah build dengan exit 0 | Linter lolos |
| Agen lain selesai | Diff atau commit yang terlihat | Laporan agen |
| Kebutuhan terpenuhi | Daftar periksa butir per butir | Tes lulus |

Bila uji tidak bisa dijalankan (misalnya MySQL tidak tersedia), tulis apa yang diuji dan apa yang tidak, lalu catat verifikasinya sebagai "sebagian".

## CI minimum di repo proyek
Uji yang hanya bisa jalan di server (misalnya butuh MySQL) membuat verifikasi berhenti di "sebagian". Karena itu setiap repo proyek coding punya satu alur GitHub Actions (`.github/workflows/ci.yml`) yang menjalankan uji dan lint yang sudah ada di repo, termasuk layanan basis data bila diperlukan. Alur itu ditambahkan lewat PR biasa pada tugas coding pertama di repo yang belum punya CI. Bila CI tidak bisa dipasang, catat alasannya di `claude/STATUS.md`.

## Eksekusi Bebas Friksi Administratif & Konfigurasi Izin Antigravity (`Auto` + Allowlist)
Agar alur pengembangan tidak terhambat konfirmasi administratif yang tidak perlu:
- **Otonom Penuh (Tanpa Bertanya):** pembacaan DB/status/berkas, edit kode/dokumen terfokus, *refactor*/bugfix internal, uji CLI/CI/browser, `pigo spec`, `pigo sync`, `pigo preflight`, pembuatan cabang, dan pembukaan PR — kerjakan tuntas lalu laporkan ringkas.
- **Berhenti HANYA untuk *Emergency / Hard Boundaries*:** deploy/mutasi live produksi (`OWNER GO`), `DROP`/`TRUNCATE`, hapus permanen, `push --force`/`reset --hard`, ubah signature API/RBAC/formula nilai/keuangan, ubah `~/.gemini`/`~/.claude`, atau kirim PII/kredensial/Scopus mentah ke luar. Sajikan **Kartu Keputusan Darurat** (maks 3 butir + `[Rekomendasi]`) agar mudah disetujui 1-tap lewat **Antigravity Android** (*Needs you*).
- **Resep Izin Antigravity App (`Settings → Permissions`):** urutan evaluasi selalu **`Deny > Ask > Allow`** (selalu menang di atas preset).
  - **Host ber-sandbox (macOS/Linux):** gunakan preset **`Auto`** + allowlist perintah baca/lint/test aman (`git`, `php -l`, `npm test`, `python`, `node --check`).
  - **Windows non-sandbox (`Auto` belum tersedia):** gunakan preset **`Turbo` + aturan `Deny`/`Ask`** pada *Terminal commands* (`Deny`: `rm -rf /`, `git push --force`, `git reset --hard`, `DROP DATABASE`, `TRUNCATE`; `Ask`: `gh repo delete`, `deploy`, `ssh`), **ATAU** **`Request Review` + allowlist `Allow`** perintah baca/lint/test aman bila ingin pengamanan maksimum.

## Paket deploy
Deploy ke server live selalu ditanyakan (inti bagian 5), tetapi disiapkan sampai pemilik cukup menyetujui sekali. Satu paket berisi:
1. **Cek pra-deploy:** cabang yang dirilis sudah di-merge, CI hijau, migrasi basis data diuji, cadangan basis data dan berkas dibuat, serta **Zero-Blueprint Leakage** (bebas `.git/`, `docs/`, `claude/`, `.agents/`, `AGENTS.md`, `DESIGN.md`, `scripts/`, `tests/`, `.map`, `.tar.gz`/`.tgz`).
2. **Langkah deploy:** satu skrip *Patch-Overlay* (`check → apply → verify → rollback`, `SHA256SUMS`, user non-root `umask 077`) yang bisa ditempel ke terminal server, tanpa kredensial tertulis.
3. **Cara kembali:** perintah untuk memulihkan rilis dan basis data sebelumnya.
4. **Cek pasca-deploy:** halaman utama dan alur kunci dibuka; `.env`, `config/`, `docs/`, `claude/`, `scripts/`, `tests/`, cadangan, dan berkas internal lain menjawab `403` atau `404` dari luar; header anti-cache staging (LiteSpeed `CacheDisable public /` + `ExpiresActive Off` + `no-store` + *cache-busting* `?v=x.y.z`) atau header `X-Robots-Tag: noindex, nofollow, noai, noimageai` portal privat aktif; tidak ada akun dengan sandi bawaan; log galat server diperiksa.

Hasil cek pasca-deploy masuk ke field `bukti` di monitoring. Bila agen bisa menjalankan deploy sendiri (misalnya lewat sesi Remote Control yang disetujui pemilik), paket yang sama tetap dipakai.
