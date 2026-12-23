# Katalog skill pihak ketiga yang sudah diaudit

Cek katalog ini sebelum mengaudit. Audit ulang hanya bila repo berganti versi besar, atau bila ada masalah baru di log yang mungkin dijawabnya. Prosedurnya ada di `audit-skill.md`.

Keputusan: **adopsi** (dipasang), **adaptasi** (gagasan atau teks diambil ke PiGO/PICO dengan atribusi), **pakai yang terpasang**, **tolak**, **tunda** (butuh data).

| Kandidat | Sumber | Audit | Keputusan | Alasan |
| --- | --- | --- | --- | --- |
| Google `DESIGN.md` & Awesome `DESIGN.md` | github.com/google-labs-code/design.md & VoltAgent/awesome-design-md | 2026-12-23 | adaptasi | Spesifikasi `DESIGN.md` (token YAML + rasional desain) diadopsi ke template proyek & `desain-ui-antislop.md` tanpa memasang paket npm global |
| Impeccable (`pbakaus/impeccable`) | github.com/pbakaus/impeccable / impeccable.style | 2026-12-23 | adaptasi | Aturan deteksi deterministik anti-UI-slop (kontras, tabular-nums, anti nested-cards, anti gradien klise) disarikan ke `desain-ui-antislop.md`; CLI `npx impeccable` tidak dipasang agar tidak menginjeksi 20+ command & bloat konteks |
| Android CLI, Device Hub & Compose Preview | plugin resmi `android-cli-plugin` Google Antigravity | 2026-12-23 | pakai yang terpasang | Sudah terpasang resmi di Antigravity untuk membuat/menguji aplikasi Android, AVD mirroring, `android layout/screen`, & render `@Preview` Jetpack Compose |
| Google Stitch Design | plugin resmi `antigravity-plugins-official/plugin/stitch` | 2026-12-23 | tunda (opsional resmi) | Plugin first-party Google untuk eksplorasi kanvas UI live; hanya diaktifkan bila pemilik mengerjakan eksplorasi mockup visual baru |
| Anthropic `frontend-design` & `leonxlnx/taste-skill` / `uizze.com` | github.com/anthropics & leonxlnx/taste-skill | 2026-12-23 | adaptasi | Prinsip tipografi tajam, spasi konsisten, dan penghindaran template SaaS generik sudah terintegrasi di `desain-ui-antislop.md` |
| ThinkUI (`thinkui.xyz`) | server MCP pihak ketiga referensi UI | 2026-12-23 | tolak | Menambah koneksi MCP eksternal pihak ketiga padahal spesifikasi lokal `DESIGN.md` sudah mencukupi dan bebas risiko jaringan/token |
| Galeri inspirasi web (`jiro.build`, `header.design`, `land-book.com`, `godly.website`, `recent.design`, `outclass.design`, `diddydesign.com`) | situs katalog visual publik | 2026-12-23 | tolak (bukan skill) | Hanya katalog inspirasi visual manusia; dilarang di-scrape otomatis oleh agen agar tidak memboroskan kuota browser/token dan menghindari isu hak cipta aset |
| Pustaka efek animasi/komponen React spesifik (`react-bits`, `magicui`, `gsap-skills`, `scroll-world`, `canvas-ui`, `dimensional-drawing`, `nexu-io/open-design`, `Nutlope/hallmark`) | berbagai repo GitHub | 2026-12-23 | tolak | Terikat stack React/animasi dekoratif berat yang membebani performa layanan publik/kampus dan berisiko menambah dependensi tak perlu |
| Elephant-Goldfish Model | github.com/google/elephant-goldfish-model (Apache-2.0) | 2026-11-20 | adaptasi | Tinjauan mata segar (inti verifikasi). Plugin tidak dipasang: alurnya berhenti per bagian untuk masukan |
| humanizer-id | github.com/apissaj/humanizer-id (MIT) | 2026-11-20 | adaptasi | Kaidah kebahasaan di `kaidah-akademik.md` bagian 6. Tidak dipasang: besar & menulis ke konfigurasi global |
| andrej-karpathy-skills | github.com/forrestchang/andrej-karpathy-skills | 2026-11-20 | adaptasi | Satu prinsip perubahan terfokus di `coding.md`. Tidak dipasang: tanpa berkas LICENSE |
| superpowers | github.com/obra/superpowers (MIT) | 2026-11-07 | adaptasi | Gerbang verifikasi berbasis bukti di `coding.md` |
| Ponytail | github.com/DietrichGebert/ponytail (MIT) | 2026-11-07 | adaptasi | Perubahan terkecil yang lengkap di `coding.md` |
| konoha | github.com/andycungkrinx91/konoha (MIT) | 2026-11-07 | adaptasi | Daftar perintah berisiko yang wajib ditanyakan. Tidak dipasang: menulis konfigurasi global & bot Telegram |
| design-critique, accessibility-review, ux-copy | plugin `design` yang terpasang di akun Claude | 2026-11-20 | pakai yang terpasang | Gerbang antarmuka di adaptor Claude |
| anti-slop (`/antislop`) & `unslop` | github.com/miqdadbadjuber/anti-slop & heydamir/unslop | 2026-11-20 | tolak | Installer menulis penunjuk yang dimuat setiap sesi; intisarinya sudah dicakup di `desain-ui-antislop.md` |
| jakubkrehel/skills & ui-ux-pro-max (`nextlevelbuilder`) | github.com/jakubkrehel/skills & nextlevelbuilder/ui-ux-pro-max-skill | 2026-12-23 | tolak | `ui-ux-pro-max` sangat besar & bergantung skrip luar; kebutuhan aturan UI sudah dipenuhi oleh `DESIGN.md` + `desain-ui-antislop.md` |
| uxuiprinciples agent-skills | github.com/uxuiprinciples/agent-skills | 2026-11-20 | tolak | Tanpa berkas LICENSE; README menawarkan API berbayar |
| chrome-devtools-mcp | github.com/ChromeDevTools/chrome-devtools-mcp (Apache-2.0) | 2026-11-20 | tolak | Statistik pemakaian aktif bawaan; subagen `browser` bawaan Antigravity sudah mencukupi |
| paper-orchestra | github.com/google-research/paper-orchestra (Apache-2.0) | 2026-11-20 | tolak | Menulis makalah otomatis dan mengirim bahan mentah ke model lain lewat API key |
| dream-loop, MengTo/Skills, hairline, skill Emil Kowalski, REA, fil.design | berbagai | 2026-12-23 | tolak | Untuk demo visual, 3D, dan animasi pemasaran; di luar cakupan aplikasi enterprise/akademik kita |
| AutoGPT, prompts.chat, cc-switch, system-prompts-and-models-of-ai-tools | berbagai | 2026-11-20 | tolak | Platform otonom liar, pengelola kredensial, dan instruksi sistem bocor |
| Skills over MCP & Claude Ship/Approvals/PR Steward | fitur beta Claude / Team | 2026-12-03 | tunda | Dikaji ulang bila dibutuhkan server MCP baru atau migrasi paket Team |
| OWASP MCP Security Cheat Sheet | cheatsheetseries.owasp.org (CC BY-SA 4.0) | 2026-12-03 | adaptasi | Audit skema definisi alat MCP, cakupan token sempit, & Workspace Trust (`audit-skill.md`) |
