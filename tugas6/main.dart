import 'package:flutter/material.dart';
import 'package:listview_gridview/homePage.dart';

void main() {
  runApp(const MyApp());
}

final List<Map<String, String>> travelData = [
  {
    'nama': 'Ranu Kumbolo',
    'gambar': 'https://th.bing.com/th/id/OIP.elB4sxf8317wGVp_IorFbAHaEK?w=363&h=180&c=7&r=0&o=7&pid=1.7&rm=3',
    'lokasi': 'Jawa Timur',
    'deskripsi': 'Ranu Kumbolo adalah danau di ketinggian sekitar 2.400 mdpl di kawasan Taman Nasional Bromo Tengger Semeru. Danau ini menjadi tempat favorit para pendaki untuk berkemah dan menikmati matahari terbit.',
  },

  {
    'nama': 'Gunung Bromo',
    'gambar': 'https://plus.unsplash.com/premium_photo-1697729935951-420138024919?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    'lokasi': 'Jawa Timur',
    'deskripsi': 'Gunung Bromo adalah gunung berapi yang terletak di Provinsi Nusa Tenggara Barat. Gunung ini dikenal dengan pemandangan kawahnya yang indah dan aktivitas vulkaniknya.',
  },

  {
    'nama': 'Gunung Gede Pangrango',
    'gambar': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSezzacryVfcWcbutAA9NrAAwc9TopXPtIK50tADmYeQw&s',
    'lokasi': 'Jawa Barat',
    'deskripsi': 'Gunung Gede Pangrango adalah kompleks pegunungan api kembar di Jawa Barat yang terletak dalam wilayah Taman Nasional Gunung Gede Pangrango (TNGGP), mencakup Kabupaten Bogor, Kabupaten Cianjur, dan Kabupaten Sukabumi. Kawasan ini merupakan salah satu taman nasional tertua di Indonesia yang diumumkan sejak tahun 1980.',
  },

  {
    'nama': 'Gunung Merapi',
    'gambar': 'https://images.unsplash.com/photo-1655861467672-215aaeb119ff?q=80&w=1332&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
    'lokasi': 'Jawa Tengah',
    'deskripsi': 'Gunung Merapi adalah gunung berapi yang terletak di Provinsi Jawa Tengah. Gunung ini dikenal dengan aktivitas vulkaniknya yang tinggi dan pemandangan sekitarnya yang indah.',
  },
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Wisata',
      debugShowCheckedModeBanner: false,
      home: HomePage(travelData: travelData),
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
    );
  }
}
