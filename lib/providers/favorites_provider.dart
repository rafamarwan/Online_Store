import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import '../models/product.dart';

class FavoritesProvider extends ChangeNotifier {
  List<Product> _items = [];
  static const String _fileName = 'favorites.json';

  List<Product> get items => _items;
  int get itemCount => _items.length;

  FavoritesProvider() {
    _loadFavorites();
  }

  bool isFavorite(Product product) {
    return _items.any((item) => item.id == product.id);
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      _items.remove(product);
    } else {
      _items.add(product);
    }
    _saveFavorites();
    notifyListeners();
  }

  void clearFavorites() {
    _items.clear();
    _saveFavorites();
    notifyListeners();
  }

  // حفظ و تحميل من ملف JSON
  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_fileName');
  }

  Future<void> _saveFavorites() async {
    try {
      final file = await _getFile();
      final jsonList = _items.map((p) => p.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      debugPrint('خطأ في حفظ المفضلة: $e');
    }
  }

  Future<void> _loadFavorites() async {
    try {
      final file = await _getFile();
      if (await file.exists()) {
        final content = await file.readAsString();
        final List<dynamic> jsonList = jsonDecode(content);
        _items = jsonList.map((json) => Product.fromJson(json)).toList();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('خطأ في تحميل المفضلة: $e');
    }
  }
}