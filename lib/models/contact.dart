class Contact {
  int? id;
  late String name;
  late String phone;

  // Konstruktor utama
  Contact(this.name, this.phone);

  // Konstruktor untuk mengubah Map dari database menjadi objek Contact
  Contact.forMap(Map<String, dynamic> map) {
    id = map['id'];
    name = map['name'];
    phone = map['phone'];
  }

  // Fungsi untuk mengubah objek Contact menjadi Map (untuk disimpan ke database)
  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'phone': phone};
  }

  // Mempermudah debugging saat mencetak objek Contact
  @override
  String toString() {
    return 'Contact{id: $id, name: $name, phone: $phone}';
  }
}
