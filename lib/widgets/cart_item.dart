import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../providers/cart_provider.dart';

class CartItem extends StatelessWidget {
  final Product product;

  const CartItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: (product.imageUrl.startsWith('assets/'))
            ? Image.asset(product.imageUrl, width: 60, height: 60, fit: BoxFit.cover)
            : Image.network(product.imageUrl, width: 60, height: 60, fit: BoxFit.cover),
        title: Text(product.name),
        subtitle: Text('${product.price.toStringAsFixed(2)} ر.س'),
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () {
            cart.removeFromCart(product);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم إزالة المنتج من السلة')),
            );
          },
        ),
      ),
    );
  }
}