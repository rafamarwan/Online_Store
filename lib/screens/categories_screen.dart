import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';

class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  final List<Map<String, dynamic>> categories = [
    {
      'name': 'ملابس',
      'icon': Icons.shopping_bag,
      'color': const Color(0xFF5E35B1),
      'products': [
        Product(
          id: '1',
          name: 'فستان زهري',
          description: 'فستان صيفي جميل',
          price: 199.99,
          imageUrl: 'assets/images/drees.jpeg',
          category: 'ملابس',
        ),
        Product(
          id: '4',
          name: 'قميص رجالي',
          description: 'قميص قطني',
          price: 89.99,
          imageUrl: 'assets/images/shert.jpeg',
          category: 'ملابس',
        ),
      ],
    },
    {
      'name': 'إكسسوارات',
      'icon': Icons.watch,
      'color': const Color(0xFFFFA000),
      'products': [
        Product(
          id: '2',
          name: 'ساعة يد',
          description: 'ساعة ذكية',
          price: 599.99,
          imageUrl: 'assets/images/watch.jpeg',
          category: 'إكسسوارات',
        ),
        Product(
          id: '3',
          name: 'حقيبة يد',
          description: 'حقيبة جلد',
          price: 150.0,
          imageUrl: 'assets/images/bag.jpeg',
          category: 'إكسسوارات',
        ),
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('التصنيفات'),
          bottom: TabBar(
            tabs: categories.map((cat) {
              return Tab(
                icon: Icon(cat['icon'] as IconData),
                child: Text(cat['name'] as String),
              );
            }).toList(),
            indicatorColor: theme.colorScheme.secondary,
            labelColor: theme.colorScheme.secondary,
            unselectedLabelColor: Colors.grey,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
        body: TabBarView(
          children: categories.map((cat) {
            final products = cat['products'] as List<Product>;
            return GridView.builder(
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