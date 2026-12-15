  import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AmbasFood',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFFFFF8F0),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> foods = [
      {
        'name': 'Nasi goreng',
        'image': 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        'harga': 'Rp 20.000',
        'description':
            'Nasi goreng lezat dengan bumbu rempah dan topping pilihan.',
      },
      {
        'name': 'Takoyaki',
        'image': 'https://images.unsplash.com/photo-1738681335816-8e0df0aa9824?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        'harga': 'Rp 13.000',
        'description':
            'Takoyaki khas Jepang dengan adonan tepung dan topping pilihan.',
      },
      {
        'name': 'Mie Ayam',
        'image': 'https://images.unsplash.com/photo-1692815153957-fefd061f078d?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        'harga': 'Rp 15.000',
        'description': 'Mie ayam lezat dengan kuah gurih, potongan ayam, dan sayuran segar.',
      },
      {
        'name': 'Tacos',
        'image': 'https://images.unsplash.com/photo-1599974579688-8dbdd335c77f?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        'harga': 'Rp 30.000',
        'description': 'Tacos khas Meksiko dengan daging cincang, sayuran, dan saus pilihan.',
      },
      {
        'name': 'Coto Makassar',
        'image': 'https://images.unsplash.com/photo-1677029969063-23ecbb98d0af?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        'harga': 'Rp 35.000',
        'description': 'Coto Makassar lezat dengan kuah gurih, daging sapi, dan topping pilihan.',
      },
      {
        'name': 'Udon',
        'image': 'https://images.unsplash.com/photo-1761984336917-615bc6f7d4fa?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        'harga': 'Rp 55.000',
        'description':
            'Udon khas Jepang dengan kuah gurih dan topping pilihan.',
      },
      {
        'name': 'French Fries',
        'image': 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=500',
        'harga': 'Rp 40.000',
        'description':
            'Kentang goreng renyah dengan rasa gurih dan cocok untuk camilan.',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AmbasFood ',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        leading: const Icon(Icons.restaurant_menu),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),

      body: Column(
        children: [
          // HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.indigoAccent,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat Datang!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Temukan makanan favoritmu di sini dan nikmati pengalaman kuliner yang tak terlupakan😹',
                  style: TextStyle(color: Colors.white, fontSize: 15),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Daftar Menu Makanan',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
            ),
          ),

          // LIST MAKANAN
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: foods.length,
              itemBuilder: (context, index) {
                final food = foods[index];

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(
                    vertical: 9,
                    horizontal: 4,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),

                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        food['image']!,
                        width: 85,
                        height: 85,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 85,
                            height: 85,
                            color: Colors.indigoAccent.shade100,
                            child: const Icon(
                              Icons.fastfood,
                              size: 35,
                              color: Colors.indigoAccent,
                            ),
                          );
                        },
                      ),
                    ),

                    title: Text(
                      food['name']!,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        Text(
                          food['description']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          food['harga']!,
                          style: const TextStyle(
                            color: Colors.indigoAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.indigoAccent,
                      size: 18,
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            name: food['name']!,
                            image: food['image']!,
                            description: food['description']!,
                            harga: food['harga']!,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  const DetailPage({
    super.key,
    required this.name,
    required this.image,
    required this.description,
    required this.harga,
  });

  final String name;
  final String image;
  final String description;
  final String harga;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              image,
              height: 240,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 240,
                color: Colors.indigoAccent.shade100,
                child: const Icon(Icons.fastfood, size: 64),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(description),
          const SizedBox(height: 12),
          Text(
            harga,
            style: const TextStyle(
              color: Colors.indigoAccent,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
