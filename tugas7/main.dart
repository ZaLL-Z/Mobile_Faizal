import 'package:flutter/material.dart';
import 'package:provider_example/cart_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      // agar mendapatkan notifikasi
      create: (context) => CartModel(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cihuykan le',
      debugShowCheckedModeBanner: false,
      home: ProdukPage(),
    );
  }
}

class ProdukPage extends StatelessWidget {
  ProdukPage({super.key});

  final products = [
    Product('Mouse Logitech G Pro X Superlight'),
    Product('ROG Strix G15 Advantage Edition'),
    Product('Samsung Galaxy S23 Ultra'),
    Product('LG TV OLED C2 55 Inch'),
    Product('Apple MacBook Pro M2 2023'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('WELCOME TO AmbaMarket'),
        backgroundColor: Colors.lightGreenAccent,
        foregroundColor: Colors.black,
        actions: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 20),
            child: Consumer<CartModel>(
              builder: (context, cart, child) {
                return Badge(
                  label: Text('${cart.totalitems}'),
                  isLabelVisible: cart.totalitems > 0,

                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Cartpage()),
                      );
                    },
                    icon: Icon(Icons.shopping_cart),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product.nama),
            shape: BoxBorder.fromLTRB(bottom: BorderSide()),
            trailing: IconButton(
              onPressed: () {
                Provider.of<CartModel>(context, listen: false).add(product);
              },
              icon: Icon(Icons.shopping_bag),
            ),
          );
        },
      ),
    );
  }
}

// halaman keranjang

class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CHECKOUT'),
        backgroundColor: Colors.blueGrey,
        foregroundColor: Colors.white,
      ),

      body: Consumer<CartModel>(
        builder: (context, cart, child) {
          if (cart.items.isEmpty) {
            return Text('Gaada Jirr');
          }

          return ListView.builder(
            itemCount: cart.items.length,
            itemBuilder: (context, index) => ListTile(
              title: Text(cart.items[index].nama),
              shape: BoxBorder.fromLTRB(bottom: BorderSide()),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<CartModel>(
                    context,
                    listen: false,
                  ).delete(cart.items[index]);
                },
                icon: Icon(Icons.delete),
              ),
            ),
          );
        },
      ),
    );
  }
}
