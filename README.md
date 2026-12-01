# pm-tugas-06-4241250014
Tugas Rutin 6: Aplikasi Wisata Sumatera Utara (Responsif & Multi-Screen) oleh Qatrunnada Athirah Herdiyanto (4241250014), kelas PSIK 24C.

Aplikasi panduan 8 destinasi wisata Sumatera Utara (Danau Toba, Bukit Lawang, Berastagi, Istana Maimun, dan lainnya) yang tampil baik di ponsel dan tablet. Harga tiket hanya data contoh.

## Cara menjalankan
```bash
flutter pub get
flutter run -d chrome
flutter analyze
flutter test
```
Untuk menguji ukuran layar, jalankan di Chrome lalu ubah lebar jendela. URL langsung juga dapat dicoba, misalnya `/#/destinasi/2` dan `/#/destinasi/99` (tidak ditemukan).

## Tangkapan layar
Pengujian dilakukan dengan mengatur ukuran viewport di Chrome DevTools:
ponsel (Samsung Galaxy A55), tablet (iPad Mini, potret), dan layar lebar (desktop).

| Halaman | Ponsel | Tablet | Layar lebar |
|---------|--------|--------|-------------|
| Daftar | ![daftar ponsel](screenshot/daftar_ponsel.png) | ![daftar tablet](screenshot/daftar_tablet.png) | ![daftar desktop](screenshot/daftar_desktop.png) |
| Detail | ![detail ponsel](screenshot/detail_ponsel.png) | ![detail tablet](screenshot/detail_tablet.png) | ![detail desktop](screenshot/detail_desktop.png) |

## Penerapan spesifikasi
1. **Model:** `Destinasi` (nama, lokasi, kategori, deskripsi, tiket, ikon, warna) dengan 8 data. Tiket `null` berarti gratis.
2. **Grid responsif:** `LayoutBuilder` menentukan kolom: 2 (< 600 dp), 3 (< 900 dp), 4 (< 1200 dp), 5 (>= 1200 dp).
3. **Detail dengan go_router:** rute `/destinasi/:id`. ID dibaca dengan `int.tryParse`; ID tidak dikenal menampilkan halaman "Destinasi tidak ditemukan".
4. **Detail responsif:** < 700 dp tersusun vertikal (`ListView`), >= 700 dp berdampingan (`Row` + `Expanded`). Label kategori ditumpuk di atas gambar dengan `Stack`.
5. **Kerangka navigasi:** dua tab (Jelajah, Tentang) memakai `StatefulShellRoute`; `NavigationBar` pada lebar < 840 dp dan `NavigationRail` pada >= 840 dp.
6. **Tanpa overflow:** teks panjang memakai `maxLines` + `ellipsis` atau `Expanded`; widget test memeriksa lebar 360 sampai 1280 dp.

## Keputusan responsif
Saya memakai dua alat ukur untuk dua keputusan yang berbeda. MediaQuery.sizeOf saya pakai di KerangkaNavigasi karena yang diputuskan di sini berlaku untuk seluruh aplikasi: kalau lebar layar 840 dp ke atas, navigasi berupa NavigationRail di samping, kalau lebih kecil memakai NavigationBar di bawah. Angka 840 saya ambil dari modul (window size class expanded Material 3). Sedangkan LayoutBuilder saya pakai untuk keputusan di dalam halaman, karena yang dihitung adalah ruang yang benar-benar tersedia untuk widget itu. Di halaman daftar, grid memakai 2 kolom kalau lebar di bawah 600 dp, 3 kolom sampai 899 dp, 4 kolom sampai 1199 dp, dan 5 kolom di atasnya. Saya mengujinya di Chrome dengan tiga ukuran: Samsung Galaxy A55 (2 kolom, navigasi di bawah, detail vertikal), iPad Mini potret 768 dp (3 kolom, navigasi masih di bawah, detail berdampingan karena sudah di atas 700 dp), dan jendela desktop (NavigationRail muncul, grid 5 kolom). Karena rail memakan sekitar 80 dp, LayoutBuilder otomatis menghitung sisa lebarnya. Teks panjang saya beri maxLines dan ellipsis supaya tidak overflow.

## Kendala & Solusi
1. **Kendala:** Awalnya saya bingung bagaimana cara melihat tampilan di HP dan tablet, soalnya aplikasinya cuma dijalankan di laptop dan tidak di-deploy.
   **Solusi:** Saya jalankan aplikasinya di Chrome dengan `flutter run -d chrome`, lalu buka DevTools (F12) dan aktifkan device toolbar (Ctrl+Shift+M). Dari situ ukuran layar bisa diganti ke Samsung Galaxy A55 untuk ponsel, iPad Mini untuk tablet, dan jendela penuh untuk desktop. Tangkapan layarnya juga saya ambil dari situ.
2. **Kendala:** Saya sempat bingung file mana saja yang harus ada di folder `lib`, karena kodenya dipecah jadi beberapa file.
   **Solusi:** Saya buat lima file di `lib`: `main.dart`, `data.dart`, `halaman_daftar.dart`, `halaman_detail.dart`, dan `halaman_tentang.dart`, dengan nama yang sama persis seperti yang di-import di `main.dart`, lalu saya cek lagi supaya tidak ada yang kosong.

## Pernyataan Penggunaan AI
Saya menggunakan AI untuk membantu menyusun kode, widget test, dan draf README. Saya sudah menjalankan, menguji, dan memahami kode serta penjelasan tersebut.