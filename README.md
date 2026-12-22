<p align="center">
  <img src="assets/logo.svg" alt="AdminRapi Chat logo" width="640">
</p>

<h1 align="center">AdminRapi Chat</h1>
<p align="center"><strong>Chat pembeli ramai, balasan tetap rapi.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-prototype%20wave%202-6D28D9">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Prototipe dalam pengembangan — Wave 2.** Generator draft balasan berbasis katalog/FAQ sedang dibangun dan di-QA. AI chat asli dan integrasi WhatsApp resmi belum terhubung; belum ada user atau penjualan. **Catatan brand: nama AdminRapi adalah working title yang sedang ditinjau ulang karena potensi clash brand** (cek brand 22 Des 2026 menemukan akun aktif dengan nama beririsan di kategori terkait) — nama final belum diputuskan dan tidak diklaim sebagai brand final.

Kode prototipe ada di `index.html` — satu file mandiri, buka langsung di browser, tanpa backend dan tanpa API key.

## Masalah

Pertanyaan pembeli yang berulang — harga, stok, ongkir, cara order — menghabiskan waktu admin seller. Balasan lambat membuat pembeli pindah, dan katalog serta FAQ tidak terpusat.

## Untuk siapa

Seller UMKM dengan chat jualan ramai yang adminnya kewalahan atau dibalas sendiri sampai malam.

## Flow MVP

1. Seller isi katalog produk dan FAQ toko sekali.
2. Tempel pertanyaan pembeli yang masuk.
3. Draft balasan rapi dibuat dari data katalog/FAQ toko.
4. Seller edit seperlunya lalu kirim sendiri — manusia tetap memegang kendali.

## Fitur & arah produk

- Draft balasan memakai harga/stok dari katalog toko, tidak mengarang.
- Rekap pertanyaan yang belum terjawab untuk melengkapi FAQ.
- Pasangan alami SuaraJadiOrder: chat masuk menjadi pesanan rapi.

## Roadmap

- [ ] Prototipe generator draft dari katalog + FAQ.
- [ ] Bundel dengan SuaraJadiOrder untuk seller yang sama.
- [ ] Integrasi resmi hanya lewat jalur API berizin — tanpa otomasi tidak resmi.

## Catatan stack produk ini

Prototipe: generator draft di browser dari data katalog/FAQ. Target: katalog per toko, model bahasa untuk draft, rekap pertanyaan.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | AdminRapi Chat (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Chat pembeli ramai, balasan tetap rapi. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#6D28D9` |
| Warna aksen | `#F472B6` |
| Warna latar lembut | `#F5F3FF` |
| Tipografi | Headline: Plus Jakarta Sans tebal. Body: Inter. Contoh chat memakai bubble dengan teks besar dan jelas. |
| Voice/tone | Bahasa Indonesia ramah seller, cepat dan to the point. Membantu admin, bukan menggantikan manusia. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.
