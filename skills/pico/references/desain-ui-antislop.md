# Standar Desain Antarmuka Anti-Slop & Spesifikasi `DESIGN.md`

Panduan rujukan *on-demand* untuk merancang dan memverifikasi antarmuka web, PWA, dan Android agar terasa *hand-built*, tajam, aksesibel, dan bebas dari tampilan generik AI (*AI UI Slop*). Diadaptasi dari spesifikasi terbuka **`google-labs-code/design.md`**, prinsip deterministik **`pbakaus/impeccable`**, **`VoltAgent/awesome-design-md`**, serta temuan uji coba lapangan (`SIMPEL-C`, `CoreStay`, `SiPAL`, `SIP Survey`).

---

## 1. Sumber Kebenaran Visual Proyek (`DESIGN.md`)
- Setiap proyek berantarmuka pengguna (Web / PWA / Mobile) menyimpan satu berkas **`DESIGN.md`** di root repo (atau mengikuti pola CSS/komponen yang sudah ada pada proyek *legacy*).
- `DESIGN.md` menggabungkan **Design Tokens terstruktur (YAML frontmatter)** dan **Rasional Desain ringkas**:
  - Palet warna fungsional (`surface`, `ink`, `border`, `brand`, `semantic: success/warning/danger` — wajib rasio kontras WCAG AA $\ge 4.5:1$ untuk teks normal dan $\ge 3:1$ untuk komponen/batas input).
  - Skala tipografi tegas (`display`, `heading`, `body`, `caption`, `mono` dengan `tabular-nums` untuk tabel angka, rupiah, skor, dan NIK/kode).
  - Skala spasi & radius konsisten (`4px/8px grid`, maksimal 2 ukuran `border-radius` utama).
- Sebelum menghasilkan atau mengubah halaman UI, agen **wajib membaca `DESIGN.md`** (bila tersedia) agar tidak menebak warna/gaya baru di setiap halaman.

---

## 2. Sepuluh Aturan Deterministik Pembasmi *AI UI Slop*
Agen dilarang keras menghasilkan pola klise "AI-vibecoded" berikut:
1. **Tolak Gradien Ungu–Biru & Bento Klise**: Jangan memakai gradien neon/ungu-biru generik (`#6366f1` $\rightarrow$ `#a855f7`), kartu bercahaya berlebihan, atau *nested card-in-card-in-card* yang membuang ruang layar.
2. **Batas Kartu, Kolom & Tabel Tegas**: Gunakan *hairline border* yang kontras jelas (`1px solid`) antar kolom input, grup formulir, dan baris tabel—jangan biarkan form menyatu samar dengan latar belakang.
3. **Hierarki Tipografi & Angka Tabular**: Bedakan ukuran, ketebalan, dan warna antara Judul Halaman, Judul Seksi, Label Input, Teks Bantu, dan Isi Data. Seluruh kolom nominal uang, persentase, skor akreditasi, dan waktu wajib `font-variant-numeric: tabular-nums`.
4. **Navigasi Sesuai Kepadatan Menu**: Aplikasi operasional dengan $>5$ modul wajib memakai **Sidebar terstruktur** (dapat dilipat menjadi *drawer* di mobile), bukan menumpuk belasan tautan di *top-bar*.
5. **Preservasi Input Pengguna (Zero Data-Wipe)**: Saat login atau validasi form gagal, **dilarang mengosongkan isian pengguna** (NIK, email, kolom form yang sudah diketik); tampilkan pesan salah tepat di bawah kolom terkait dan fokuskan kursor ke sana.
6. **Ergonomi Sandi & Pakai Ulang Berkas Profil**:
   - Setiap kolom kata sandi/PIN wajib memiliki tombol *Show/Hide* (ikon mata) di dalam wadah tersendiri (`min 44×44px`, `padding-inline-end >= 3rem` pada input) agar tidak bertumpuk dengan teks sandi, ditambah fitur ubah sandi mandiri di halaman Profil.
   - Bila dokumen warga/pengguna (KTP, KK, foto rumah, SK) sudah tersimpan di Profil, formulir layanan **wajib memakai ulang berkas tersebut secara otomatis** dengan opsi pratinjau/ganti—bukan memaksa unggah ulang.
7. **Empat State Wajib Setiap Komponen Asinkron**: Setiap tabel/daftar/aksi `fetch` wajib memiliki state *Loading* (skeleton/spinner non-layout-shift), *Empty* (pesan jelas + tombol aksi pertama), *Error* (pesan manusiawi + tombol coba lagi), dan *Success/Auto-Refresh* (data tampilan langsung diperbarui tanpa tekan F5 manual).
8. **Kesiapan Sentuh & Layar Lipat (Mobile & Foldable Ready)**: Target sentuh minimal **48×48px** dengan jarak antar-tombol $\ge 8\text{px}$; tabel lebar dibungkus `.table-responsive`; tata letak responsif dari ponsel satu tangan (`360px`) hingga layar lipat terbuka/tablet (`600dp+` *two-pane*).
9. **Kejujuran Antarmuka (*Truth-in-UI*)**: Dilarang menampilkan angka statistik dummy seolah-olah live, testimoni fiktif, atau lencana kepatuhan/keamanan (misal *"TTD Digital BSrE"*, *"Terenkripsi"* atau *"Nilai Resmi"*) sebelum integrasi kodenya benar-benar aktif—atau wajib diberi label tegas (*"Simulasi Internal"*).
10. **Aksesibilitas Dasar Mutlak**: Setiap `<input>` terhubung ke `<label for="...">`, tombol ikon punya `aria-label` (atau `contentDescription` di Jetpack Compose), urutan `Tab` logis, dan cincin `:focus-visible` tidak pernah dihapus tanpa pengganti kontras.

---

## 3. Verifikasi Visual Multi-Permukaan (Web & Android)
- **Web / PWA**: Periksa lewat subagen `browser` (model `flash` / *Gemini Helium*) pada lebar desktop dan mobile, atau pratinjau sandbox HTML/SVG di *Enhanced File Viewer* Antigravity v2.43+.
- **Android Native / Jetpack Compose**: Gunakan sidecar **Android Compose Preview** (`POST /api/session` + pemeriksan *component tree* `semantics` & `bounds` untuk mengecek `contentDescription` dan ukuran sentuh) serta **Android Device Hub** (`android layout` & `android screen capture --annotate`) untuk verifikasi layar perangkat fisik/AVD.
