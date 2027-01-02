# STATUS — [Nama Proyek]

Diperbarui: YYYY-MM-DD

## Kondisi
- Wadah: repo `ipalalloi/<nama-repo>`
- Tata kelola: PiGO v17.1 · PICO v4.3 · Multi-Lane SDLC (`docs/01–05`, `.agents/lane_state.json`) · PiGO Sentinel
- Ringkasan status modul, pengujian lokal/CI, dan kesiapan rilis (tanpa kredensial).

## Kartu Serah Terima 5-Field (*Lane Handoff Card*)
- **BASELINE:** `<commit / tag / SHA256 rilis aktif>`
- **DONE:** `<REQ-xxx / TASK-xxx / TC-xxx selesai + bukti uji LOKAL vs STAGING/LIVE>`
- **DO_NOT_RERUN:** `<migrasi / seed / skrip instalasi yang sudah selesai dan wajib dilewati>`
- **BLOCKED:** `<kendala eksternal, misal akun peran belum tersedia — dilarang dipalsukan memakai admin>`
- **NEXT:** `<satu langkah terukur berikutnya + lane tujuan>`

## Keputusan Bawaan
- Catat keputusan arsitektur (`docs/01_RANCANGAN_ADR.md`), batas lingkup, dan konfigurasi non-rahasia yang berlaku.

## Langkah Berikutnya
1. [Lengkapi `docs/01–03` via `pigo spec` sebelum coding MVP]
2. [Siapkan jalur chat via `pigo init-lanes full` atau `lean`]
3. [Audit *Zero-Blueprint Leakage* & Sentinel via `pigo sentinel audit` sebelum rilis]
