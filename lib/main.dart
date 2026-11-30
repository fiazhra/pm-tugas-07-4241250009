import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'halaman_daftar_tugas.dart';
import 'halaman_form_tugas.dart';
import 'tugas_kuliah.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TugasPlannerModel(),
      child: const PlannerTugasApp(),
    ),
  );
}

final _router = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          KerangkaUtama(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const HalamanDaftarTugas(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tambah',
              builder: (context, state) => const HalamanFormTugas(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistik',
              builder: (context, state) => const HalamanStatistikTugas(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class PlannerTugasApp extends StatelessWidget {
  const PlannerTugasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Planner Tugas Kuliah',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00695C)),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}

class KerangkaUtama extends StatelessWidget {
  const KerangkaUtama({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final jumlahAktif = context.select(
      (TugasPlannerModel model) => model.jumlahAktif,
    );

    final ikonDaftar = Badge.count(
      count: jumlahAktif,
      isLabelVisible: jumlahAktif > 0,
      child: const Icon(Icons.checklist_rounded),
    );

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: [
          NavigationDestination(icon: ikonDaftar, label: 'Tugas'),
          const NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            label: 'Tambah',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}

class HalamanStatistikTugas extends StatelessWidget {
  const HalamanStatistikTugas({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<TugasPlannerModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Statistik Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _KartuStatistik(
              label: 'Total Tugas',
              nilai: '${model.totalTugas}',
              ikon: Icons.assignment,
            ),
            const SizedBox(height: 12),
            _KartuStatistik(
              label: 'Tugas Selesai',
              nilai: '${model.jumlahSelesai}',
              ikon: Icons.check_circle_outline,
            ),
            const SizedBox(height: 12),
            _KartuStatistik(
              label: 'Persentase Penyelesaian',
              nilai: '${model.persentaseSelesai.toStringAsFixed(1)}%',
              ikon: Icons.percent,
            ),
          ],
        ),
      ),
    );
  }
}

class _KartuStatistik extends StatelessWidget {
  const _KartuStatistik({
    required this.label,
    required this.nilai,
    required this.ikon,
  });

  final String label;
  final String nilai;
  final IconData ikon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(ikon, size: 32),
        title: Text(label),
        trailing: Text(
          nilai,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
    );
  }
}