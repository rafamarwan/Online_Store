import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import '../widgets/product_card.dart';
import '../providers/favorites_provider.dart';
import '../providers/cart_provider.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> _products = [];
  bool _isLoading = true;
  String _errorMessage = '';
  bool _isOffline = false;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
      _isOffline = false;
    });

    try {
      final api = ApiService();
      final products = await api.fetchProducts();
      setState(() {
        _products = products;
        _isLoading = false;
        _saveLastResponse(products);
      });
    } catch (e) {
      final cached = await _loadLastResponse();
      if (cached != null && cached.isNotEmpty) {
        setState(() {
          _products = cached;
          _isLoading = false;
          _isOffline = true;
          _errorMessage = '⚠️ لا يوجد اتصال بالإنترنت، يتم عرض آخر البيانات المحفوظة.';
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('وضع Offline - عرض آخر بيانات محفوظة'),
              backgroundColor: Colors.orange,
              duration: Duration(seconds: 3),
            ),
          );
        }
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = 'تعذر تحميل المنتجات. تأكد من اتصالك بالإنترنت.';
        });
      }
    }
  }

  // حفظ آخر استجابة (للـ Offline)
  Future<void> _saveLastResponse(List<Product> products) async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/last_products.json');
      final jsonList = products.map((p) => p.toJson()).toList();
      await file.writeAsString(jsonEncode(jsonList));
    } catch (e) {
      debugPrint('خطأ في حفظ آخر استجابة: $e');
    }
  }

  Future<List<Product>?> _loadLastResponse() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/last_products.json');
      if (await file.exists()) {
        final content = await file.readAsString();
        final List<dynamic> jsonList = jsonDecode(content);
        return jsonList.map((json) => Product.fromJson(json)).toList();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  void _retry() => _loadProducts();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('متجر الأزياء - أحدث الصيحات'),
        actions: [
          IconButton(
            icon: const Icon(Icons.category),
            onPressed: () => Navigator.pushNamed(context, '/categories'),
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.pushNamed(context, '/favorites'),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 60, color: Colors.red.shade300),
                      const SizedBox(height: 12),
                      Text(
                        _errorMessage,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: _retry,
                        icon: const Icon(Icons.refresh),
                        label: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: [
                    if (_isOffline)
                      Container(
                        color: Colors.orange.shade100,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.wifi_off, size: 18, color: Colors.orange),
                            SizedBox(width: 6),
                            Text(
                              'وضع Offline - عرض بيانات محفوظة',
                              style: TextStyle(color: Colors.orange),
                            ),
                          ],
                        ),
                      ),
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.65,
                        ),
                        itemCount: _products.length,
                        itemBuilder: (ctx, index) =>
                            ProductCard(product: _products[index]),
                      ),
                    ),
                  ],
                ),
    );
  }
}