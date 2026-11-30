import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_07_4241250009/tugas_kuliah.dart';

void main() {
  group('TugasPlannerModel', () {
    test('menambah tugas baru dan memperbarui jumlah serta notifikasi', () {
      final model = TugasPlannerModel();
      final awalTotal = model.totalTugas;
      var notifyCount = 0;
      model.addListener(() => notifyCount++);

      model.tambahTugas(
        judul: 'Latihan Cubit & Unit Test',
        mataKuliah: 'Pemrograman Mobile',
        tenggat: DateTime(2026, 12, 5),
      );

      expect(model.totalTugas, awalTotal + 1);
      expect(model.daftar.last.judul, 'Latihan Cubit & Unit Test');
      expect(notifyCount, 1);
    });

    test('menandai tugas selesai memperbarui jumlah selesai dan persentase', () {
      final model = TugasPlannerModel();
      final targetId = model.daftar.first.id;
      final selesaiAwal = model.jumlahSelesai;

      model.toggleSelesai(targetId);

      expect(model.jumlahSelesai, selesaiAwal + 1);
      expect(model.persentaseSelesai, closeTo(100.0, 0.01));
    });

    test('menghapus tugas mengurangi total tugas', () {
      final model = TugasPlannerModel();
      final totalAwal = model.totalTugas;
      final idHapus = model.daftar.first.id;

      model.hapusTugas(idHapus);

      expect(model.totalTugas, totalAwal - 1);
      expect(model.daftar.any((t) => t.id == idHapus), isFalse);
    });
  });
}