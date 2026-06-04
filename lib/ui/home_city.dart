import 'package:flutter/material.dart';
import 'package:akses_sqlite/models/city.dart';
import 'package:akses_sqlite/helpers/dbhelper_city.dart';
import 'entry_city.dart';
import 'detail_city.dart';

class HomeCity extends StatefulWidget {
  const HomeCity({Key? key}) : super(key: key);

  @override
  _HomeCityState createState() => _HomeCityState();
}

class _HomeCityState extends State<HomeCity> {
  int _count = 0;
  List<City> _cityList = [];

  @override
  void initState() {
    super.initState();
    updateListView(); // Ambil data dari SQLite saat pertama kali buka
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Kabupaten/Kota Riau'),
        backgroundColor: Colors.blue,
      ),
      body: _count == 0
          ? const Center(child: Text('Belum ada data. Tekan + untuk menambah.'))
          : ListView.builder(
              itemCount: _count,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2.0,
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.blueAccent,
                      child: Icon(Icons.map, color: Colors.white),
                    ),
                    title: Text(_cityList[index].name),
                    subtitle: Text(
                      'Pusat Pemerintahan: ${_cityList[index].capital}',
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Tombol Edit
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            var city = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => EntryCity(_cityList[index]),
                              ),
                            );
                            if (city != null) {
                              await DbHelperCity.update(city);
                              updateListView();
                            }
                          },
                        ),
                        // Tombol Hapus
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            await DbHelperCity.delete(_cityList[index].id!);
                            updateListView();
                          },
                        ),
                      ],
                    ),
                    onTap: () {
                      // Jika di-klik, pindah ke halaman Detail
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailCity(city: _cityList[index]),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () async {
          // Pindah ke halaman form tambah data kosong
          var city = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  EntryCity(City("", "", "", "", "", "", "", "", "")),
            ),
          );
          if (city != null) {
            await DbHelperCity.insert(city);
            updateListView();
          }
        },
      ),
    );
  }

  // Fungsi memperbarui list UI dari database lokal
  void updateListView() async {
    final dbList = await DbHelperCity.getCityList();
    setState(() {
      _cityList = dbList;
      _count = dbList.length;
    });
  }
}
