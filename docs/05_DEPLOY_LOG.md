# 05 — Log Finalisasi, Patch-Overlay & Deploy Produksi
*Owner Lane: `[PROJ] 05-PROD` · Ingat: `GATE_CHECK: PASS != OWNER GO`.*

## 1. Identitas Rilis
- **Versi / Tag:** `v0.1.0-rc1`
- **Commit / Baseline SHA:** `...`
- **Arsip / Patch SHA256:** `...`
- **Tipe Paket:** `Full Release` / `Patch-Overlay (check -> apply -> verify -> rollback)`

## 2. Daftar Cek Pra-Deploy
- [ ] Uji CLI/CI sesi aktif `0 gagal` (`php -l` / `npm test` / `tsc` / `pytest` / `gradlew`)
- [ ] `pigo preflight` lolos (nol sandi demo, bebas klaim semu, Apache+Nginx+`claude/`+`storage/` tertutup)
- [ ] Cadangan kode + berkas privat + seluruh DB telah disiapkan di server (non-root `umask 077` bila memungkinkan)
- [ ] `DO_NOT_RERUN` dicatat (migrasi/seed yang sudah jalan tidak diulang)

## 3. Verifikasi Pasca-Deploy (`403/404` & Alur Kunci)
| Pemeriksaan | Hasil | Timestamp (WITA) |
|---|---|---|
| Halaman utama & login | - | - |
| `.env`, `config/`, `claude/`, `docs/`, `backups/` → HTTP `403/404` | - | - |
| Log galat server bersih dari exception fatal | - | - |
