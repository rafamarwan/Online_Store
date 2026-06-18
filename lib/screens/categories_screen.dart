import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/api_service.dart';
import '../widgets/product_card.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Product> _products = [];
  bool _isLoading = true;

  // تعريف التصنيفات الرئيسية يدوياً (هي التي ستظهر في الأعلى)
  final List<Map<String, dynamic>> _mainCategories = [
    {'name': 'ملابس رجالية', 'keywords': ['mens-shirts', 'mens-shoes', 'mens-watches']},
    {'name': 'ملابس نسائية', 'keywords': ['womens-dresses', 'womens-shoes', 'womens-bags', 'womens-jewellery', 'tops']},
    {'name': 'إكسسوارات وعطور', 'keywords': ['sunglasses', 'fragrances', 'beauty', 'skin-care']},
  ];

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() => _isLoading = true);
    try {
      final api = ApiService();
      final products = await api.fetchProducts();
      setState(() {
        _products = products;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('فشل تحميل التصنيفات: $e')),
      );
    }
  }

  // دالة لتصفية المنتجات حسب الكلمات المفتاحية لكل تصنيف رئيسي
  List<Product> _getProductsForCategory(List<String> keywords) {
    return _products.where((product) {
      final cat = product.category.toLowerCase();
      return keywords.any((keyword) => cat.contains(keyword));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return  Scaffold(
        appBar: AppBar(title: Text('التصنيفات')),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_products.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('التصنيفات')),
        body: const Center(child: Text('لا توجد منتجات لعرضها')),
      );
    }

    return DefaultTabController(
      length: _mainCategories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('التصنيفات'),
          bottom: TabBar(
            tabs: _mainCategories.map((cat) {
              return Tab(text: cat['name'] as String);
            }).toList(),
            indicatorColor: theme.colorScheme.secondary,
            labelColor:Colors.white,
            unselectedLabelColor: const Color.fromARGB(255, 212, 117, 176),
            indicatorSize: TabBarIndicatorSize.tab,
            isScrollable: true,
          ),
        ),
        body: TabBarView(
          children: _mainCategories.map((cat) {
            final products = _getProductsForCategory(cat['keywords'] as List<String>);
            return products.isEmpty
                ? const Center(child: Text('لا توجد منتجات في هذا التصنيف'))
                : GridView.builder(
                    padding: const EdgeInsets.all(12),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.65,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: products.length,
                    itemBuilder: (ctx, index) => ProductCard(product: products[index]),
                  );
          }).toList(),
        ),
      ),
    );
  }
}