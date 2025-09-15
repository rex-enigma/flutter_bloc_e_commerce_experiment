import 'package:e_commerce_bloc_test/data/data_models/cart_item_model.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/cart/cart_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartItemCard extends StatelessWidget {
  final int cartItemId;
  final String imageUrl;
  final String name;
  final double price;
  final int quantity;

  const CartItemCard({
    super.key,
    required this.cartItemId,
    required this.imageUrl,
    required this.name,
    required this.price,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      // margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(imageUrl, width: 70, height: 70, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  Text(
                    "\$$price",
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
                  ),
                  Row(
                    children: [
                      BlocSelector<CartBloc, CartState, bool>(
                        selector: (state) {
                          // we are casting state as CartSuccess to access cartItems because we sure that the state is CartSuccess instance.
                          // We are sure because CartItemCard will only be displayed when state is CartSuccess.
                          final CartItemModel cartItem = (state as CartSuccess).cartItems.firstWhere(
                            (cartItem) => cartItem.id == cartItemId,
                          );
                          return cartItem.quantity > 1;
                        },
                        builder: (context, isQuantityGreaterThanOne) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isQuantityGreaterThanOne ? Colors.grey.shade300 : Colors.grey.shade100,
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: IconButton(
                              onPressed: isQuantityGreaterThanOne
                                  ? () {
                                      context.read<CartBloc>().add(
                                        DecrementCartProductQuantity(cartItemId: cartItemId),
                                      );
                                    }
                                  : null,
                              icon: const Icon(Icons.remove),
                            ),
                          );
                        },
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: BlocBuilder<CartBloc, CartState>(
                          builder: (context, state) {
                            final CartItemModel cartItem = (state as CartSuccess).cartItems.firstWhere(
                              (cartItem) => cartItem.id == cartItemId,
                            );
                            return Text(
                              "${cartItem.quantity}",
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                            );
                          },
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade300),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: IconButton(
                          onPressed: () {
                            // we are casting state as CartSuccess to access cartItems because we sure that the state is CartSuccess instance.
                            // We are sure because CartItemCard will only be displayed when state is CartSuccess.
                            final CartItemModel cartItem = (context.read<CartBloc>().state as CartSuccess).cartItems
                                .firstWhere((cartItem) => cartItem.id == cartItemId);
                            context.read<CartBloc>().add(
                              AddProductToCart(productId: cartItem.productModel.id, quantity: 1),
                            );
                          },
                          icon: const Icon(Icons.add),
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          context.read<CartBloc>().add(RemoveProductFromCart(cartItemId: cartItemId));
                        },
                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "Total: \$${(price * quantity).toStringAsFixed(2)}",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    ),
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
