
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';
import 'halaman_detail.dart';
import 'halaman_katalog.dart';
import 'halaman_tentang.dart';

void main() {
  runApp(const JelajahSumutApp());
}

// ==================================================
// 1. KONFIGURASI ROUTER
// ==================================================

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) {
        return KerangkaNavigasi(shell: shell);
      },
      branches: [
        // CABANG 1: KATALOG
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) {
                return const HalamanKatalog();
              },
              routes: [
                GoRoute(
                  path: 'destinasi/:id',
                  builder: (context, state) {
                    final id = int.tryParse(
                      state.pathParameters['id'] ?? '',
                    );

                    return HalamanDetail(
                      destinasi: id == null
                          ? null
                          : cariDestinasi(id),
                    );
                  },
                ),
              ],
            ),
          ],
        ),

        // CABANG 2: TENTANG
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tentang',
              builder: (context, state) {
                return const HalamanTentang();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);

// ==================================================
// 2. APLIKASI UTAMA
// ==================================================

class JelajahSumutApp extends StatelessWidget {
  const JelajahSumutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Jelajah Sumut',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF287A54),
        ),
      ),
      routerConfig: _router,
    );
  }
}

// ==================================================
// 3. KERANGKA NAVIGASI RESPONSIF
// ==================================================

class KerangkaNavigasi extends StatelessWidget {
  final StatefulNavigationShell shell;

  const KerangkaNavigasi({
    super.key,
    required this.shell,
  });

  void _pilihTab(int index) {
    shell.goBranch(
      index,
      initialLocation: index == shell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.sizeOf(context).width;

    // LAYAR LEBAR: NAVIGATION RAIL
    if (lebar >= 840) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _pilihTab,
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: Text('Wisata'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.info_outline),
                  selectedIcon: Icon(Icons.info),
                  label: Text('Tentang'),
                ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(
              child: shell,
            ),
          ],
        ),
      );
    }

    // LAYAR SEMPIT: NAVIGATION BAR
    return Scaffold(
      body: shell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: _pilihTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Wisata',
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
