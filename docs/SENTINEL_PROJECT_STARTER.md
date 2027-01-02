# Starter Proyek Baru: **PiGO Sentinel Hub** (`irfan.palalloi.web.id`)

Panduan & instruksi siap-tempel untuk membangun modul web dashboard **PiGO Sentinel Hub** di proyek terpisah — sekaligus menjaga agar proyek Sentinel tersebut **selalu sinkron otomatis** dengan setiap pembaruan di [`ipalalloi/model-kerja-ai`](https://github.com/ipalalloi/model-kerja-ai).

---

## 1. Prompt Siap-Tempel (Untuk Chat Proyek Baru)

Buka chat baru di Antigravity (Desktop/Web/Android), lalu tempel blok di bawah ini:

```text
pigo new-project pigo-sentinel-hub lean
Setelah repo privat ipalalloi/pigo-sentinel-hub dan 3 lane SDLC siap, lanjutkan dengan:
pigo spec PiGO Sentinel Hub (irfan.palalloi.web.id)

Cakupan wajib (baca ~/.gemini/config/skills/pico/references/proteksi-rilis-sentinel.md dan sentinel-contract.json dari ipalalloi/model-kerja-ai):
1. Registry Aplikasi & Domain Binding (app_id, allowed_domains[], status active|maintenance|suspended, catatan SLA transparan).
2. Penerbit Signed License Lease Ed25519 (Private Key HANYA di luar public_html/Git; cache klien TTL 24-72 jam + grace period 48 jam anti-SPOF).
3. Penerbit & Pencabut X-PiGO-Agent-Token (Ed25519, TTL 15-60 menit, scope sempit: health/uat_read/diagnostics, opsional ip_cidr, tercatat ke audit_logs).
4. Modul Auto-Sync Model Kerja: tarik https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/sentinel-contract.json (cron harian / tombol manual / webhook push ber-HMAC), validasi skema JSON, simpan ke cache privat lokal, dan tampilkan versi + SHA256 PiGO terbaru di dashboard.

Kunci docs/01_RANCANGAN_ADR.md, docs/02_PRD_SRS.md (REQ-xxx), dan docs/03_DIAGRAMS.md (Mermaid) lebih dulu sebelum menulis kode MVP.
```

---

## 2. Arsitektur Auto-Sync 2-Lapis (`model-kerja-ai` ↔ Proyek Sentinel)

### Lapis 1 — *Runtime Data Sync* (Otomatis Tanpa Deploy Ulang)
Setiap kali `sync_framework.ps1` dijalankan di `model-kerja-ai`, berkas [`sentinel-contract.json`](../sentinel-contract.json) otomatis diperbarui dengan `framework_version`, `release_sha256`, `updated_at`, URL installer lintas-OS, serta aturan token & header terbaru.

Proyek Sentinel (`irfan.palalloi.web.id`) cukup menjalankan cron harian (atau tombol **Sync Now** / webhook push GitHub ber-HMAC):
1. `GET https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main/sentinel-contract.json` (timeout 10 detik, verifikasi `schema_version == "1.0"`).
2. Simpan hasil valid ke `storage/app/private/pigo-contract.json` (mode `0600`, di luar `public/`).
3. Jika fetch gagal, tetap pakai cache valid terakhir (*fail-safe anti-SPOF*).

Dengan mekanisme ini, **setiap perubahan versi, SHA256, standar header, atau aturan TTL token di `model-kerja-ai` langsung terpantul di Sentinel tanpa deploy ulang kode.**

### Lapis 2 — *Governance Auto-Sync* (Workflow GitHub Actions Siap Pakai)
Salin berkas berikut ke `.github/workflows/sync-pigo.yml` di repo `ipalalloi/pigo-sentinel-hub` agar aturan & skill repo Sentinel selalu ikut mutakhir lewat PR otomatis:

```yaml
name: Sync PiGO Framework
on:
  schedule:
    - cron: '0 2 * * 1' # Setiap Senin 02:00 UTC
  workflow_dispatch:

permissions:
  contents: write
  pull-requests: write

jobs:
  sync-pigo:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Pull latest PiGO contract, rules & skills
        run: |
          BASE="https://raw.githubusercontent.com/ipalalloi/model-kerja-ai/main"
          curl -fsSL "$BASE/sentinel-contract.json" -o sentinel-contract.json
          curl -fsSL "$BASE/AGENTS.md" -o AGENTS.md
          mkdir -p .agents/skills
          curl -fsSL "https://github.com/ipalalloi/model-kerja-ai/archive/refs/heads/main.tar.gz" -o /tmp/pigo.tar.gz
          tar -xzf /tmp/pigo.tar.gz -C /tmp
          cp -r /tmp/model-kerja-ai-main/skills/* .agents/skills/
          rm -rf /tmp/pigo.tar.gz /tmp/model-kerja-ai-main
      - name: Open PR if updated
        run: |
          if [ -n "$(git status --porcelain)" ]; then
            git config user.name "pigo-sync-bot"
            git config user.email "bot@users.noreply.github.com"
            BR="chore/sync-pigo-$(date +%Y%m%d)"
            git checkout -b "$BR"
            git add sentinel-contract.json AGENTS.md .agents/skills/
            git commit -m "chore(pigo): sync rules, skills & sentinel-contract.json"
            git push -u origin "$BR"
            gh pr create --title "chore(pigo): sync PiGO Framework" --body "Pembaruan otomatis dari ipalalloi/model-kerja-ai (sentinel-contract.json, AGENTS.md, .agents/skills/)."
          fi
        env:
          GH_TOKEN: ${{ secrets.GITHUB_TOKEN }}
```

---

## 3. Aturan Keamanan Wajib Proyek Sentinel
1. **Private Key Ed25519** tidak pernah masuk Git, `.env.example`, atau `public_html/`; simpan di path privat server (`0600`).
2. **MFA/TOTP wajib** untuk login Owner/Admin di `irfan.palalloi.web.id`.
3. **Transparansi SLA:** mekanisme `active`/`maintenance` wajib dijelaskan di kontrak/dokumentasi klien (bukan *hidden backdoor*).
4. **Hard Boundary:** seluruh promosi/deploy live ke `irfan.palalloi.web.id` wajib menunggu persetujuan eksplisit **`OWNER GO`**.
