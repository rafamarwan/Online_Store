import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Product> products = [
    Product(
      id: '1',
      name: 'فستان زهري أنيق',
      description: 'فستان صيفي بقصة مميزة',
      price: 199.99,
      imageUrl: 'assets/images/drees.jpeg',
      category: 'ملابس',
    ),
    Product(
      id: '2',
      name: 'ساعة يد ذكية',
      description: 'ساعة رياضية متعددة الوظائف',
      price: 599.99,
      imageUrl: 'assets/images/watch.jpeg',
      category: 'إكسسوارات',
    ),
    Product(
      id: '3',
      name: 'حقيبة جلدية',
      description: 'حقيبة يد فاخرة',
      price: 150.0,
      imageUrl: 'assets/images/bag.jpeg',
      category: 'إكسسوارات',
    ),
    Product(
      id: '4',
      name: 'نظارة شمسية',
      description: 'نظارة عصرية',
      price: 89.99,
      imageUrl: 'assets/images/sunglasess.jpeg',
      category: 'إكسسوارات',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('اكتشفي أحدث صيحات الموضة'),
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
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.05),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.shopping_bag, color: Color(0xFF5E35B1)),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'أهلاً بك في متجر الأزياء - أفضل العروض في انتظارك!',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.65,
              ),
              itemCount: products.length,
              itemBuilder: (ctx, index) => ProductCard(product: products[index]),
            ),
          ),
        ],
      ),
    );
  }
}