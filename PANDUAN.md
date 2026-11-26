# LACOS Threads — akun @lacos.advertising

Akun Threads **@lacos.advertising** (LACOS Advertising, Madiun) dijalankan otomatis 24 jam: ngobrol dan tanya-jawab
dengan pengguna Threads soal bahan promosi, harga, tips, aturan reklame, dan portofolio, selalu ditutup soft selling.
Suaranya profesional, suka bercanda, ramah (lihat `PERSONA.md`). Foto profil dan bio tidak diubah.
Semua lewat **Threads API resmi Meta**. Tidak memakai LLM lokal (Ollama/Voz.AI): tulisan dibuat oleh Claude.

```
 AKTIF 24 JAM, LAPTOP MATI PUN JALAN (rutin cloud Claude, akun Lacos IT)
 tiap jam :20, jaga ±50 menit      "LACOS: balas komentar & tanggapan"
     -> terbitkan post terjadwal, balas komentar dalam ±1-2 menit, sembunyikan spam,
        draf tanggapan untuk utas orang lain (disalin-tempel dari panel)
 07 09 11 13 15 17 19 21 WIB       "LACOS: konten Threads" -> 1 post per slot
 Kelola: https://claude.ai/code/routines

 DI LAPTOP (opsional)
 kapan saja   Panel-LACOS.bat (127.0.0.1:3230) -> ketik sendiri, foto, polling, salin tanggapan
```

Data (antrian, komentar yang sudah ditangani, titipan) disimpan satu file per item di `data\` dan ikut repo GitHub
privat **ovozgame/lacos-threads**, jadi laptop dan cloud saling tahu. Token Threads hanya masuk repo dalam bentuk
terenkripsi (`cloud\token.enc`); kuncinya di `rahasia\kunci-cloud.txt` (tidak ikut GitHub).

## Aplikasi Meta
Memakai aplikasi Meta yang sama dengan Marcoharja ("Marcoharja Panel", Threads app id 28806508195718205):
@lacos.advertising ditambahkan sebagai **Threads Tester**, lalu token dibuat lewat *User Token Generator*.
Token berlaku 60 hari dan diperpanjang otomatis oleh rutin cloud. Jangan hapus aplikasi itu.
Membalas utas orang asing dan membaca mention dari akun lain butuh *App Review* Meta; sebelum itu, tanggapan ke
utas orang lain dibuat sebagai draf di panel (tab *Tanggapan utas*) untuk disalin-tempel.

## Pemakaian sehari-hari
Bilang ke Claude di chat, misalnya:
- "titip topik: promo plakat wisuda" → masuk titipan untuk konten berikutnya
- "post foto portofolio neon box Kebab Nusantara sekarang"
- "tanggapi utas ini: <link>" → draf tanggapan di panel
- "mode setujui dulu" → konten otomatis menunggu persetujuan di panel
- "gimana performa LACOS Threads minggu ini?" → `lacos riwayat --statistik`

Atau buka **panel** (`Panel-LACOS.bat`): Tulis (teks, foto, polling, jadwal), Antrian, Komentar, Tanggapan utas,
Akun & pengaturan. Perintah terminal: `lacos bantuan`.

## Aturan penting
- Harga hanya yang tercantum di lacosindonesia.com (dicek ulang tiap kali), selebihnya diarahkan ke
  lacosindonesia.com/estimasi atau WA 0818-0339-0888. Tidak ada diskon/promo karangan.
- Tidak menyebut AI. Pertanyaan "ini bot?" tidak dibahas, diarahkan ke WhatsApp tim.
- Tidak menjelekkan kompetitor, tidak politik praktis, tidak SARA.
- Jangan pakai akun lain untuk like/repost massal (manipulasi engagement melanggar aturan Meta).

## Kalau ada masalah
- "Token bermasalah" → buat token baru di User Token Generator lalu `lacos token TOKEN` + `lacos kunci-cloud`.
- Post berstatus *gagal: proses terputus* → cek di Threads apakah sudah terbit; kalau belum, setujui ulang di panel.
- Post yang sudah terbit dihapus/diedit langsung di aplikasi Threads.
