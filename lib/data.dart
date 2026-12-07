
import 'package:material_ui/material_ui.dart';

// ==================================================
// 1. MODEL DESTINASI
// ==================================================

class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.kabupaten,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
    required this.gambarUrl,
  });

  final int id;
  final String nama;
  final String kabupaten;
  final String kategori;
  final String deskripsi;
  final String hargaTiket;
  final IconData ikon;
  final Color warna;
  final String gambarUrl;
}

// ==================================================
// 2. DATA DESTINASI WISATA SUMATERA UTARA
// ==================================================

const List<Destinasi> daftarDestinasi = [
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    kabupaten: 'Kabupaten Samosir',
    kategori: 'Wisata Alam',
    deskripsi:
        'Danau vulkanik yang menjadi salah satu ikon wisata '
        'Sumatera Utara. Pengunjung dapat menikmati panorama '
        'danau yang luas, udara sejuk, serta keindahan alam '
        'Pulau Samosir.',
    hargaTiket: 'Cek tarif penyeberangan dan objek wisata',
    ikon: Icons.water,
    warna: Color(0xFF1976D2),
    gambarUrl:
        'https://cdn.audleytravel.com/1920/1371/60/16026168-aerial-view-of-lake-toba-sumatra.jpg',
  ),

  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    kabupaten: 'Kabupaten Langkat',
    kategori: 'Wisata Alam',
    deskripsi:
        'Kawasan wisata alam yang terkenal dengan hutan '
        'tropis dan habitat orangutan Sumatera. Tempat ini '
        'menawarkan pengalaman menjelajahi alam dan '
        'menikmati suasana Sungai Bahorok.',
    hargaTiket: 'Cek tarif aktivitas dan pemandu',
    ikon: Icons.forest,
    warna: Color(0xFF388E3C),
    gambarUrl:
        'https://www.etihad.com/content/dam/eag/etihadairways/etihadcom/2025/destinations/sumatra/itinerary-day-3-bukit-lawang-gi.jpg',
  ),

  Destinasi(
    id: 3,
    nama: 'Berastagi',
    kabupaten: 'Kabupaten Karo',
    kategori: 'Wisata Pegunungan',
    deskripsi:
        'Kawasan dataran tinggi dengan udara sejuk yang '
        'dikenal melalui pemandangan Gunung Sinabung dan '
        'Gunung Sibayak, kebun buah, serta pasar buah.',
    hargaTiket: 'Menyesuaikan objek wisata',
    ikon: Icons.landscape,
    warna: Color(0xFF558B2F),
    gambarUrl:
        'https://cdn25.metrotvnews.com/img/nasional/2025/20230728-042336-329ae2b286ff7799fbbec7d4597d307a-2611a2636079f052d67ac2d0badac4c0-1000x675.jpg',
  ),

  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    kabupaten: 'Kota Medan',
    kategori: 'Wisata Sejarah',
    deskripsi:
        'Bangunan bersejarah peninggalan Kesultanan Deli '
        'yang memiliki arsitektur khas perpaduan budaya '
        'Melayu, Islam, dan Eropa. Istana ini menjadi '
        'salah satu ikon sejarah Kota Medan.',
    hargaTiket: 'Cek tarif masuk di lokasi',
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
    gambarUrl:
        'https://bobobox.com/blog/wp-content/uploads/2023/08/arah-Istana-Maimun.webp',
  ),

  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    kabupaten: 'Kabupaten Karo',
    kategori: 'Wisata Alam',
    deskripsi:
        'Air terjun yang berada di kawasan dataran tinggi '
        'Karo dengan pemandangan alam yang indah. '
        'Ketinggian air terjunnya menjadi daya tarik '
        'bagi wisatawan yang berkunjung.',
    hargaTiket: 'Cek tarif masuk di lokasi',
    ikon: Icons.waterfall_chart,
    warna: Color(0xFF0288D1),
    gambarUrl:
        'https://theworldtravelguy.com/wp-content/uploads/2021/01/DSCF9679_1200.jpg',
  ),

  Destinasi(
    id: 6,
    nama: 'Tangkahan',
    kabupaten: 'Kabupaten Langkat',
    kategori: 'Ekowisata',
    deskripsi:
        'Destinasi ekowisata yang berada di kawasan '
        'hutan tropis Sumatera. Tangkahan menawarkan '
        'suasana alam, sungai yang jernih, serta '
        'berbagai aktivitas wisata berbasis alam.',
    hargaTiket: 'Cek tarif aktivitas di lokasi',
    ikon: Icons.nature_people,
    warna: Color(0xFF2E7D32),
    gambarUrl:
        'https://tempatwisata.pro/media/uploads/3131/b0f0cfa63e4a2cfe7e88b89ca1be36db.jpg',
  ),
];

// ==================================================
// 3. FUNGSI MENCARI DESTINASI
// ==================================================

Destinasi? cariDestinasi(int id) {
  for (final destinasi in daftarDestinasi) {
    if (destinasi.id == id) {
      return destinasi;
    }
  }

  return null;
}
