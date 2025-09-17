import 'package:flutter/material.dart';

class EmptyCartView extends StatelessWidget {
  const EmptyCartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 10,
        children: [
          Icon(Icons.shopping_cart_checkout_outlined, size: 60),
          Text("Your cart is empty", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text("Add some products to your cart to see them here.", style: TextStyle(color: Colors.grey.shade500)),
        ],
      ),
    );
  }
}
