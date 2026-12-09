import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

/// Halaman detail satu destinasi. Susunannya berubah menurut lebar:
/// sempit (< 700) vertikal, lebar (>= 700) gambar dan info berdampingan.
class HalamanDetail extends StatelessWidget {
  const HalamanDetail({super.key, required this.destinasi});

  /// null bila id di URL tidak dikenal.
  final Destinasi? destinasi;

  @override
  Widget build(BuildContext context) {
    final d = destinasi;
    if (d == null) {
      return const _TidakDitemukan();
    }

    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    // Gambar bertumpuk (Stack): label kategori di kiri atas
    // dan label harga di kanan bawah.
    final gambar = AspectRatio(
      aspectRatio: 4 / 3,
      child: Stack(
        children: [
          Positioned.fill(
            child: ColoredBox(
              color: d.warna.withValues(alpha: 0.15),
              child: Center(child: Icon(d.ikon, size: 120, color: d.warna)),
            ),
          ),
          Positioned(
            left: 12,
            top: 12,
            child: Chip(
              label: Text(d.kategori),
              backgroundColor: skema.surface,
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: Chip(
              label: Text(d.teksHarga),
              backgroundColor: skema.surface,
            ),
          ),
        ],
      ),
    );

    final info = Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(d.nama, style: teks.headlineSmall),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.place_outlined, size: 20),
              const SizedBox(width: 8),
              Expanded(child: Text(d.wilayah, style: teks.bodyLarge)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                size: 20,
                color: skema.primary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Tiket: ${d.teksHarga}',
                  style: teks.titleMedium?.copyWith(color: skema.primary),
                ),
              ),
            ],
          ),
          const Divider(height: 32),
          Text(d.deskripsi, style: teks.bodyLarge),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(d.nama)),
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 700) {
            // Lebar: gambar dan info berdampingan.
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: gambar),
                Expanded(child: SingleChildScrollView(child: info)),
              ],
            );
          }
          // Sempit: gambar di atas, info di bawah.
          return ListView(children: [gambar, info]);
        },
      ),
    );
  }
}

/// Tampilan saat id destinasi di URL tidak dikenal.
class _TidakDitemukan extends StatelessWidget {
  const _TidakDitemukan();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Destinasi tidak ditemukan')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.search_off, size: 72),
              const SizedBox(height: 16),
              const Text(
                'Destinasi yang kamu cari tidak ada.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => context.go('/'),
                child: const Text('Kembali ke daftar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}