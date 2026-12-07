
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

// ==================================================
// 1. HALAMAN KATALOG WISATA
// ==================================================

class HalamanKatalog extends StatelessWidget {
  const HalamanKatalog({super.key});

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jelajah Sumut'),
        actions: [
          IconButton(
            tooltip: 'Tentang aplikasi',
            onPressed: () => context.go('/tentang'),
            icon: const Icon(Icons.info_outline),
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          // GRID RESPONSIF
          final kolom = switch (constraints.maxWidth) {
            < 600 => 2,
            < 900 => 3,
            _ => 4,
          };

          return CustomScrollView(
            slivers: [
              // HEADER KATALOG
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16, 20, 16, 10,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jelajahi Keindahan Sumatera Utara',
                        style: teks.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Temukan berbagai destinasi wisata menarik, '
                        'mulai dari danau, pegunungan, air terjun, '
                        'hingga wisata sejarah.',
                        style: teks.bodyMedium,
                      ),

                      const SizedBox(height: 12),

                      Chip(
                        avatar: const Icon(Icons.explore),
                        label: const Text(
                          '6 Destinasi Pilihan',
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // GRID DESTINASI
              SliverPadding(
                padding: const EdgeInsets.all(12),
                sliver: SliverGrid.builder(
                  itemCount: daftarDestinasi.length,

                  gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: kolom,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.76,
                  ),

                  itemBuilder: (context, index) {
                    return KartuDestinasi(
                      destinasi: daftarDestinasi[index],
                    );
                  },
                ),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ==================================================
// 2. KARTU DESTINASI
// ==================================================

class KartuDestinasi extends StatelessWidget {
  final Destinasi destinasi;

  const KartuDestinasi({
    super.key,
    required this.destinasi,
  });

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 2,

      child: InkWell(
        onTap: () {
          context.go('/destinasi/${destinasi.id}');
        },

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // FOTO DESTINASI DAN LABEL KATEGORI
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // FOTO ASLI DESTINASI
                  Image.network(
                    destinasi.gambarUrl,
                    fit: BoxFit.cover,

                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return ColoredBox(
                        color: destinasi.warna.withValues(
                          alpha: 0.16,
                        ),
                        child: Center(
                          child: Icon(
                            destinasi.ikon,
                            size: 58,
                            color: destinasi.warna,
                          ),
                        ),
                      );
                    },
                  ),

                  // LABEL KATEGORI
                  Positioned(
                    top: 8,
                    left: 8,
                    right: 8,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: skema.surface,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          destinasi.kategori,
                          style: teks.labelSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // INFORMASI DESTINASI
            Padding(
              padding: const EdgeInsets.all(10),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destinasi.nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: teks.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 15,
                        color: skema.onSurfaceVariant,
                      ),

                      const SizedBox(width: 3),

                      Expanded(
                        child: Text(
                          destinasi.kabupaten,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: teks.bodySmall,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 7),

                  Text(
                    destinasi.hargaTiket,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: teks.labelSmall?.copyWith(
                      color: skema.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
