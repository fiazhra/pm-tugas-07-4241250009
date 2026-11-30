import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'tugas_kuliah.dart';

enum FilterTugas { semua, aktif, selesai }

class HalamanDaftarTugas extends StatefulWidget {
  const HalamanDaftarTugas({super.key});

  @override
  State<HalamanDaftarTugas> createState() => _HalamanDaftarTugasState();
}

class _HalamanDaftarTugasState extends State<HalamanDaftarTugas> {
  FilterTugas _filterAktif = FilterTugas.semua;

  String _formatTanggal(DateTime dt) {
    final tgl = dt.day.toString().padLeft(2, '0');
    final bln = dt.month.toString().padLeft(2, '0');
    return '$tgl/$bln/${dt.year}';
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<TugasPlannerModel>();
    final tugasTersaring = model.daftar.where((t) {
      return switch (_filterAktif) {
        FilterTugas.semua => true,
        FilterTugas.aktif => !t.selesai,
        FilterTugas.selesai => t.selesai,
      };
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tugas Kuliah')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/tambah'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Semua'),
                  selected: _filterAktif == FilterTugas.semua,
                  onSelected: (_) => setState(() => _filterAktif = FilterTugas.semua),
                ),
                FilterChip(
                  label: const Text('Aktif'),
                  selected: _filterAktif == FilterTugas.aktif,
                  onSelected: (_) => setState(() => _filterAktif = FilterTugas.aktif),
                ),
                FilterChip(
                  label: const Text('Selesai'),
                  selected: _filterAktif == FilterTugas.selesai,
                  onSelected: (_) => setState(() => _filterAktif = FilterTugas.selesai),
                ),
              ],
            ),
          ),
          Expanded(
            child: tugasTersaring.isEmpty
                ? const Center(child: Text('Tidak ada tugas pada filter ini'))
                : ListView.separated(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: tugasTersaring.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final tugas = tugasTersaring[index];
                      return ListTile(
                        leading: Checkbox(
                          value: tugas.selesai,
                          onChanged: (_) =>
                              context.read<TugasPlannerModel>().toggleSelesai(tugas.id),
                        ),
                        title: Text(
                          tugas.judul,
                          style: TextStyle(
                            decoration:
                                tugas.selesai ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Text(
                          '${tugas.mataKuliah} • Tenggat: ${_formatTanggal(tugas.tenggat)}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () =>
                              context.read<TugasPlannerModel>().hapusTugas(tugas.id),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}