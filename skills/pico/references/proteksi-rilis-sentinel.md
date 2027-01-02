# PiGO Sentinel — Proteksi Rilis Produksi, Anti-Pembajakan & Gerbang Token Agen AI (`PiGO v17.0`)

Panduan arsitektur *on-demand* untuk melindungi sistem produksi/live dari pembajakan rancangan, penyalahgunaan akses, maupun penelusuran otomatis oleh agen AI pihak ketiga — tanpa menyulitkan pemeliharaan dan pengembangan lanjutan oleh pemilik melalui hub **`irfan.palalloi.web.id`**.

> **Prinsip Tata Kelola:** Seluruh mekanisme pembatasan status (`active` / `maintenance`) dan audit token wajib **transparan dalam kontrak/SLA klien** (bukan *hidden backdoor* diam-diam), tidak merusak data pengguna, dan tidak menyimpan *private key* di server aplikasi klien.

---

## 1. Pilar 1 — *Signed License Lease* (Anti-SPOF & Tanpa Gangguan Latensi)

Untuk mendukung status aktif/pemeliharaan terpusat dari `irfan.palalloi.web.id` tanpa membuat aplikasi mati bila hub sedang gangguan sesaat:

1. **Kriptografi Asimetris (`Ed25519`):**
   - **Private Key** hanya disimpan di server hub `irfan.palalloi.web.id` (di luar *document root*, tidak pernah dikirim ke repo atau server klien).
   - **Public Key** + `APP_LICENSE_ID` ditanam di aplikasi produksi untuk memverifikasi tanda tangan *lease* secara *offline*.
2. **Refresh Berkala di Latar Belakang (Bukan Tiap Request User):**
   - Cron/background job memanggil hub `irfan.palalloi.web.id` tiap **6–12 jam** (tidak memperlambat permintaan pengguna akhir).
   - *Lease* yang sudah ditandatangani disimpan sebagai cache lokal (TTL **24–72 jam**) di direktori privat di luar `public/`.
   - **Grace Period 48 Jam:** Jika `irfan.palalloi.web.id` sementara tidak terjangkau, aplikasi tetap berjalan normal memakai *lease* valid terakhir sampai masa tenggang habis (*anti-SPOF*).
3. **Mode Status & Fail-Safe Bersih:**
   - Bila `status` bernilai `maintenance` atau `suspended`, domain tidak cocok dengan `allowed_domains[]`, atau *lease* + *grace period* habis → tampilkan halaman **HTTP `503 Service Unavailable`** (*Maintenance Mode*) secara rapi tanpa menghapus atau merusak data.
   - Sediakan juga tombol *maintenance* manual lokal agar pemilik tetap bisa menonaktifkan situs secara darurat saat tidak terhubung ke hub.

### Contoh Skema Payload *Signed License Lease* (JSON)
```json
{
  "type": "pigo_license_lease",
  "version": "1.0",
  "app_id": "spmi-unsulbar-prod",
  "allowed_domains": ["spmi.contoh.ac.id"],
  "status": "active",
  "maintenance_message": "Sistem sedang dalam pemeliharaan terjadwal.",
  "iat": 1798871587,
  "exp": 1799130787,
  "grace_until": 1799303587,
  "nonce": "9f3c2d8a-7b1e-4d55-a1c2-001122334455",
  "sig": "<base64url-ed25519-signature>"
}
```

---

## 2. Pilar 2 — Anti-Penelusuran Agen AI Liar & *Signed Agent Pass Token*

### A. Pertahanan Produksi Terhadap Bot & Agen AI Pihak Ketiga
Pemberian akun + sandi biasa kepada pihak lain tidak otomatis mencegah agen AI otomatis menyusuri seluruh endpoint bila tidak dibatasi di sisi server. Terapkan lapis berikut:
1. **Zero-Blueprint Leakage:** Paket rilis produksi wajib bersih dari `.git/`, `docs/`, `claude/`, `.agents/`, `AGENTS.md`, `CLAUDE.md`, `DESIGN.md`, `scripts/`, `tests/`, `.map`, Swagger/OpenAPI publik, dan berkas arsip (`.zip`/`.tar.gz`/`.tgz`).
2. **Sinyal Anti-Crawler & Anti-Indexing:** Portal privat memasang `robots.txt` (`Disallow: /`) dan header `X-Robots-Tag: noindex, nofollow, noai, noimageai` (hapus/sesuaikan hanya untuk halaman *landing* publik yang memang perlu terindeks mesin pencari).
3. **Velocity / Enumeration Guard & *Auto-Expiring Block*:** Adaptasi pola `rahuljoshua77/tameng` — deteksi pola traversal cepat, percobaan enumerasi massal ID, atau *scraping* lintas halaman; terapkan pembatasan laju (*rate limit*) dan blokir IP/sesi sementara yang otomatis kedaluwarsa (*auto-expiring block*) tanpa mengunci permanen pengguna sah.
4. **Session Binding, MFA & Anti-IDOR:** Ikat sesi ke konteks perangkat/User-Agent yang wajar, wajibkan MFA/TOTP untuk peran sensitif (`admin`, `owner`, `keuangan`, `asesor`), gunakan pengenal non-berurutan (**UUID/ULID**), dan catat ekspor/akses massal ke `audit_logs`.

### B. Jalur Resmi Pemeliharaan Agen Kita (*Signed Agent Pass Token*)
Agar agen AI milik pemilik tetap bisa melakukan uji kesehatan, diagnostik, dan UAT terkontrol tanpa membagikan sandi admin permanen:
- Token dibangkitkan di `irfan.palalloi.web.id` dan ditandatangani **Ed25519** (bukan sandi statis).
- **TTL Pendek (15–60 menit)** dan dapat dicabut (*revoke*) dari hub.
- **Scope Sempit:** misalnya `health`, `uat_read`, atau `diagnostics` (tanpa akses mutasi/hapus data produksi).
- **Opsional Pembatasan Jaringan:** `ip_cidr` diizinkan.
- **Pengiriman & Verifikasi:** dikirim melalui header `X-PiGO-Agent-Token`, diverifikasi offline menggunakan Public Key tertanam di aplikasi, dan **setiap pemakaian wajib tercatat ke `audit_logs`**.

### Contoh Skema Payload *Signed Agent Pass Token* (JSON)
```json
{
  "type": "pigo_agent_pass",
  "version": "1.0",
  "app_id": "faip-staging",
  "issuer": "irfan.palalloi.web.id",
  "scope": ["health", "uat_read"],
  "ip_cidr": ["203.0.113.10/32"],
  "iat": 1798871587,
  "exp": 1798875187,
  "jti": "pass-20270102-a1b2c3",
  "sig": "<base64url-ed25519-signature>"
}
```

---

## 3. Pilar 3 — Batasan Realistis Anti-Pembajakan & Mitigasi Berlapis

Harus dinilai secara jujur sejak tahap rancangan:
- **Keterbatasan Kode Terbuka (PHP/JS):** Pada server/VPS di mana klien atau pihak ketiga memiliki akses **root penuh**, kode PHP/JavaScript tetap dapat dibaca, disalin, atau diedit untuk menghapus pemeriksaan lisensi.
- **Mitigasi Berlapis (Sesuai Model Bisnis):**
  1. Bila sistem **bukan jual-putus *source code***: pisahkan logika bisnis bernilai tinggi / mesin skor / AI worker ke layanan API terkelola, biner terkompilasi, atau *container image* privat di infrastruktur pemilik.
  2. Terapkan **kontrak hak cipta + SLA transparan** yang secara eksplisit mengatur *domain-bound lease*, hak pemeliharaan, dan larangan redistribusi/scraping otomatis.
  3. **Jangan pernah** menaruh Private Key, kredensial hub, atau *master token* di server klien maupun repositori kode.

---

## 4. Pilar 4 — Kenyamanan Pengembangan Lokal

- Saat `APP_ENV=local` **dan** `HTTP_HOST` terbukti loopback (`127.0.0.1` atau `localhost`), verifikasi *lease* hub boleh di-*bypass* otomatis agar pengembangan lokal tetap cepat tanpa internet.
- **Penjaga Keras (*Fail-Closed*):** Jika `HTTP_HOST` bukan loopback (misal di domain staging/produksi), *bypass* wajib ditolak keras walaupun ada pihak mengubah `APP_ENV=local`.

---

## 5. Checklist Integrasi Ringkas (`pigo sentinel`)

- [ ] Paket produksi bebas artefak blueprint (`.git/`, `docs/`, `claude/`, `.agents/`, `AGENTS.md`, `DESIGN.md`, `scripts/`, `tests/`, `.map`, `.tar.gz`/`.tgz`).
- [ ] Header `X-Robots-Tag: noindex, nofollow, noai, noimageai` dan `robots.txt` aktif pada portal privat.
- [ ] Rate-limit, *velocity/enumeration guard* + *auto-expiring block*, MFA peran sensitif, dan UUID/ULID aktif.
- [ ] Klausul *Signed License Lease* (`active`/`maintenance`) & *Agent Pass Token* tertulis jelas di SLA/dokumen proyek (bukan mekanisme tersembunyi).
- [ ] Public Key Ed25519 terpisah dari Private Key (Private Key hanya di `irfan.palalloi.web.id`); cache lokal TTL 24–72 jam + *grace period* 48 jam.
- [ ] Bypass lokal terkunci ganda (`APP_ENV=local` **AND** host loopback `127.0.0.1`/`localhost`).
- [ ] Seluruh penggunaan `X-PiGO-Agent-Token` tercatat di `audit_logs` tanpa menyimpan nilai token mentah di log.

---

## 6. Auto-Sync Model Kerja & Starter Proyek Sentinel (`irfan.palalloi.web.id`)
- **Kontrak *machine-readable* (`sentinel-contract.json`):** diperbarui otomatis oleh `sync_framework.ps1` di root [`ipalalloi/model-kerja-ai`](https://github.com/ipalalloi/model-kerja-ai) setiap rilis/sync (`framework_version`, `release_sha256`, `updated_at`, URL installer, TTL token, header wajib, & daftar *Zero-Blueprint*). Proyek Sentinel menarik berkas ini ke cache privat lokal sehingga tetap mutakhir tanpa deploy ulang kode.
- **Instruksi pembuka proyek baru Sentinel:** lihat **`docs/SENTINEL_PROJECT_STARTER.md`** di repo `model-kerja-ai` (memuat prompt siap-tempel `pigo new-project pigo-sentinel-hub lean` + workflow `.github/workflows/sync-pigo.yml`).
