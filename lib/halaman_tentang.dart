
import 'package:material_ui/material_ui.dart';

// ==================================================
// HALAMAN TENTANG JELAJAH SUMUT
// ==================================================

class HalamanTentang extends StatelessWidget {
  const HalamanTentang({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          final padding = constraints.maxWidth >= 840
              ? 40.0
              : 20.0;

          return ListView(
            padding: EdgeInsets.all(padding),
            children: [
              // HEADER MENGGUNAKAN STACK
              SizedBox(
                height: 200,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ColoredBox(
                          color: skema.primaryContainer,
                        ),
                      ),

                      Positioned(
                        right: -10,
                        bottom: -25,
                        child: Icon(
                          Icons.travel_explore,
                          size: 180,
                          color: skema.primary.withValues(
                            alpha: 0.18,
                          ),
                        ),
                      ),

                      Positioned(
                        left: 20,
                        bottom: 24,
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Jelajah Sumut',
                              style: teks.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: skema.onPrimaryContainer,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Kenali keindahan Sumatera Utara',
                              style: teks.bodyMedium?.copyWith(
                                color: skema.onPrimaryContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Text(
                'Tentang Jelajah Sumut',
                style: teks.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Jelajah Sumut merupakan aplikasi panduan '
                'wisata yang dibuat untuk memperkenalkan '
                'berbagai destinasi menarik di Sumatera Utara. '
                'Aplikasi ini menyajikan informasi tempat '
                'wisata, lokasi, kategori, dan keterangan '
                'tiket dalam satu tampilan yang mudah digunakan.',
                style: teks.bodyLarge,
                textAlign: TextAlign.justify,
              ),

              const SizedBox(height: 24),

              Text(
                'Informasi Aplikasi',
                style: teks.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.map_outlined),
                      title: Text('Wilayah Wisata'),
                      subtitle: Text('Sumatera Utara, Indonesia'),
                    ),

                    Divider(height: 1),

                    ListTile(
                      leading: Icon(Icons.place_outlined),
                      title: Text('Jumlah Destinasi'),
                      subtitle: Text('6 destinasi wisata'),
                    ),

                    Divider(height: 1),

                    ListTile(
                      leading: Icon(Icons.devices),
                      title: Text('Platform'),
                      subtitle: Text('Flutter Multi-Platform'),
                    ),

                    Divider(height: 1),

                    ListTile(
                      leading: Icon(Icons.code),
                      title: Text('Teknologi'),
                      subtitle: Text('Dart, Flutter, Material Design 3'),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Center(
                child: Text(
                  'Jelajah Sumut © 2026',
                  style: teks.bodySmall?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
