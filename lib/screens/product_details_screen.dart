import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/favorites_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  final Product product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final favorites = Provider.of<FavoritesProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            (product.imageUrl.startsWith('assets/'))
                ? Image.asset(product.imageUrl, height: 300, width: double.infinity, fit: BoxFit.cover)
                : Image.network(product.imageUrl, height: 300, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(product.name, style: const TextStyle(fontSize: 24)),
                  Text('${product.price.toStringAsFixed(2)} ر.س'),
                  const SizedBox(height: 16),
                  Text(product.description),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          cart.addToCart(product);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('تمت الإضافة')),
                          );
                        },
                        child: const Text('أضف للسلة'),
                      ),
                      IconButton(
                        icon: Icon(
                          favorites.isFavorite(product) ? Icons.favorite : Icons.favorite_border,
                          color: favorites.isFavorite(product) ? Colors.red : null,
                        ),
                        onPressed: () => favorites.toggleFavorite(product),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}