import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_06_4241250014/main.dart';

void main() {
  testWidgets('Membuka detail destinasi dari daftar', (tester) async {
    await tester.pumpWidget(WisataApp(router: buatRouter()));
    expect(find.text('Danau Toba'), findsOneWidget);

    await tester.tap(find.text('Danau Toba'));
    await tester.pumpAndSettle();

    expect(find.text('Alam'), findsOneWidget); // label kategori di detail
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('ID tidak dikenal menampilkan halaman tidak ditemukan',
      (tester) async {
    await tester.pumpWidget(
      WisataApp(router: buatRouter(awal: '/destinasi/99')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Destinasi tidak ditemukan'), findsOneWidget);
  });

  testWidgets('Layout responsif tanpa overflow pada 360-1280 dp',
      (tester) async {
    addTearDown(tester.view.reset);

    for (final lebar in [360.0, 600.0, 839.0, 840.0, 1280.0]) {
      tester.view.physicalSize = Size(lebar, 800);
      tester.view.devicePixelRatio = 1.0;

      await tester.pumpWidget(WisataApp(router: buatRouter()));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'daftar @ $lebar dp');

      if (lebar >= 840) {
        expect(find.byType(NavigationRail), findsOneWidget);
        expect(find.byType(NavigationBar), findsNothing);
      } else {
        expect(find.byType(NavigationBar), findsOneWidget);
        expect(find.byType(NavigationRail), findsNothing);
      }

      await tester.tap(find.text('Danau Toba'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: 'detail @ $lebar dp');
    }
  });
}