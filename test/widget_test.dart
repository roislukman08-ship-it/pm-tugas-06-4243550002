import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_06_4243550002/main.dart';

void main() {
  testWidgets('Membuka detail destinasi dari daftar', (tester) async {
    // Ukuran layar ponsel agar susunan yang diuji konsisten.
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const WisataApp());
    await tester.pumpAndSettle();

    // Kartu pertama tampil di halaman daftar.
    expect(find.text('Danau Toba'), findsOneWidget);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();

    // Halaman detail terbuka: teks tiket muncul dan ada tombol kembali.
    expect(find.text('Tiket: Gratis'), findsOneWidget);
    expect(find.byType(BackButton), findsOneWidget);
  });
}