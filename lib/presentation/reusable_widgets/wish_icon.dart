import 'package:collection/collection.dart';
import 'package:e_commerce_bloc_test/presentation/blocs/wish/wish_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// An icon button that shows and toggles wish state for a given product.
class WishIcon extends StatelessWidget {
  final int productId;
  const WishIcon({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    // you can also use Builder widget with context.select..
    return BlocBuilder<WishBloc, WishState>(
      builder: (context, state) {
        bool isInWishProduct = false;
        if (state is WishSuccess) {
          isInWishProduct =
              (state.wishProducts.firstWhereOrNull((product) => product.id == productId)?.isWishItem) ?? false;
        }
        return IconButton(
          icon: isInWishProduct
              ? const Icon(Icons.favorite, color: Colors.red)
              : const Icon(Icons.favorite_border_outlined, color: Colors.blueGrey),
          onPressed: () {
            context.read<WishBloc>().add(WishToggled(productId: productId, isWish: !isInWishProduct));
          },
        );
      },
    );
  }
}
