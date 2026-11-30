import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'tugas_kuliah.dart';

class HalamanFormTugas extends StatefulWidget {
  const HalamanFormTugas({super.key});

  @override
  State<HalamanFormTugas> createState() => _HalamanFormTugasState();
}

class _HalamanFormTugasState extends State<HalamanFormTugas> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulController;
  late final TextEditingController _matkulController;
  late DateTime _tenggat;

  @override
  void initState() {
    super.initState();
    _judulController = TextEditingController();
    _matkulController = TextEditingController();
    _tenggat = DateTime.now().add(const Duration(days: 3));
  }

  @override
  void dispose() {
    _judulController.dispose();
    _matkulController.dispose();
    super.dispose();
  }

  Future<void> _pilihTanggal() async {
    final dipilih = await showDatePicker(
      context: context,
      initialDate: _tenggat,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (!mounted || dipilih == null) return;
    setState(() => _tenggat = dipilih);
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    context.read<TugasPlannerModel>().tambahTugas(
          judul: _judulController.text,
          mataKuliah: _matkulController.text,
          tenggat: _tenggat,
        );
    context.go('/');
  }

  @override
  Widget build(BuildContext context) {
    final tglLabel =
        '${_tenggat.day.toString().padLeft(2, '0')}/${_tenggat.month.toString().padLeft(2, '0')}/${_tenggat.year}';

    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Tugas Kuliah')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _matkulController,
                decoration: const InputDecoration(
                  labelText: 'Mata Kuliah',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Mata kuliah wajib diisi'
                    : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event),
                title: const Text('Tenggat Waktu'),
                subtitle: Text(tglLabel),
                trailing: TextButton(
                  onPressed: _pilihTanggal,
                  child: const Text('Pilih Tanggal'),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _simpan,
                icon: const Icon(Icons.save),
                label: const Text('Simpan Tugas'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}