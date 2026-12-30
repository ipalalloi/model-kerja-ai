# 03 — Diagram Sistem (DFD, Flowchart, ERD, Sequence & State)
*Owner Lane: `[PROJ] 02-SPEC-DIAGRAM` · Format: Mermaid Native (bebas mojibake & mudah dirender di GitHub / Antigravity)*

## 1. DFD Level 0 (Diagram Konteks)
```mermaid
flowchart LR
    P["Pengguna / Warga / Staf"] -->|"Permintaan / Input"| SYS["Sistem Utama"]
    SYS -->|"Hasil / Status / Laporan"| P
    ADM["Admin / Supervisor"] -->|"Konfigurasi / Persetujuan"| SYS
    SYS -->|"Log Audit & Ringkasan"| ADM
```

## 2. Flowchart Proses Utama
```mermaid
flowchart TD
    A(["Mulai"]) --> B["Validasi Input Server & Auth/RBAC"]
    B --> C{"Valid & Berhak?"}
    C -->|Tidak| D["Tolak (403/422) & Pertahankan Input"]
    C -->|Ya| E["Proses Transaksi / Simpan DB"]
    E --> F["Catat Audit Log & Auto-Refresh UI"]
    F --> G(["Selesai"])
```

## 3. ERD Inti (Entity-Relationship Diagram)
```mermaid
erDiagram
    USERS ||--o{ RECORDS : "owns"
    USERS {
        bigint id PK
        string email UK
        string role
        datetime created_at
    }
    RECORDS {
        bigint id PK
        bigint user_id FK
        string status
        datetime updated_at
    }
```

## 4. Sequence Diagram (Alur API / Integrasi Penting)
```mermaid
sequenceDiagram
    actor U as Pengguna
    participant UI as Web/PWA/Mobile
    participant API as Backend API
    participant DB as Database
    U->>UI: Submit Formulir (CSRF/Bearer)
    UI->>API: POST /api/v1/resource
    API->>API: Validasi Skema & Owner/Role Check
    API->>DB: Prepared Statement (Transaksi)
    DB-->>API: OK
    API-->>UI: 201 JSON (State Terbaru)
```

## 5. State Diagram (Siklus Status Transaksi/Pengajuan)
```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Submitted : Ajukan
    Submitted --> Approved : Verifikasi
    Submitted --> Returned : Kembalikan
    Returned --> Submitted : Perbaiki
    Approved --> [*]
```
