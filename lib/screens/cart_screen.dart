import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/cart_item.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('سلة التسوق')),
      body: cart.items.isEmpty
          ? const Center(child: Text('السلة فارغة'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (ctx, i) => CartItem(product: cart.items[i]),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Text('المجموع: ${cart.totalPrice.toStringAsFixed(2)} ر.س'),
                ),
              ],
            ),
    );
  }
}