//membuat halaman keranjang

//membuat wigdet menggunakan statless : agar ketauan provider itu cara kerjanya seperti apa
import 'package:flutter/material.dart';
import 'package:p7/model/produk.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang"),
        backgroundColor: Colors.pink,
      ),
      body: Consumer<Keranjang>(
        builder: (context, value, child) {
          if (value.item.isEmpty) {
            return Text("Data Kosong");
          }

          return ListView.builder(
            itemCount: value.item.length,
            itemBuilder: (context, index) {
              var data = value.item[index];
              return Card(
                child: ListTile(
                  title: Text(data.nama),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      value.removeAt(index);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}