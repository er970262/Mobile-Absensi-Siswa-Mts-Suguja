import 'package:flutter_test/flutter_test.dart';

import 'package:app_absensi_mts/demo_mode.dart';

void main() {
  testWidgets('offline demo shows all available roles', (tester) async {
    await tester.pumpWidget(const DemoApp());

    expect(find.text('MTs Sunan Gunung Jati'), findsOneWidget);
    expect(find.text('Admin / Petugas Gerbang'), findsOneWidget);
    expect(find.text('Guru / Wali Kelas'), findsOneWidget);
    expect(find.text('Orang Tua / Wali Murid'), findsOneWidget);
  });

  testWidgets('admin role opens the demo dashboard', (tester) async {
    await tester.pumpWidget(const DemoApp());
    await tester.tap(find.text('Admin / Petugas Gerbang'));
    await tester.pumpAndSettle();

    expect(find.text('Dashboard Petugas'), findsOneWidget);
    expect(find.text('Simulasikan pemindaian QR'), findsOneWidget);
  });

  testWidgets('teacher role opens the demo dashboard', (tester) async {
    await tester.pumpWidget(const DemoApp());
    await tester.tap(find.text('Guru / Wali Kelas'));
    await tester.pumpAndSettle();

    expect(find.text('Dashboard Guru'), findsOneWidget);
    expect(find.text('Daftar Presensi Kelas VII A'), findsOneWidget);
  });

  testWidgets('parent role opens the demo portal', (tester) async {
    await tester.pumpWidget(const DemoApp());
    await tester.tap(find.text('Orang Tua / Wali Murid'));
    await tester.pumpAndSettle();

    expect(find.text('Portal Orang Tua'), findsOneWidget);
    expect(find.text('Informasi Siswa'), findsOneWidget);
  });
}
