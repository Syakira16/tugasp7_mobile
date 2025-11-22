import 'package:flutter/material.dart';
import 'package:p7/halaman_keranjang.dart';
import 'package:p7/model/produk.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Keranjang(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Aplikasi Belanja",
      debugShowCheckedModeBanner: false,
      home: HalamanBelanja(),
    );
  }
}

class HalamanBelanja extends StatelessWidget {
  const HalamanBelanja({super.key});

  @override
  Widget build(BuildContext context) {
    //buat data produk
    //karena datanya lebih dari 1 maka pakai listtile
    List<Product> produk = [
      Product("Komputer"),
      Product("Keyboard"),
      Product("Mouse"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Belanja", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.pink,
        actions: [
          Consumer<Keranjang>(
            builder: (context, value, child) {
              return Badge(
                label: Text(value.n.toString()), //buat notifikasinya
                child: IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HalamanKeranjang(),
                      ),
                    ); // agar pindah ke halaman keranjang menggunakan navigator.push
                  },
                  icon: Icon(Icons.shopping_cart),
                ),
              );
            },
          ),
        ],
      ),

      body: ListView.builder(
        //buat perulangannya berapa kali menggunakan itemcount
        itemCount: produk.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(produk[index].nama), //nama produknya
              trailing: IconButton(
                onPressed: () {
                  Provider.of<Keranjang>(context, listen: false).add(produk[index]);
                },
                icon: Icon(Icons.shopping_cart_checkout),
              ),
            ),
          );
        },
      ),
    );
  }
}
