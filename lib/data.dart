import 'package:material_ui/material_ui.dart';

/// Model satu destinasi wisata Sumatera Utara.
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.wilayah,
    required this.kategori,
    required this.deskripsi,
    required this.ikon,
    required this.warna,
    this.harga,
  });

  final int id;
  final String nama;
  final String wilayah; // kabupaten/kota
  final String kategori;
  final String deskripsi;
  final IconData ikon;
  final Color warna;

  /// Harga tiket dalam rupiah. null berarti gratis.
  final int? harga;

  /// Teks harga siap tampil: "Gratis" atau berformat rupiah.
  String get teksHarga {
    final h = harga;
    return h == null ? 'Gratis' : h.rupiah;
  }
}

/// Data contoh untuk keperluan tugas. Harga tiket hanya contoh,
/// bukan harga resmi pengelola.
const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    wilayah: 'Kabupaten Simalungun',
    kategori: 'Danau',
    deskripsi:
        'Danau vulkanik luas dengan pemandangan perbukitan dan udara sejuk '
        'di sekitar Parapat.',
    ikon: Icons.water,
    warna: Color(0xFF0277BD),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    wilayah: 'Kabupaten Langkat',
    kategori: 'Hutan',
    deskripsi:
        'Pintu masuk Taman Nasional Gunung Leuser dan dikenal sebagai '
        'tempat melihat orangutan sumatra di habitat aslinya.',
    ikon: Icons.park,
    warna: Color(0xFF2E7D32),
    harga: 20000,
  ),
  Destinasi(
    id: 3,
    nama: 'Berastagi',
    wilayah: 'Kabupaten Karo',
    kategori: 'Pegunungan',
    deskripsi:
        'Kota sejuk di dataran tinggi Karo, dikenal dengan pasar buah dan '
        'sayur serta pemandangan Gunung Sibayak dan Sinabung.',
    ikon: Icons.landscape,
    warna: Color(0xFF558B2F),
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    wilayah: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi:
        'Istana peninggalan Kesultanan Deli di Medan dengan arsitektur '
        'perpaduan Melayu, Timur Tengah, dan Eropa.',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
    harga: 10000,
  ),
  Destinasi(
    id: 5,
    nama: 'Pulau Samosir',
    wilayah: 'Kabupaten Samosir',
    kategori: 'Pulau',
    deskripsi:
        'Pulau di tengah Danau Toba yang menjadi pusat budaya Batak, '
        'dengan desa adat dan rumah tradisional.',
    ikon: Icons.sailing,
    warna: Color(0xFF6A1B9A),
    harga: 15000,
  ),
  Destinasi(
    id: 6,
    nama: 'Air Terjun Sipiso-piso',
    wilayah: 'Kabupaten Karo',
    kategori: 'Air Terjun',
    deskripsi:
        'Air terjun tinggi yang jatuh ke arah Danau Toba dan dapat dilihat '
        'dari tepi tebing di kawasan Tongging.',
    ikon: Icons.waterfall_chart,
    warna: Color(0xFF00838F),
    harga: 10000,
  ),
  Destinasi(
    id: 7,
    nama: 'Pantai Natal',
    wilayah: 'Kabupaten Mandailing Natal',
    kategori: 'Pantai',
    deskripsi:
        'Pantai di pesisir barat Sumatera Utara dengan hamparan pasir dan '
        'suasana tenang untuk menikmati senja.',
    ikon: Icons.beach_access,
    warna: Color(0xFFEF6C00),
  ),
];

/// Mencari destinasi berdasarkan id. Mengembalikan null bila tidak ada,
/// misalnya saat id di URL tidak dikenal.
Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}

/// Format angka menjadi rupiah, misalnya 20000 -> Rp20.000.
extension Rupiah on int {
  String get rupiah {
    final pola = RegExp(r'\B(?=(\d{3})+(?!\d))');
    return 'Rp${toString().replaceAllMapped(pola, (m) => '.')}';
  }
}