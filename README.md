# 🕯️ Kotak Masa Depan

Website time capsule digital untuk pasangan LDR.  
Tulis surat, tentukan tanggal, dan tunggu saat yang tepat untuk membukanya.

---

## 📁 Struktur File

```
kotak-masa-depan/
├── index.html     — Halaman login/daftar
├── app.html       — Dashboard utama (tulis & lihat surat)
├── open.html      — Halaman buka surat (animasi amplop)
├── vercel.json    — Konfigurasi deploy Vercel
└── schema.sql     — Setup database Supabase
```

---

## 🚀 Cara Deploy

### 1. Setup Supabase
1. Buka [supabase.com](https://supabase.com) → masuk ke project-mu
2. Pergi ke **SQL Editor**
3. Copy-paste isi `schema.sql` → klik **Run**
4. Pastikan tabel `letters` sudah terbuat

### 2. Deploy ke Vercel
```bash
# Install Vercel CLI (jika belum)
npm i -g vercel

# Masuk ke folder project
cd kotak-masa-depan

# Deploy!
vercel --prod
```

Atau drag & drop folder ke [vercel.com/new](https://vercel.com/new) langsung dari browser.

---

## ✨ Fitur

- **Auth** — Register & login via Supabase Auth
- **Tulis Surat** — Judul, isi, tanggal buka, untuk siapa
- **Kotak Surat** — Lihat semua suratmu (tersegel/siap dibuka/sudah dibuka)
- **Dari Dia** — Lihat surat dari pasanganmu (jika for_type = 'both')
- **Animasi Amplop** — Saat pertama kali dibuka, ada animasi segel wax
- **Sparkle Effect** — Confetti saat surat terbuka

---

## 💡 Tips Penggunaan Berdua

1. Kalian berdua daftar akun masing-masing
2. Saat nulis surat, pilih **"Untuk Kita Berdua"** agar pasangan bisa melihat
3. Atau tulis email pasangan di kolom penerima (fitur bisa ditambah)
4. Surat akan terkunci hingga tanggal yang kalian tentukan
5. Saat waktunya tiba, buka bareng-bareng! 🎉

---

## 🛠️ Tech Stack

- **Frontend**: HTML/CSS/JS murni (no framework)
- **Backend/DB**: Supabase (Auth + PostgreSQL)
- **Deploy**: Vercel (static hosting)
- **Font**: Cormorant Garamond + DM Mono
