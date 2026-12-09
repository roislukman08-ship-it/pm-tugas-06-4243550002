import 'package:material_ui/material_ui.dart';

class _Tip {
  const _Tip(this.ikon, this.judul, this.isi);

  final IconData ikon;
  final String judul;
  final String isi;
}

const _daftarTips = <_Tip>[
  _Tip(
    Icons.confirmation_number_outlined,
    'Cek tiket dan jam buka',
    'Harga dan jam buka bisa berubah, tanyakan ke pengelola sebelum berangkat.',
  ),
  _Tip(
    Icons.wb_sunny_outlined,
    'Berangkat pagi',
    'Waktu pagi biasanya lebih nyaman dan tidak terlalu ramai.',
  ),
  _Tip(
    Icons.checkroom,
    'Bawa pakaian hangat',
    'Kawasan dataran tinggi seperti Karo cenderung sejuk.',
  ),
  _Tip(
    Icons.directions_walk,
    'Pakai alas kaki nyaman',
    'Sebagian lokasi mengharuskan berjalan kaki cukup jauh.',
  ),
  _Tip(
    Icons.payments_outlined,
    'Siapkan uang tunai cadangan',
    'Tidak semua tempat tentu menerima pembayaran digital.',
  ),
];

/// Halaman statis berisi tips berwisata (tab ketiga).
class HalamanTips extends StatelessWidget {
  const HalamanTips({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tips Wisata')),
      body: ListView(
        children: [
          for (final t in _daftarTips)
            ListTile(
              leading: Icon(t.ikon),
              title: Text(t.judul),
              subtitle: Text(t.isi),
            ),
        ],
      ),
    );
  }
}