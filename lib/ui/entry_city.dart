import 'package:flutter/material.dart';
import 'package:akses_sqlite/models/city.dart';

class EntryCity extends StatefulWidget {
  final City city;
  const EntryCity(this.city, {Key? key}) : super(key: key);

  @override
  _EntryCityState createState() => _EntryCityState(this.city);
}

class _EntryCityState extends State<EntryCity> {
  City city;
  _EntryCityState(this.city);

  late TextEditingController nameCtrl,
      capCtrl,
      leadCtrl,
      areaCtrl,
      popCtrl,
      subCtrl,
      urbCtrl,
      vilCtrl,
      webCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: city.name);
    capCtrl = TextEditingController(text: city.capital);
    leadCtrl = TextEditingController(text: city.leader);
    areaCtrl = TextEditingController(text: city.area);
    popCtrl = TextEditingController(text: city.population);
    subCtrl = TextEditingController(text: city.subdistrict);
    urbCtrl = TextEditingController(text: city.urbanVillage);
    vilCtrl = TextEditingController(text: city.village);
    webCtrl = TextEditingController(text: city.officialWebsite);
  }

  Widget _buildField(
    TextEditingController controller,
    String label, {
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(city.id == null ? 'Tambah Daerah' : 'Ubah Daerah'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: [
            _buildField(
              nameCtrl,
              'Nama Kabupaten/Kota (Contoh: Kabupaten Bengkalis)',
            ),
            _buildField(capCtrl, 'Pusat Pemerintahan'),
            _buildField(leadCtrl, 'Nama Bupati/Walikota'),
            _buildField(areaCtrl, 'Luas Wilayah (km²)'),
            _buildField(popCtrl, 'Jumlah Penduduk'),
            _buildField(
              subCtrl,
              'Jumlah Kecamatan',
              type: TextInputType.number,
            ),
            _buildField(
              urbCtrl,
              'Jumlah Kelurahan',
              type: TextInputType.number,
            ),
            _buildField(vilCtrl, 'Jumlah Desa', type: TextInputType.number),
            _buildField(
              webCtrl,
              'Link Web Resmi (Contoh: https://bengkaliskab.go.id)',
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Simpan'),
                    onPressed: () {
                      city.name = nameCtrl.text;
                      city.capital = capCtrl.text;
                      city.leader = leadCtrl.text;
                      city.area = areaCtrl.text;
                      city.population = popCtrl.text;
                      city.subdistrict = subCtrl.text;
                      city.urbanVillage = urbCtrl.text;
                      city.village = vilCtrl.text;
                      city.officialWebsite = webCtrl.text;
                      Navigator.pop(context, city);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Batal'),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
