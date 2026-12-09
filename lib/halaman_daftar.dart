import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

/// Halaman daftar destinasi berupa grid yang jumlah kolomnya
/// mengikuti lebar ruang yang diberikan parent (LayoutBuilder).
class HalamanDaftar extends StatelessWidget {
  const HalamanDaftar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Wisata Sumatera Utara')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Empat tingkat lebar: ponsel kecil, ponsel, tablet, layar lebar.
          final kolom = switch (constraints.maxWidth) {
            < 400 => 1,
            < 600 => 2,
            < 900 => 3,
            _ => 4,
          };
          // Satu kolom memakai kartu yang lebih pendek (melebar),
          // kolom lain memakai kartu yang sedikit lebih tinggi.
          final rasio = kolom == 1 ? 1.6 : 0.9;

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: kolom,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: rasio,
            ),
            itemCount: daftarDestinasi.length,
            itemBuilder: (context, i) =>
                KartuDestinasi(destinasi: daftarDestinasi[i]),
          );
        },
      ),
    );
  }
}

/// Satu kartu destinasi pada grid. Ditekan untuk membuka halaman detail.
class KartuDestinasi extends StatelessWidget {
  const KartuDestinasi({super.key, required this.destinasi});

  final Destinasi destinasi;

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go('/destinasi/${destinasi.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area ikon mengisi sisa tinggi kartu.
            Expanded(
              child: Container(
                width: double.infinity,
                color: destinasi.warna.withValues(alpha: 0.15),
                child: Icon(destinasi.ikon, size: 56, color: destinasi.warna),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destinasi.nama,
                    style: teks.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    destinasi.wilayah,
                    style: teks.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    destinasi.teksHarga,
                    style: teks.bodyMedium?.copyWith(color: skema.primary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}