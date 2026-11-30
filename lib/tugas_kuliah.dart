import 'package:flutter/foundation.dart';

class TugasKuliah {
  const TugasKuliah({
    required this.id,
    required this.judul,
    required this.mataKuliah,
    required this.tenggat,
    this.selesai = false,
  });

  final String id;
  final String judul;
  final String mataKuliah;
  final DateTime tenggat;
  final bool selesai;

  TugasKuliah salinDengan({
    String? id,
    String? judul,
    String? mataKuliah,
    DateTime? tenggat,
    bool? selesai,
  }) {
    return TugasKuliah(
      id: id ?? this.id,
      judul: judul ?? this.judul,
      mataKuliah: mataKuliah ?? this.mataKuliah,
      tenggat: tenggat ?? this.tenggat,
      selesai: selesai ?? this.selesai,
    );
  }
}

class TugasPlannerModel extends ChangeNotifier {
  final List<TugasKuliah> _daftar = [
    TugasKuliah(
      id: '1',
      judul: 'Implementasi Provider & go_router',
      mataKuliah: 'Pemrograman Mobile',
      tenggat: DateTime.now().add(const Duration(days: 2)),
      selesai: false,
    ),
    TugasKuliah(
      id: '2',
      judul: 'Laporan EDA & Preprocessing AI4I 2020',
      mataKuliah: 'Data Mining',
      tenggat: DateTime.now().add(const Duration(days: 4)),
      selesai: true,
    ),
  ];

  List<TugasKuliah> get daftar => List.unmodifiable(_daftar);
  int get totalTugas => _daftar.length;
  int get jumlahSelesai => _daftar.where((t) => t.selesai).length;
  int get jumlahAktif => _daftar.where((t) => !t.selesai).length;
  double get persentaseSelesai =>
      totalTugas == 0 ? 0 : (jumlahSelesai / totalTugas) * 100;

  void tambahTugas({
    required String judul,
    required String mataKuliah,
    required DateTime tenggat,
  }) {
    final tugasBaru = TugasKuliah(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: judul.trim(),
      mataKuliah: mataKuliah.trim(),
      tenggat: tenggat,
    );
    _daftar.add(tugasBaru);
    notifyListeners();
  }

  void toggleSelesai(String id) {
    final index = _daftar.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _daftar[index] = _daftar[index].salinDengan(selesai: !_daftar[index].selesai);
    notifyListeners();
  }

  void hapusTugas(String id) {
    _daftar.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}