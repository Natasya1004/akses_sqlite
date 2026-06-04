import 'package:flutter/material.dart';
import 'package:akses_sqlite/models/city.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailCity extends StatelessWidget {
  final City city;
  const DetailCity({Key? key, required this.city}) : super(key: key);

  // Fungsi Evaluasi Soal No 3: Membuka browser external system
  Future<void> _launchInBrowser(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw 'Tidak dapat membuka tautan $urlString';
    }
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const Text(': '),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(city.name), backgroundColor: Colors.blue),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const Icon(
                    Icons.location_city,
                    size: 80,
                    color: Colors.blue,
                  ), // Placeholder Pengganti Logo
                  const SizedBox(height: 10),
                  Text(
                    city.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Divider(thickness: 1.5),
            const SizedBox(height: 10),
            _buildDetailRow('Pusat Pemerintahan', city.capital),
            _buildDetailRow('Bupati / Walikota', city.leader),
            _buildDetailRow('Luas Wilayah', '${city.area} km²'),
            _buildDetailRow('Jumlah Penduduk', city.population),
            _buildDetailRow('Jumlah Kecamatan', city.subdistrict),
            _buildDetailRow('Jumlah Kelurahan', city.urbanVillage),
            _buildDetailRow('Jumlah Desa', city.village),
            const Divider(thickness: 1.5),
            const SizedBox(height: 10),
            const Text(
              'Website Resmi:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),

            // Link aktif pembuka browser web resmi daerah
            InkWell(
              onTap: () {
                if (city.officialWebsite.isNotEmpty) {
                  _launchInBrowser(city.officialWebsite);
                }
              },
              child: Text(
                city.officialWebsite.isNotEmpty
                    ? city.officialWebsite
                    : 'Tidak tersedia',
                style: const TextStyle(
                  color: Colors.blue,
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
