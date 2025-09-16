import 'package:e_commerce_bloc_test/data/repository_impl/cart_items_repository_impl.dart';
import 'package:e_commerce_bloc_test/domain/repository_interfaces/cart_items_repository_interface.dart';
import 'package:e_commerce_bloc_test/domain/use_cases/use_case.dart';
import 'package:e_commerce_bloc_test/service_locator.dart';

class RemoveCartItemUseCase extends UseCase<int, RemoveCartItemParam> {
  final CartItemsRepositoryInterface _cartItemsRepositoryImpl;

  RemoveCartItemUseCase({CartItemsRepositoryInterface? cartItemsRepositoryImpl})
    : _cartItemsRepositoryImpl = cartItemsRepositoryImpl ?? locator<CartItemsRepositoryImpl>();
  @override
  Future<int> call(RemoveCartItemParam p) async {
    return _cartItemsRepositoryImpl.removeCartItem(p.cartItemId);
  }
}

class RemoveCartItemParam {
  final int cartItemId;
  RemoveCartItemParam({required this.cartItemId});
}
