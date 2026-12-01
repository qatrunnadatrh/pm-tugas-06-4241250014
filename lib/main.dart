import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';
import 'halaman_daftar.dart';
import 'halaman_detail.dart';
import 'halaman_tentang.dart';

void main() => runApp(WisataApp(router: buatRouter()));

/// Membuat konfigurasi rute. Dipisah dari main agar bisa dipakai di test
/// dengan lokasi awal berbeda (misalnya '/destinasi/99').
GoRouter buatRouter({String awal = '/'}) {
  return GoRouter(
    initialLocation: awal,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => KerangkaNavigasi(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => const HalamanDaftar(),
                routes: [
                  GoRoute(
                    path: 'destinasi/:id', // URL lengkap: /destinasi/3
                    builder: (context, state) {
                      // pathParameters selalu String? -> tryParse + null aman
                      final id =
                          int.tryParse(state.pathParameters['id'] ?? '');
                      return HalamanDetail(
                        destinasi: id == null ? null : cariDestinasi(id),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/tentang',
                builder: (context, state) => const HalamanTentang(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

class WisataApp extends StatelessWidget {
  const WisataApp({super.key, required this.router});

  final GoRouter router;

  static const Color _seed = Color(0xFF00695C);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Wisata Sumatera Utara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seed),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seed,
          brightness: Brightness.dark,
        ),
      ),
      routerConfig: router,
    );
  }
}

/// Kerangka navigasi. MediaQuery dipakai di sini karena keputusan
/// NavigationBar/NavigationRail berlaku untuk seluruh aplikasi.
class KerangkaNavigasi extends StatelessWidget {
  const KerangkaNavigasi({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _pilih(int i) =>
      shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.sizeOf(context).width;

    // Layar lebar (>= 840 dp): navigasi di samping
    if (lebar >= 840) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _pilih,
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: Text('Jelajah'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.info_outline),
                  selectedIcon: Icon(Icons.info),
                  label: Text('Tentang'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      );
    }

    // Layar sempit (< 840 dp): navigasi di bawah
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilih,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Jelajah',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Tentang',
          ),
        ],
      ),
    );
  }
}