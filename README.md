# Tugas Rutin 3 — Kalkulator IP Semester (Console)

## 1. Identitas Mahasiswa

- **Nama:** Farizky Aulia Lubis
- **NIM:** 4243250035
- **Program Studi:** Ilmu Komputer
- **Mata Kuliah:** Pemrograman Mobile

---

## 2. Tangkapan Layar Sesi Program

![Sesi Program Gagal](screenshots/gagal.png)

![Hasil KHS](screenshots/hasil_khs.png)

---

## 3. Penjelasan Higher-Order Function dan Error Handling

Program ini menerapkan *higher-order function* pada dua fungsi utama, yaitu `hitungIp` dan `cetakKhs`. Di dalam fungsi `hitungIp`, method `fold` digunakan dengan fungsi anonim untuk menjumlahkan seluruh SKS serta menghitung total nilai berbobot (`sks * bobot`) sebagai dasar perhitungan IP semester. Sementara itu, pada fungsi `cetakKhs`, method `sort` menerima fungsi pembanding `(a, b) => b.bobot.compareTo(a.bobot)` untuk mengurutkan daftar mata kuliah dari nilai tertinggi ke terendah ketika parameter `urutkan` bernilai `true`. Selain itu, `fold` kembali dipakai untuk menghitung total SKS, sedangkan `where` dan `map` digunakan untuk menyaring mata kuliah dengan bobot kurang dari 2 yang perlu diperbaiki.

Untuk *error handling*, validasi input dipisahkan ke dalam fungsi `validasiSks` dan `bobot`. Apabila input SKS berada di luar rentang 1–6 atau nilai huruf bukan A–E, kedua fungsi tersebut melempar `FormatException` menggunakan `throw`. Pengecualian ini kemudian ditangkap di dalam fungsi `main` melalui blok `try`, `on FormatException`, dan `catch`, sehingga data yang salah langsung diabaikan tanpa menghentikan perulangan input.

---

## 4. Pernyataan Penggunaan AI

Dalam pengerjaan tugas ini, saya menggunakan bantuan asisten AI (Google Antigravity) untuk membantu menyusun struktur program Kalkulator IP Semester pada `bin/kalkulator_ip.dart` dan `lib/kalkulator_ip.dart`, menulis unit test pada `test/kalkulator_ip_test.dart`, serta melengkapi dokumentasi pada `README.md`. Seluruh alur program, penggunaan *higher-order function*, dan mekanisme *error handling* telah saya uji dan pahami.
