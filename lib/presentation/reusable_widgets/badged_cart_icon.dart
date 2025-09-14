import 'package:e_commerce_bloc_test/presentation/blocs/cart/cart_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BadgedCartIcon extends StatelessWidget {
  final VoidCallback? onCartIconPressed;
  const BadgedCartIcon({super.key, this.onCartIconPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onCartIconPressed,
      icon: Builder(
        builder: (context) {
          final state = context.watch<CartBloc>().state;
          int cartItemCount = 0;

          if (state is CartSuccess) {
            cartItemCount = state.cartItems.length;
          }
          return Badge(
            label: Text(cartItemCount.toString()),
            isLabelVisible: cartItemCount > 0 ? true : false,
            child: Icon(Icons.shopping_cart_checkout_outlined),
          );
        },
      ),
    );
  }
}
