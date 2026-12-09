import 'package:material_ui/material_ui.dart';

import 'halaman_daftar.dart';

void main() => runApp(const WisataApp());

class WisataApp extends StatelessWidget {
  const WisataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata Sumatera Utara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00796B)),
      ),
      home: const HalamanDaftar(),
    );
  }
}