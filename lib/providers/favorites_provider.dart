import 'package:flutter/material.dart';
import '../models/product.dart';

class FavoritesProvider extends ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;

  int get itemCount => _items.length;

  bool isFavorite(Product product) {
    return _items.any((item) => item.id == product.id);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _items.remove(product);
    } else {
      _items.add(product);
    }
    notifyListeners();
  }

  void clearFavorites() {
    _items.clear();
    notifyListeners();
  }
}