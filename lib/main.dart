import 'package:flutter/material.dart';
import 'package:akses_sqlite/ui/home_city.dart'; // Mengarah ke file evaluasi baru

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Kontak SQLite',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: false, // Menghilangkan gaya ungu membulat Material 3
      ),
      home:
          const HomeCity(), // <-- PERBAIKAN: Diubah dari HomePage() menjadi HomeCity()
      debugShowCheckedModeBanner: false,
    );
  }
}
