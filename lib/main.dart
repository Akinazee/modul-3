import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      // Menghilangkan debug banner
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // Kita tidak memakai AppBar untuk tampilan ini
        // appBar: AppBar(
        //   title: Text('Alignment'),
        // ),
        body: Padding(
          // Memberi sedikit jarak dari tepi layar
          // Diubah dari symmetric(vertical: 48.0) menjadi only()
          padding: const EdgeInsets.only(
              top: 72.0, bottom: 72.0, left: 16.0, right: 16.0),
          child: Column(
            // Menyebarkan widget secara vertikal
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            // Menyusun widget di tengah secara horizontal
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. Teks Lokasi
              Text(
                'Malang',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w300, // Sedikit lebih tipis
                ),
              ),

              // 2. Teks Suhu Utama
              Text(
                '25\u00B0', // \u00B0 adalah kode untuk simbol derajat
                style: TextStyle(
                  fontSize: 120,
                  fontWeight: FontWeight.w200, // Sangat tipis
                ),
              ),

              // 3. Baris untuk ramalan cuaca
              Row(
                // Menyebarkan 3 item ramalan cuaca secara merata
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Menggunakan widget kustom baru
                  ForecastItem(
                    day: 'Minggu',
                    icon: Icons.sunny, // Sesuai permintaan
                    temp: '20\u00B0C',
                  ),
                  ForecastItem(
                    day: 'Senin',
                    icon: Icons.cloudy_snowing, // Sesuai permintaan
                    temp: '23\u00B0C',
                  ),
                  ForecastItem(
                    day: 'Selasa',
                    icon: Icons.cloud, // Sesuai permintaan
                    temp: '22\u00B0C',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Widget kustom untuk menampilkan satu item ramalan cuaca harian.
/// Ini membuat kode di atas lebih bersih dan mudah dibaca.
class ForecastItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  // Constructor
  const ForecastItem({
    Key? key,
    required this.day,
    required this.icon,
    required this.temp,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      // Menyusun item di tengah
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          day,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        // Memberi jarak
        SizedBox(height: 8),
        Icon(
          icon,
          size: 30,
        ),
        SizedBox(height: 8),
        Text(
          temp,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}