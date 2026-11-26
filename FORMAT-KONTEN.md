# Format konten otomatis LACOS Threads

Konten ditulis oleh Claude (rutin cloud "LACOS: konten Threads") lalu dimasukkan dengan:

```
python3 jalankan.py periksa-konten kerja/konten-baru.json   # cek dulu
python3 jalankan.py tambah-konten kerja/konten-baru.json    # terbitkan
```

File berisi satu objek JSON atau array objek:

```json
{
  "jenis": "tips",
  "teks": "Bagian pertama (maks 500 karakter). Ini yang tampil di beranda.",
  "lanjutan": ["Bagian ke-2 (opsional, dibalas berantai sebagai utas)"],
  "topik": "Signage",
  "link": "https://lacosindonesia.com/layanan/neon-box",
  "sumber": [
    {"judul": "Neon Box | LACOS", "url": "https://lacosindonesia.com/layanan/neon-box", "media": "lacosindonesia.com", "tanggal": "2026-11-26"}
  ],
  "catatan": "harga neon box dicek di beranda 26 Nov",
  "jadwal": "2026-11-27 09:00"
}
```

| Kolom | Wajib | Aturan |
|---|---|---|
| `jenis` | ya | `tanya`, `tips`, `harga`, `kebijakan`, `portofolio`, `santai` (lihat PERSONA.md) |
| `teks` | ya | ≤ 500 karakter (emoji dihitung sesuai byte UTF-8). Tanpa `#`. Maks 2 emoji untuk seluruh utas. |
| `lanjutan` | tidak | Daftar teks, masing-masing ≤ 500. Total maks 6 bagian. Pakai hanya jika memang perlu. |
| `topik` | tidak | Topik Threads **satu kata** (spasi dirusak Threads), tanpa titik dan `&`. Mis. Reklame, Signage, NeonBox, UMKM, Promosi, PajakReklame. Bawaan: "Reklame". |
| `link` | tidak | Satu URL kartu pratinjau. Biasanya halaman layanan LACOS yang cocok (soft selling) atau sumber utama aturan. |
| `gambar` | tidak | URL publik https ke .jpg/.jpeg/.png, untuk `portofolio` (foto dari media.lacosindonesia.com/portfolio/...). Post bergambar tidak memakai polling dan kartu link. |
| `sumber` | ya* | Halaman yang benar-benar dibuka saat riset. *Boleh kosong hanya untuk `tanya` dan `santai` tanpa angka. |
| `catatan` | tidak | Catatan verifikasi untuk pemilik akun (tidak diterbitkan). |
| `polling` | tidak | 2-4 pilihan, masing-masing 1-25 karakter. Hanya di bagian pertama. Kalau ada polling, kartu `link` tidak dipasang (aturan Threads). |
| `jadwal` | tidak | Waktu WIB `YYYY-MM-DD HH:MM`. Kosong = terbit sekarang (mode langsung). |

Sistem menolak teks yang terdengar seperti AI atau brosur: tanda pisah panjang (— –), frasa template
("mari kita", "tidak hanya", "kesimpulannya", "tunggu apa lagi", "solusi terbaik", dll.), daftar berpoin/bernomor,
dan teks tebal. Bagian lanjutan tidak perlu diberi nomor (1/3): Threads menampilkannya sendiri.
Batas konten otomatis per hari: `konten.maks_otomatis_per_hari` di `pengaturan.json`.

Setiap post diakhiri soft selling (PERSONA.md). Jangan pernah menyebut AI di teks.
