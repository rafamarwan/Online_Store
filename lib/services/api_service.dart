import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'https://dummyjson.com/products';

  // قائمة التصنيفات الفرعية المسموح بها (خاصة بالأزياء والإكسسوارات)
  static final List<String> allowedSubCategories = [
    'mens-shirts',
    'mens-shoes',
    'mens-watches',
    'womens-dresses',
    'womens-shoes',
    'womens-watches',
    'womens-bags',
    'womens-jewellery',
    'tops',
    'sunglasses',
    'fragrances',  // عطور
    'beauty',      // مكياج
    'skin-care',   // عناية
  ];

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final List productsJson = data['products'] ?? [];

        // تحويل جميع المنتجات
        final allProducts = productsJson.map((json) => Product.fromJson(json)).toList();

        // تصفية: نحتفظ فقط بالمنتجات التي تصنيفها ضمن القائمة أعلاه
        final filteredProducts = allProducts.where((product) {
          final category = product.category.toLowerCase();
          return allowedSubCategories.any((allowed) => category.contains(allowed));
        }).toList();

        return filteredProducts;
      } else {
        throw Exception('فشل التحميل: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('خطأ في الاتصال: $e');
    }
  }
}