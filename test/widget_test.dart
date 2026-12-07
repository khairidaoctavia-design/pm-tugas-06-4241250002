
import 'package:flutter_test/flutter_test.dart';
import 'package:tr_6/main.dart';

void main() {
  testWidgets(
    'Pengguna dapat membuka halaman detail destinasi',
    (tester) async {
      // Menjalankan aplikasi
      await tester.pumpWidget(
        const JelajahSumutApp(),
      );

      await tester.pumpAndSettle();

      // Memastikan halaman katalog muncul
      expect(
        find.text('Jelajah Sumut'),
        findsOneWidget,
      );

      expect(
        find.text('Danau Toba'),
        findsOneWidget,
      );

      // Menekan kartu destinasi Danau Toba
      await tester.tap(
        find.text('Danau Toba'),
      );

      await tester.pumpAndSettle();

      // Memastikan halaman detail terbuka
      expect(
        find.text('Tentang Destinasi'),
        findsOneWidget,
      );

      expect(
        find.text('Kabupaten Samosir'),
        findsOneWidget,
      );
    },
  );
}
