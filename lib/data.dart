import 'package:material_ui/material_ui.dart';

/// Satu destinasi wisata. Harga tiket null berarti gratis.
class Destinasi {
  const Destinasi({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.deskripsi,
    required this.tiket,
    required this.ikon,
    required this.warna,
  });

  final int id;
  final String nama;
  final String lokasi; // kabupaten/kota
  final String kategori;
  final String deskripsi;
  final int? tiket;
  final IconData ikon;
  final Color warna;

  /// "Gratis" bila tiket null, selain itu harga dalam rupiah.
  String get tiketLabel {
    final harga = tiket;
    return harga == null ? 'Gratis' : harga.rupiah;
  }
}

/// Data contoh. Harga tiket bersifat ilustrasi, bukan harga resmi.
const daftarDestinasi = <Destinasi>[
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    lokasi: 'Kab. Samosir',
    kategori: 'Alam',
    deskripsi: 'Danau vulkanik terbesar di Asia Tenggara dengan Pulau '
        'Samosir di tengahnya. Cocok untuk menikmati pemandangan, budaya '
        'Batak, dan kuliner lokal.',
    tiket: null,
    ikon: Icons.waves,
    warna: Color(0xFF0277BD),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    lokasi: 'Kab. Langkat',
    kategori: 'Alam',
    deskripsi: 'Pintu masuk Taman Nasional Gunung Leuser, tempat wisata '
        'trekking hutan hujan dan melihat orangutan Sumatra.',
    tiket: 20000,
    ikon: Icons.park,
    warna: Color(0xFF2E7D32),
  ),
  Destinasi(
    id: 3,
    nama: 'Berastagi',
    lokasi: 'Kab. Karo',
    kategori: 'Alam',
    deskripsi: 'Kota dataran tinggi yang sejuk dengan pasar buah dan sayur, '
        'serta pemandangan Gunung Sibayak dan Gunung Sinabung.',
    tiket: null,
    ikon: Icons.landscape,
    warna: Color(0xFFEF6C00),
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi: 'Istana peninggalan Kesultanan Deli yang dibangun pada 1888 '
        'dengan perpaduan arsitektur Melayu, Eropa, dan India.',
    tiket: 10000,
    ikon: Icons.account_balance,
    warna: Color(0xFFF9A825),
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    lokasi: 'Kab. Karo',
    kategori: 'Alam',
    deskripsi: 'Air terjun setinggi sekitar 120 meter yang jatuh ke arah '
        'Danau Toba, dengan pemandangan lembah yang luas.',
    tiket: 5000,
    ikon: Icons.water_drop,
    warna: Color(0xFF00838F),
  ),
  Destinasi(
    id: 6,
    nama: 'Rumah Tjong A Fie',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi: 'Rumah kediaman saudagar terkenal Medan di kawasan Kesawan, '
        'kini menjadi museum dengan perabot dan arsitektur peranakan.',
    tiket: 35000,
    ikon: Icons.house,
    warna: Color(0xFFB3261E),
  ),
  Destinasi(
    id: 7,
    nama: 'Masjid Raya Al Mashun',
    lokasi: 'Kota Medan',
    kategori: 'Sejarah',
    deskripsi: 'Masjid megah peninggalan Kesultanan Deli yang selesai '
        'dibangun pada 1909, dikenal dengan kubah dan ornamennya.',
    tiket: null,
    ikon: Icons.mosque,
    warna: Color(0xFF6A1B9A),
  ),
  Destinasi(
    id: 8,
    nama: 'Pantai Pandan',
    lokasi: 'Kab. Tapanuli Tengah',
    kategori: 'Pantai',
    deskripsi: 'Pantai di pesisir barat Sumatera Utara yang terkenal '
        'dengan pemandangan matahari terbenam.',
    tiket: 10000,
    ikon: Icons.beach_access,
    warna: Color(0xFFC2185B),
  ),
];

/// Mencari destinasi berdasarkan id; null bila tidak ada.
Destinasi? cariDestinasi(int id) {
  for (final d in daftarDestinasi) {
    if (d.id == id) return d;
  }
  return null;
}

/// Extension: 45000.rupiah -> "Rp45.000".
extension Rupiah on int {
  String get rupiah {
    final pola = RegExp(r'\B(?=(\d{3})+(?!\d))');
    return 'Rp${toString().replaceAllMapped(pola, (m) => '.')}';
  }
}