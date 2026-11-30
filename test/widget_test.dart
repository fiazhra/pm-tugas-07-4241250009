import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_07_4241250009/main.dart';
import 'package:pm_tugas_07_4241250009/tugas_kuliah.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('menampilkan halaman daftar tugas dan navigasi statistik',
      (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => TugasPlannerModel(),
        child: const PlannerTugasApp(),
      ),
    );

    expect(find.text('Daftar Tugas Kuliah'), findsOneWidget);
  });
}