# Katalog skill pihak ketiga yang sudah diaudit

Cek katalog ini sebelum mengaudit. Audit ulang hanya bila repo berganti versi besar, atau bila ada masalah baru di log yang mungkin dijawabnya. Prosedurnya ada di `audit-skill.md`.

Keputusan: **adopsi** (dipasang), **adaptasi** (gagasan atau teks diambil ke PiGO/PICO dengan atribusi), **pakai yang terpasang**, **tolak**, **tunda** (butuh data).

| Kandidat | Sumber | Audit | Keputusan | Alasan |
| --- | --- | --- | --- | --- |
| `Harrypatria/senior-fde` (11 Agent Skills) | github.com/Harrypatria/senior-fde | 2026-12-30 | adaptasi | Pola *spec-before-code* & keterlacakan (`BRD/SRD/UML` → kode) sangat tepat; diadaptasi ke `sdlc-multi-lane.md` & template `docs/`. Tidak dipasang via `npx senior-fde` agar tidak menambah 11 prompt global & bloat ERP luar |
| `FarhanMuhammadS/kumpulan-template-prd` | github.com/FarhanMuhammadS/kumpulan-template-prd | 2026-12-30 | tolak (tidak terakses publik) | Repo tidak ditemukan di penelusuran publik (kemungkinan privat/dihapus/ganti nama); diganti template lokal lean `docs/02_PRD_SRS.md` & `docs/03_DIAGRAMS.md` |
| `thedotmack/claude-mem` | github.com/thedotmack/claude-mem (Apache-2.0) | 2026-12-30 | tolak pemasangan, adaptasi konsep | **Melanggar `audit-skill.md`**: telemetri PostHog **aktif bawaan**, pasang hook `SessionStart` + worker latar `~/.claude-mem`, auto-update harian, & catatan audit keamanan atas unduhan paket `uvx` tanpa pin hash. Konsep *handoff terkompresi* diadaptasi tanpa daemon ke *Lane Handoff Card* di `claude/STATUS.md` |
| `K-Dense-AI/scientific-agent-skills` | github.com/K-Dense-AI/scientific-agent-skills (MIT) | 2026-12-30 | adaptasi selektif | 170+ skill berat dominan bioinformatika/kimia/obat; pemasangan massal akan membanjiri konteks. Hanya pola `SKILL.md` + skrip deterministik lokal yang diadaptasi untuk `riset-dan-literatur.md` |
| `andycungkrinx91/konoha` | github.com/andycungkrinx91/konoha (MIT sejak v2.2.26; v2.2.20–25 Apache-2.0) | 2026-12-30 (ulang) | adaptasi | Arsitektur LangGraph + SQLite FTS5 terlalu berat & tumpang tindih dengan `run_workflow` & `Orchestrator` bawaan Antigravity. Hanya daftar perintah wajib tanya & disiplin anggaran token per giliran yang dipertahankan |
| Google `DESIGN.md` & Awesome `DESIGN.md` | github.com/google-labs-code/design.md & VoltAgent/awesome-design-md | 2026-12-23 | adaptasi | Spesifikasi `DESIGN.md` (token YAML + rasional desain) diadopsi ke template proyek & `desain-ui-antislop.md` tanpa paket npm global |
| Impeccable (`pbakaus/impeccable`) | github.com/pbakaus/impeccable / impeccable.style | 2026-12-23 | adaptasi | Aturan deteksi deterministik anti-UI-slop disarikan ke `desain-ui-antislop.md`; CLI `npx impeccable` tidak dipasang |
| Android CLI, Device Hub & Compose Preview | plugin resmi `android-cli-plugin` Google Antigravity | 2026-12-23 | pakai yang terpasang | Sudah terpasang resmi untuk build/uji Android, AVD mirroring, `android layout/screen`, & render `@Preview` Jetpack Compose |
| Google Stitch Design | plugin resmi `antigravity-plugins-official/plugin/stitch` | 2026-12-23 | tunda (opsional resmi) | Plugin first-party Google untuk eksplorasi kanvas UI live bila dibutuhkan mockup visual baru |
| Anthropic `frontend-design` & `Leonxlnx/taste-skill` / `uizze.com` | github.com/anthropics & leonxlnx/taste-skill | 2026-12-30 (cek ulang) | adaptasi | Prinsip tipografi tajam, spasi konsisten, & anti-template SaaS generik sudah terintegrasi penuh di `desain-ui-antislop.md` (tidak perlu pasang ulang) |
| ThinkUI (`thinkui.xyz`) | server MCP pihak ketiga referensi UI | 2026-12-23 | tolak | Menambah ketergantungan MCP eksternal; `DESIGN.md` lokal sudah mencukupi & bebas risiko jaringan/token |
| Galeri inspirasi web (`jiro.build`, `header.design`, `land-book.com`, `godly.website`, `recent.design`, `outclass.design`, `diddydesign.com`) | situs katalog visual publik | 2026-12-30 (cek ulang) | tolak (bukan skill) | Hanya katalog visual manusia; dilarang di-*scrape* otomatis oleh agen agar hemat kuota & aman hak cipta |
| Pustaka efek animasi/komponen React spesifik (`react-bits`, `magicui`, `gsap-skills`, `scroll-world`, `canvas-ui`, `dimensional-drawing`, `nexu-io/open-design`, `Nutlope/hallmark`) | berbagai repo GitHub | 2026-12-23 | tolak | Terikat React/animasi dekoratif berat yang membebani performa layanan publik/kampus |
| Elephant-Goldfish Model | github.com/google/elephant-goldfish-model (Apache-2.0) | 2026-11-20 | adaptasi | Tinjauan mata segar (inti verifikasi). Plugin tidak dipasang: alurnya berhenti per bagian |
| humanizer-id | github.com/apissaj/humanizer-id (MIT) | 2026-11-20 | adaptasi | Kaidah kebahasaan di `kaidah-akademik.md` bagian 6 |
| andrej-karpathy-skills | github.com/forrestchang/andrej-karpathy-skills | 2026-11-20 | adaptasi | Prinsip perubahan terfokus di `coding.md` (tanpa berkas LICENSE) |
| superpowers | github.com/obra/superpowers (MIT) | 2026-11-07 | adaptasi | Gerbang verifikasi berbasis bukti di `coding.md` |
| Ponytail | github.com/DietrichGebert/ponytail (MIT) | 2026-11-07 | adaptasi | Perubahan terkecil yang lengkap di `coding.md` |
| design-critique, accessibility-review, ux-copy | plugin `design` yang terpasang di akun Claude | 2026-11-20 | pakai yang terpasang | Gerbang antarmuka di adaptor Claude |
| anti-slop (`/antislop`), `unslop`, `jakubkrehel/skills`, `ui-ux-pro-max` | berbagai repo GitHub | 2026-12-23 | tolak | Menulis penunjuk permanen / terlalu besar; intisari UI sudah tercakup di `DESIGN.md` + `desain-ui-antislop.md` |
| uxuiprinciples agent-skills | github.com/uxuiprinciples/agent-skills | 2026-11-20 | tolak | Tanpa LICENSE; menawarkan API berbayar |
| chrome-devtools-mcp | github.com/ChromeDevTools/chrome-devtools-mcp (Apache-2.0) | 2026-11-20 | tolak | Statistik pemakaian aktif bawaan; subagen `browser` bawaan sudah mencukupi |
| paper-orchestra | github.com/google-research/paper-orchestra (Apache-2.0) | 2026-11-20 | tolak | Menulis makalah otomatis & mengirim bahan mentah ke API luar |
| dream-loop, MengTo/Skills, hairline, skill Emil Kowalski, REA, fil.design | berbagai | 2026-12-23 | tolak | Demo visual/3D/animasi pemasaran di luar cakupan aplikasi enterprise/akademik |
| AutoGPT, prompts.chat, cc-switch, system-prompts-and-models-of-ai-tools | berbagai | 2026-11-20 | tolak | Platform otonom liar, pengelola kredensial, dan instruksi sistem bocor |
| Skills over MCP & Claude Ship/Approvals/PR Steward | fitur beta Claude / Team | 2026-12-03 | tunda | Dikaji ulang bila pindah ke paket Team |
| OWASP MCP Security Cheat Sheet | cheatsheetseries.owasp.org (CC BY-SA 4.0) | 2026-12-03 | adaptasi | Audit skema definisi alat MCP, cakupan token sempit, & Workspace Trust (`audit-skill.md`) |
