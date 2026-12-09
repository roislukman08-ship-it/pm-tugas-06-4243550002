import 'package:material_ui/material_ui.dart';

/// Halaman tentang aplikasi, dengan header bertumpuk (Stack + Positioned).
class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: ListView(
        children: [
          SizedBox(
            height: 180,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(color: skema.primaryContainer),
                ),
                Positioned(
                  right: -20,
                  bottom: -24,
                  child: Icon(
                    Icons.explore,
                    size: 160,
                    color: skema.primary.withValues(alpha: 0.2),
                  ),
                ),
                Positioned(
                  left: 20,
                  bottom: 20,
                  child: Text(
                    'Wisata Sumatera Utara',
                    style: teks.headlineSmall,
                  ),
                ),
              ],
            ),
          ),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Tentang aplikasi'),
            subtitle: Text(
              'Panduan wisata Sumatera Utara untuk Tugas Rutin 6 '
              'Pemrograman Mobile.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.dataset_outlined),
            title: Text('Data contoh'),
            subtitle: Text(
              'Deskripsi dan harga tiket hanya contoh untuk tugas, '
              'bukan informasi resmi pengelola.',
            ),
          ),
          const ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('Muhammad Rois Lukman Damanik'),
            subtitle: Text('NIM 4243550002 · PSIK 24 C'),
          ),
        ],
      ),
    );
  }
}