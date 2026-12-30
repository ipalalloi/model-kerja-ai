# 02 — PRD & SRS (Kebutuhan Produk & Spesifikasi Sistem)
*Owner Lane: `[PROJ] 02-SPEC-DIAGRAM` · Status: `DRAFT | LOCKED` · Referensi Rancangan: `docs/01_RANCANGAN_ADR.md`*

> **Aturan *Spec-Before-Code*:** Setiap fitur di lane `03-DEV` wajib merujuk ke ID `REQ-xxx` di dokumen ini agar tidak terjadi halusinasi kode prematur.

## 1. Matriks Peran & Hak Akses (RBAC)
| Peran | Akses Baca | Akses Tulis / Mutasi | Batasan Tenant/Owner |
|---|---|---|---|
| Admin | ... | ... | Tenant aktif / global |
| User / Staf | ... | ... | Hanya milik sendiri / unitnya |

## 2. Kebutuhan Fungsional (`REQ-xxx`)
| REQ ID | Modul | Deskripsi Kebutuhan | Prioritas | Kriteria Penerimaan (*Acceptance Criteria*) | Target `TC` |
|---|---|---|---|---|---|
| `REQ-001` | Auth | Login & preservasi input saat gagal | `P0` | Isian identitas tidak hilang; tombol *Show/Hide* sandi lega; rate-limit 5/menit | `TC-001` |
| `REQ-002` | ... | ... | `P1` | ... | `TC-002` |

## 3. Kebutuhan Non-Fungsional (`NFR-xxx`)
| NFR ID | Kategori | Target Terukur |
|---|---|---|
| `NFR-001` | Keamanan | Zero-Leakage, CSRF, Role-Aware Anti-IDOR, Apache+Nginx blocking `403/404`, UU PDP |
| `NFR-002` | UX & Responsivitas | Sesuai `DESIGN.md`, `tabular-nums`, target sentuh `48x48px`, mobile `360px` – foldable `600dp+` |
| `NFR-003` | Kinerja & Offline | 4 state asinkron (*Loading/Empty/Error/Auto-Refresh*); SW tidak meng-cache API/PHP dinamis |

## 4. Kontrak API & Skema Data Minimum
- Endpoint: `METHOD /api/v1/...` → Request JSON Schema → Response JSON Schema → Kode galat (`400/401/403/404/422/429`).
- Perubahan skema DB wajib bersifat idempotent dan dicatat di `migrations/MIGRATION_LOG.md`.
