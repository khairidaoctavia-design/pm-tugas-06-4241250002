
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'data.dart';

// ==================================================
// HALAMAN DETAIL DESTINASI
// ==================================================

class HalamanDetail extends StatelessWidget {
  final Destinasi? destinasi;

  const HalamanDetail({
    super.key,
    required this.destinasi,
  });

  @override
  Widget build(BuildContext context) {
    final d = destinasi;

    // DESTINASI TIDAK DITEMUKAN
    if (d == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Destinasi Tidak Ditemukan'),
        ),

        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_off_outlined,
                  size: 80,
                ),

                const SizedBox(height: 16),

                Text(
                  'Maaf, destinasi tidak ditemukan.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 20),

                FilledButton.icon(
                  onPressed: () {
                    context.go('/');
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke Wisata'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final teks = Theme.of(context).textTheme;
    final skema = Theme.of(context).colorScheme;

    // ==================================================
    // 1. FOTO DESTINASI MENGGUNAKAN STACK
    // ==================================================

    final gambar = AspectRatio(
      aspectRatio: 4 / 3,

      child: Stack(
        fit: StackFit.expand,
        children: [
          // FOTO DESTINASI
          Image.network(
            d.gambarUrl,
            fit: BoxFit.cover,

            errorBuilder: (
              context,
              error,
              stackTrace,
            ) {
              return ColoredBox(
                color: d.warna.withValues(alpha: 0.16),

                child: Center(
                  child: Icon(
                    d.ikon,
                    size: 120,
                    color: d.warna,
                  ),
                ),
              );
            },
          ),

          // LABEL KATEGORI
          Positioned(
            left: 16,
            top: 16,

            child: Chip(
              avatar: const Icon(
                Icons.explore,
                size: 18,
              ),
              label: Text(d.kategori),
            ),
          ),

          // NAMA DESTINASI
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,

            child: Text(
              d.nama,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: Colors.black87,
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );

    // ==================================================
    // 2. INFORMASI DESTINASI
    // ==================================================

    final informasi = Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            d.nama,
            style: teks.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                color: skema.primary,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  d.kabupaten,
                  style: teks.bodyLarge,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            'Kategori Wisata',
            style: teks.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Chip(
            avatar: Icon(
              d.ikon,
              size: 18,
            ),
            label: Text(d.kategori),
          ),

          const SizedBox(height: 20),

          Text(
            'Harga Tiket',
            style: teks.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              Icon(
                Icons.confirmation_number_outlined,
                color: skema.primary,
              ),

              const SizedBox(width: 8),

              Expanded(
                child: Text(
                  d.hargaTiket,
                  style: teks.bodyLarge?.copyWith(
                    color: skema.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Text(
            'Tentang Destinasi',
            style: teks.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            d.deskripsi,
            style: teks.bodyLarge,
            textAlign: TextAlign.justify,
          ),

          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity,

            child: FilledButton.icon(
              onPressed: () {
                context.go('/');
              },

              icon: const Icon(Icons.explore),

              label: const Text(
                'Jelajahi Destinasi Lain',
              ),
            ),
          ),
        ],
      ),
    );

    // ==================================================
    // 3. LAYOUT RESPONSIF
    // ==================================================

    return Scaffold(
      appBar: AppBar(
        title: Text(d.nama),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {

          // LAYAR LEBAR: HORIZONTAL
          if (constraints.maxWidth >= 700) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 5,

                  child: Padding(
                    padding: const EdgeInsets.all(16),

                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: gambar,
                    ),
                  ),
                ),

                Expanded(
                  flex: 5,

                  child: SingleChildScrollView(
                    child: informasi,
                  ),
                ),
              ],
            );
          }

          // LAYAR SEMPIT: VERTIKAL
          return ListView(
            children: [
              gambar,
              informasi,
            ],
          );
        },
      ),
    );
  }
}
