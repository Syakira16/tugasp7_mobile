//membuat model di dalam dart menggunakan class
import 'package:flutter/material.dart';

class Product {
  String nama;
  //constructor :
  Product(this.nama);
}

//membuat model untuk keranjang
class Keranjang extends ChangeNotifier {
  List<Product> _items = [];

  List<Product> get item => _items;

  //merubah jumlah notifikasi
  int get n => _items.length;

  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  //fungsi baru untuk menghapus item berdasarkan index
  void removeAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }
}