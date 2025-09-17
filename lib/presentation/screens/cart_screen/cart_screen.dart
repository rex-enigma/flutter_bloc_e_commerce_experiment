import 'package:e_commerce_bloc_test/data/data_models/cart_item_model.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/cart/cart_bloc.dart';
import 'package:e_commerce_bloc_test/presentation/reusable_widgets/badged_cart_icon.dart';
import 'package:e_commerce_bloc_test/presentation/screens/cart_screen/widgets/cart_item_card.dart';
import 'package:e_commerce_bloc_test/presentation/screens/cart_screen/widgets/empty_cart_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping Cart", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [BadgedCartIcon()],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Divider(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  return switch (state) {
                    CartInitial() => EmptyCartView(),
                    CartLoadInProgress() => CircularProgressIndicator(),
                    CartSuccess() => ListView.builder(
                      itemCount: state.cartItems.length,
                      itemBuilder: (context, index) {
                        final CartItemModel cartItem = state.cartItems.elementAt(index);
                        return CartItemCard(
                          productId: cartItem.productModel.id,
                          imageUrl: cartItem.productModel.imageUrl,
                          name: cartItem.productModel.name,
                          price: cartItem.productModel.price,
                          quantity: cartItem.quantity,
                        );
                      },
                    ),
                    CartFailure(message: var message) => Center(child: Text("Error: $message")),
                    _ => Center(child: Text("Unable to handle this state: ${state.runtimeType}")),
                  };
                },
              ),
            ),
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Text("Subtotal:", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                Spacer(),
                BlocBuilder<CartBloc, CartState>(
                  builder: (context, state) {
                    double subTotal = 0.0;
                    if (state is CartSuccess) {
                      final List<double> prices = state.cartItems
                          .map((cartItem) => cartItem.productModel.price * cartItem.quantity)
                          .toList();
                      subTotal = prices.reduce((accumulator, current) => accumulator + current);
                    }
                    return Text("$subTotal", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600));
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
