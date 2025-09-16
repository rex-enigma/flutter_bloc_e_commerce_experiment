import 'package:e_commerce_bloc_test/data/data_models/cart_item_model.dart';
import 'package:e_commerce_bloc_test/data/repository_impl/cart_items_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/cart_items_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';

class AddCartItemToCartUseCase extends UseCase<CartItemModel, CartItemParams> {
  final CartItemsRepositoryInterface _cartItemsRepositoryImpl;

  AddCartItemToCartUseCase({CartItemsRepositoryInterface? cartItemsRepositoryImpl})
    : _cartItemsRepositoryImpl = cartItemsRepositoryImpl ?? locator<CartItemsRepositoryImpl>();

  @override
  Future<CartItemModel> call(CartItemParams p) async {
    final bool hasCartItem = await _cartItemsRepositoryImpl.containsCartItem(p.productId);

    // either update a cart item if it exist in the cart or adds a new one.
    return switch (hasCartItem) {
      true => _cartItemsRepositoryImpl.updateCartItemQuantity(p.productId, p.quantity),
      false => _cartItemsRepositoryImpl.addCartItem(p.productId, p.quantity),
    };
  }
}
