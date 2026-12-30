# 01 — Rancangan Sistem & Architecture Decision Records (ADR)
*Owner Lane: `[PROJ] 01-RANCANGAN` · Status: `DRAFT | APPROVED` · Versi: `v0.1`*

## 1. Ringkasan Tujuan & Batasan
- **Masalah yang diselesaikan:** ...
- **Pengguna utama & peran:** ...
- **Target lingkungan:** Web / PWA / Android / API Worker · Server: Apache / Nginx / Docker
- **Batas ruang lingkup (*Out of Scope*):** ...

## 2. Arsitektur Tingkat Tinggi
```mermaid
flowchart LR
    U["Pengguna (Web/PWA/Mobile)"] --> W["Web / API Gateway"]
    W --> D[("Database Utama")]
    W --> S["Storage Privat (Luar public/)"]
```

## 3. Catatan Keputusan Arsitektur (ADR)
| ID | Tanggal | Keputusan | Alasan | Dampak / Alternatif Ditolak | Status |
|---|---|---|---|---|---|
| ADR-001 | YYYY-MM-DD | ... | ... | ... | `PROPOSED` |

## 4. Batasan Keamanan & UU No. 27/2022 PDP
- Data pribadi/sensitif yang dikumpulkan: ...
- Strategi penyimpanan privat / enkripsi (`AES-256-GCM`): ...
- Pemanggilan LLM eksternal (bila ada): PII Redaction + tag *untrusted data* + JSON Schema.
