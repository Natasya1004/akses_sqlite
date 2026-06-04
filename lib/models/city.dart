class City {
  int? id;
  late String name;
  late String capital; // Pusat pemerintahan
  late String leader; // Bupati/Walikota
  late String area; // Luas wilayah
  late String population; // Jumlah penduduk
  late String subdistrict; // Jumlah kecamatan
  late String urbanVillage; // Jumlah kelurahan
  late String village; // Jumlah desa
  late String officialWebsite; // Link website resmi

  City(
    this.name,
    this.capital,
    this.leader,
    this.area,
    this.population,
    this.subdistrict,
    this.urbanVillage,
    this.village,
    this.officialWebsite,
  );

  // Mengubah Map dari database menjadi Objek City
  City.forMap(Map<String, dynamic> map) {
    id = map['id'];
    name = map['name'];
    capital = map['capital'];
    leader = map['leader'];
    area = map['area'];
    population = map['population'];
    subdistrict = map['subdistrict'];
    urbanVillage = map['urbanVillage'];
    village = map['village'];
    officialWebsite = map['officialWebsite'];
  }

  // Mengubah Objek City menjadi Map untuk disimpan ke database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'capital': capital,
      'leader': leader,
      'area': area,
      'population': population,
      'subdistrict': subdistrict,
      'urbanVillage': urbanVillage,
      'village': village,
      'officialWebsite': officialWebsite,
    };
  }
}
