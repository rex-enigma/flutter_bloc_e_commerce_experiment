import 'package:e_commerce_bloc_test/data/data_models/cart_item_model.dart';
import 'package:e_commerce_bloc_test/data/repository_impl/cart_items_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/cart_items_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';

class UpdateCartItemQuantityUseCase extends UseCase<CartItemModel, CartItemParams> {
  final CartItemsRepositoryInterface _cartItemsRepositoryImpl;

  UpdateCartItemQuantityUseCase({CartItemsRepositoryInterface? cartItemsRepositoryImpl})
    : _cartItemsRepositoryImpl = cartItemsRepositoryImpl ?? locator<CartItemsRepositoryImpl>();
  @override
  Future<CartItemModel> call(CartItemParams p) async {
    return _cartItemsRepositoryImpl.updateCartItemQuantity(p.productId, p.quantity);
  }
}
