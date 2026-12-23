---
# PiGO Framework v15.0 — Machine-Readable Design System Specification (Google DESIGN.md Standard)
design_system:
  intent: "Clean Institutional & Public-Service Precision (Zero AI-Slop)"
  wcag_target: "AA (text >= 4.5:1, borders/controls >= 3.0:1)"
  colors:
    surface_bg: "#F8FAFC"
    surface_card: "#FFFFFF"
    ink_primary: "#0F172A"
    ink_secondary: "#475569"
    border_subtle: "#CBD5E1"
    border_strong: "#94A3B8"
    brand_primary: "#0F52BA"
    brand_hover: "#0A3D8F"
    semantic_success: "#15803D"
    semantic_warning: "#B45309"
    semantic_danger: "#B91C1C"
  typography:
    font_sans: "'Plus Jakarta Sans', 'Inter', system-ui, -apple-system, sans-serif"
    font_mono: "'JetBrains Mono', ui-monospace, monospace"
    numeric_variant: "tabular-nums"
    scale:
      page_title: "1.5rem / 700 / -0.02em"
      section_title: "1.125rem / 600 / -0.01em"
      body: "0.9375rem / 400 / 1.55"
      label: "0.875rem / 600 / normal"
      caption: "0.8125rem / 400 / 1.4"
  layout:
    spacing_base_px: 4
    radius_control_px: 8
    radius_card_px: 12
    min_touch_target_px: 48
    foldable_split_breakpoint_px: 600
    navigation_over_5_modules: "collapsible-sidebar"
---

# DESIGN.md — Pedoman Identitas Visual & UX Proyek

Agen AI **WAJIB** membaca berkas ini sebelum membuat atau memodifikasi kode tampilan (HTML/CSS/JS/Blade/React/Jetpack Compose).

## 1. Karakter Visual & Larangan Mutlak (*Anti-Slop*)
- **Tajam, Terstruktur, dan Terpercaya**: Hindari gradien ungu-biru neon klise, efek *glow* berlebihan, dan kartu bertumpuk di dalam kartu (*nested cards*).
- **Batas Tegas**: Setiap input form, kartu ringkasan, dan kolom tabel wajib memiliki `1px solid var(--border-subtle)` yang jelas dibedakan dari latar halaman (`#F8FAFC`).
- **Angka Sejajar (`tabular-nums`)**: Seluruh nominal rupiah, skor asesmen, nomor surat, NIK tersamar, dan cap waktu wajib memakai `font-variant-numeric: tabular-nums`.

## 2. Ergonomi Formulir & Responsivitas Multi-Perangkat
- **Preservasi Isian**: Dilarang menghapus NIK/email/isian form ketika login atau validasi gagal.
- **Sandi & Berkas Profil**: Input sandi wajib memiliki tombol *Show/Hide* berjarak lega (`>= 44x44px`); dokumen yang sudah ada di Profil pengguna otomatis dipakai ulang tanpa memaksa unggah berulang.
- **Empat State Asinkron**: Setiap komponen data wajib memiliki state *Loading*, *Empty*, *Error*, dan *Auto-Refresh* pasca-simpan.
- **Mobile & Foldable Ready**: Nyaman dioperasikan satu tangan di ponsel (`360px`) dan mendukung tata letak dua panel pada layar lipat terbuka/tablet (`>= 600px`).
