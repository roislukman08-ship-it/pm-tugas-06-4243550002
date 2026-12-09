# Tugas Rutin 6 Pemrograman Mobile: Aplikasi Wisata Sumatera Utara (Responsif & Multi-Screen)

## Identitas

- Nama: Muhammad Rois Lukman Damanik
- NIM: 4243550002
- Kelas: PSIK 24 C

## Deskripsi Singkat

Aplikasi panduan wisata Sumatera Utara yang tampil baik di ponsel maupun tablet. Aplikasi memuat tujuh destinasi dalam bentuk grid, halaman detail untuk tiap destinasi, halaman tips, dan halaman tentang. Jumlah kolom grid, susunan halaman detail, dan letak menu navigasi berubah mengikuti lebar layar.

## Fitur

- **Daftar destinasi.** Tujuh destinasi (Danau Toba, Bukit Lawang, Berastagi, Istana Maimun, Pulau Samosir, Air Terjun Sipiso-piso, Pantai Natal) ditampilkan dalam grid. Jumlah kolomnya satu, dua, tiga, atau empat, bergantung pada lebar ruang yang tersedia.
- **Halaman detail.** Dibuka lewat alamat `/destinasi/:id`. Di layar sempit gambar berada di atas dan info di bawah, di layar lebar keduanya berdampingan. Label kategori dan harga tiket ditumpuk di atas gambar memakai `Stack`.
- **Halaman tidak ditemukan.** Jika id di alamat tidak dikenal atau bukan angka, aplikasi menampilkan halaman "Destinasi tidak ditemukan" dengan tombol kembali ke daftar.
- **Navigasi tiga tab.** Tab Destinasi, Tips, dan Tentang berbagi satu kerangka navigasi. Di layar sempit tampil `NavigationBar` di bawah, di layar lebar tampil `NavigationRail` di samping. Setiap tab mengingat halamannya sendiri berkat `StatefulShellRoute`.
- **Halaman Tips.** Lima tips berwisata dalam bentuk daftar statis.
- **Halaman Tentang.** Header bertumpuk (`Stack` dan `Positioned`) dan informasi singkat tentang aplikasi.
- **Pengujian otomatis.** Satu widget test memastikan halaman detail terbuka setelah kartu pertama di daftar ditekan.

Batasan: data destinasi hanya contoh untuk tugas. Deskripsi dan harga tiket bukan informasi resmi pengelola, dan harganya bisa berbeda dengan kenyataan. Tampilan memakai ikon dan warna, bukan foto. Aplikasi belum punya fitur pencarian atau penyaringan, dan isi halaman Tips tidak berubah.

## Tangkapan Layar

| | Daftar | Detail |
|---|---|---|
| **Ponsel** | ![Daftar di ponsel](screenshot/daftar_ponsel.png) | ![Detail di ponsel](screenshot/detail_ponsel.png) |
| **Tablet** | ![Daftar di tablet](screenshot/daftar_tablet.png) | ![Detail di tablet](screenshot/detail_tablet.png) |

## Penjelasan Keputusan Responsif

Saya memakai dua alat ukur yang berbeda karena keputusannya berbeda tingkat. Untuk navigasi utama, `KerangkaNavigasi` membaca lebar seluruh layar lewat `MediaQuery.sizeOf(context).width`. Jika lebarnya minimal 840 dp, navigasi berupa `NavigationRail` di samping. Di bawah itu, saya memakai `NavigationBar` di bawah layar. Batas 840 dp saya ambil dari window size class Material 3 yang dijelaskan di modul.

Untuk keputusan yang hanya menyangkut satu halaman, saya memakai `LayoutBuilder` karena ia membaca batasan ruang milik widget itu, bukan layar penuh. Di `HalamanDaftar`, jumlah kolom grid ditentukan dari `constraints.maxWidth`: satu kolom di bawah 400, dua kolom di bawah 600, tiga kolom di bawah 900, dan empat kolom setelahnya. Di `HalamanDetail`, batasnya 700: di bawah itu gambar dan info disusun vertikal dengan `ListView`, sedangkan mulai 700 keduanya berdampingan dalam `Row` dengan `Expanded`.

Dengan pembagian ini, grid dan detail menyesuaikan ruang yang benar-benar tersedia, termasuk saat `NavigationRail` mengambil sebagian lebar layar. Teks yang panjang saya tangani dengan `maxLines` dan ellipsis di kartu, serta `Expanded` di baris info detail.


## Struktur Proyek

```
lib/main.dart              rute GoRouter, WisataApp, KerangkaNavigasi
lib/data.dart              model Destinasi, daftarDestinasi, cariDestinasi, extension rupiah
lib/halaman_daftar.dart    HalamanDaftar (grid responsif) dan KartuDestinasi
lib/halaman_detail.dart    HalamanDetail dan _TidakDitemukan
lib/halaman_tips.dart      HalamanTips
lib/halaman_tentang.dart   HalamanTentang
test/widget_test.dart      widget test membuka detail dari daftar
screenshot/                tangkapan layar ponsel dan tablet
```

## Pernyataan Penggunaan AI

Dalam mengerjakan tugas ini saya dibantu Claude untuk membaca spesifikasi modul, merancang struktur file, menulis kode awal, dan menyusun draf README. Aplikasi saya jalankan sendiri di browser Edge dengan tampilan ponsel dan tablet, lalu saya ambil tangkapan layarnya. Saya juga memeriksa kode dengan `flutter analyze`, menjalankan `flutter test` sampai lulus, serta membuat commit dan push ke GitHub sendiri.

## Cara Menjalankan

```
flutter pub get
flutter run -d edge
flutter analyze
flutter test
```